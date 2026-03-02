const router = require('express').Router();
const contorllerPlan = require('./controller');
const { verifytokenUser } = require('./../../utils/verifitoke');


router.get('/getPlan', verifytokenUser, contorllerPlan.getPlan);
router.post('/postPlan', verifytokenUser, contorllerPlan.postPlan);

module.exports = router;
