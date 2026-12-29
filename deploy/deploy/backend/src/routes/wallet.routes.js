const router = require('express').Router();
const {authenticate} = require('../middlewares/auth');
const service = require('../services/checkout');
router.get('/', authenticate, async (req,res,next)=>{
  try { res.json({data:await service.wallet(req.user.id)}); } catch(e){ next(e); }
});
module.exports=router;
