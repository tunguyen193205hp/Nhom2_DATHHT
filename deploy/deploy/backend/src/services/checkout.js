const pool=require('../config/db');
const AppError=require('../utils/AppError');
const {createHash}=require('node:crypto');
const fail=(message,status=400)=>{throw new AppError(status,'CHECKOUT_'+status,message);};
const query=async(c,s,args=[])=>(await c.query(s,args))[0];
const one=async(...args)=>(await query(...args))[0];
const positive=x=>Number.isSafeInteger(x)&&x>0;
function id(value){
  if(!/^\d+$/.test(value)||!positive(Number(value))) fail('Mã đơn không hợp lệ');
  return Number(value);
}
async function transaction(fn){
  const c=await pool.getConnection();
  try{
    await c.beginTransaction();
    const result=await fn(c);
    await c.commit();
    return result;
  }catch(e){await c.rollback();throw e;}
  finally{c.release();}
}
async function wallet(uid,c=pool,lock=false){
  const w=await one(c,'SELECT wallet_id AS walletId,status,credit_limit AS creditLimit,used_amount AS usedAmount FROM wallets WHERE user_id=?'+(lock?' FOR UPDATE':''),[uid]);
  if(!w)return {status:'Chưa kích hoạt',creditLimit:0,usedAmount:0,availableAmount:0};
  w.creditLimit=Number(w.creditLimit);
  w.usedAmount=Number(w.usedAmount);
  w.availableAmount=w.creditLimit-w.usedAmount;
  return w;
}
const fields='order_id AS orderId,total_amount AS totalAmount,payment_method AS paymentMethod,status,created_at AS createdAt';
async function list(uid){
  return query(pool,'SELECT '+fields+' FROM orders WHERE user_id=? ORDER BY order_id DESC',[uid]);
}
async function detail(uid,raw,c=pool){
  const oid=id(raw);
  const o=await one(c,'SELECT '+fields+',shipping_address AS shippingAddress,shipping_phone AS shippingPhone FROM orders WHERE user_id=? AND order_id=?',[uid,oid]);
  if(!o)fail('Không tìm thấy đơn',404);
  o.totalAmount=Number(o.totalAmount);
  o.items=await query(c,'SELECT i.product_id AS productId,p.name,i.quantity,i.unit_price AS unitPrice FROM order_items i JOIN products p ON p.product_id=i.product_id WHERE i.order_id=? ORDER BY i.product_id',[oid]);
  o.plan=await one(c,'SELECT plan_id AS planId,term_months AS termMonths,monthly_rate AS monthlyRate,status FROM installment_plans WHERE order_id=?',[oid])||null;
  o.schedules=o.plan?await query(c,'SELECT schedule_id AS scheduleId,period_no AS periodNo,due_date AS dueDate,principal_due AS principalDue,interest_due AS interestDue,late_fee AS lateFee,status FROM installment_schedules WHERE plan_id=? ORDER BY period_no',[o.plan.planId]):[];
  return o;
}
// Mỗi kỳ tính từ ngày đặt, chặn ở ngày cuối tháng đích.
function due(months,period){
  const d=new Date(Date.now()+7*3600000);
  if(months===1)d.setUTCDate(d.getUTCDate()+30);
  else{
    const day=d.getUTCDate();
    d.setUTCMonth(d.getUTCMonth()+period+1,0);
    d.setUTCDate(Math.min(day,d.getUTCDate()));
  }
  return d.toISOString().slice(0,10);
}
async function create(uid,_,body){
  const {items,shippingPhone:phone,paymentMethod,termMonths,idempotencyKey:key}=body;
  const address=typeof body.shippingAddress==='string'?body.shippingAddress.trim():'';
  if(address.length<5||address.length>255||typeof phone!=='string'||!/^0\d{9}$/.test(phone))fail('Kiểm tra địa chỉ và số điện thoại');
  const later=paymentMethod==='pay_later';
  if(!later&&(paymentMethod!=='installment'||![3,6,9,12].includes(termMonths)))fail('Phương thức hoặc kỳ hạn không hợp lệ');
  const n=later?1:termMonths,method=later?'Ví trả sau':'Trả góp';
  if(typeof key!=='string'||!key.trim()||key.length>64)fail('Thiếu hoặc sai khóa yêu cầu');
  const hash=createHash('sha256').update(uid+':'+key).digest('hex');
  if(!Array.isArray(items)||!items.length||items.length>100)fail('Giỏ hàng không hợp lệ');
  const lines=new Map();
  for(const i of items){
    if(!positive(i?.productId)||!positive(i.quantity)||i.quantity>2147483647||lines.has(i.productId))fail('Kiểm tra sản phẩm và số lượng');
    lines.set(i.productId,i.quantity);
  }
  return transaction(async c=>{
    // Khóa ví trước, sau đó khóa sản phẩm theo thứ tự mã tăng dần.
    const w=await wallet(uid,c,true);
    if(!w.walletId)fail('Chưa có ví',403);
    const old=await one(c,'SELECT order_id FROM orders WHERE idempotency_key=? AND user_id=? FOR UPDATE',[hash,uid]);
    if(old){
      const o=await detail(uid,old.order_id,c);
      if(o.shippingAddress!==address||o.shippingPhone!==phone||o.paymentMethod!==method||o.plan?.termMonths!==n||o.items.length!==lines.size||o.items.some(i=>lines.get(i.productId)!==i.quantity))fail('Khóa đã dùng cho đơn khác',409);
      return {...o,replayed:true};
    }
    if(w.status!=='Hoạt động')fail('Ví chưa hoạt động',403);
    const rows=[];
    let total=0;
    for(const pid of [...lines.keys()].sort((a,b)=>a-b)){
      const p=await one(c,"SELECT price,stock FROM products WHERE product_id=? AND status='ACTIVE' FOR UPDATE",[pid]);
      const qty=lines.get(pid);
      if(!p||p.stock<qty)fail('Sản phẩm không đủ hàng',409);
      total+=Number(p.price)*qty;
      rows.push([pid,qty,p.price]);
    }
    if(!positive(total)||total>w.availableAmount)fail('Đơn vượt hạn mức hoặc sai tổng tiền',409);
    const {insertId:oid}=await query(c,'INSERT INTO orders(user_id,total_amount,payment_method,shipping_address,shipping_phone,idempotency_key) VALUES(?,?,?,?,?,?)',[uid,total,method,address,phone,hash]);
    for(const [pid,qty,price] of rows){
      await query(c,'UPDATE products SET stock=stock-? WHERE product_id=?',[qty,pid]);
      await query(c,'INSERT INTO order_items(order_id,product_id,quantity,unit_price) VALUES(?,?,?,?)',[oid,pid,qty,price]);
    }
    await query(c,'UPDATE wallets SET used_amount=used_amount+? WHERE wallet_id=?',[total,w.walletId]);
    const plan=await query(c,'INSERT INTO installment_plans(order_id,principal,term_months,monthly_rate,total_interest) VALUES(?,?,?,0,0)',[oid,total,n]);
    for(let k=1;k<=n;k++){
      const amount=Math.floor(total/n)+(k<=total%n?1:0);
      await query(c,'INSERT INTO installment_schedules(plan_id,period_no,due_date,principal_due,interest_due) VALUES(?,?,?,?,0)',[plan.insertId,k,due(n,k),amount]);
    }
    await query(c,"INSERT INTO transactions(wallet_id,order_id,type,amount) VALUES(?,?,'Chi tiêu',?)",[w.walletId,oid,total]);
    return detail(uid,oid,c);
  });
}
async function pay(uid,raw,{scheduleId:sid}){
  const oid=id(raw);
  if(!positive(sid))fail('Mã kỳ không hợp lệ');
  return transaction(async c=>{
    const w=await wallet(uid,c,true);
    const o=await detail(uid,oid,c);
    const s=o.schedules.find(x=>x.scheduleId===sid);
    if(!s)fail('Không tìm thấy kỳ',404);
    if(o.status==='Đã hủy'||o.plan.status!=='Đang trả'||s.status==='Đã trả'||s.status==='Đã hủy')fail('Kỳ đã trả hoặc bị hủy',409);
    const principal=Number(s.principalDue);
    if(!w.walletId||w.usedAmount<principal)fail('Cần đối soát dư nợ',409);
    const amount=principal+Number(s.interestDue)+Number(s.lateFee);
    await query(c,"UPDATE installment_schedules SET status='Đã trả',paid_at=CURRENT_TIMESTAMP WHERE schedule_id=?",[sid]);
    await query(c,'UPDATE wallets SET used_amount=used_amount-? WHERE wallet_id=?',[principal,w.walletId]);
    await query(c,"INSERT INTO transactions(wallet_id,order_id,schedule_id,type,amount) VALUES(?,?,?,'Thanh toán',?)",[w.walletId,oid,sid,amount]);
    if(o.schedules.every(x=>x.scheduleId===sid||x.status==='Đã trả'))await query(c,"UPDATE installment_plans SET status='Đã tất toán' WHERE plan_id=?",[o.plan.planId]);
    return {orderId:oid,scheduleId:sid,amount,availableAmount:w.availableAmount+principal};
  });
}
module.exports={wallet,list,detail,create,pay};
