const mysql=require('mysql2/promise');
const fs=require('node:fs');
const config=require('./src/config');
async function start(){
 for(const k of ['DB_HOST','DB_PORT','DB_USER','DB_PASSWORD','DB_NAME','JWT_SECRET'])
   if(!process.env[k])throw Error('Missing '+k);
 if(process.env.JWT_SECRET.length<32) throw Error('JWT_SECRET must have at least 32 characters');
 const c=await mysql.createConnection({...config.db,multipleStatements:true,charset:'utf8mb4'});
 try{
   const [[lock]]=await c.query("SELECT GET_LOCK('techlife_bootstrap',30) AS acquired");
   if(!lock.acquired)throw Error('Database busy');
   const [tables]=await c.query('SHOW TABLES');
   if(!tables.length){
     console.log('Initializing empty MySQL database');
     await c.query(fs.readFileSync(__dirname+'/demo.sql','utf8'));
   }
   await c.query('SELECT p.product_id, w.wallet_id, o.order_id, u.user_id FROM products p, wallets w, orders o, users u LIMIT 0');
   console.log('MySQL ready');
 }finally{await c.end();}
 require('./src/app').listen(config.port,'0.0.0.0',()=>console.log('TechLife listening on',config.port));
}
start().catch(e=>{console.error(e.code||e.message);process.exit(1)});
