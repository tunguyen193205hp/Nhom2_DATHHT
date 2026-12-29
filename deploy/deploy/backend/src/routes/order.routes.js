const router=require('express').Router();
const service=require('../services/checkout');
router.use(require('../middlewares/auth').authenticate);
function run(fn) {
  return async (req,res,next)=>{
    try {
      const data=await fn(req.user.id,req.params.id,req.body||{});
      res.status(fn===service.create && !data.replayed?201:200).json({data});
    } catch(e){next(e);}
  };
}
router.get('/',run(service.list));
router.get('/:id',run((uid,id)=>service.detail(uid,id)));
router.post('/',run(service.create));
router.post('/:id/payments',run(service.pay));
module.exports=router;
