const router = require('express').Router();
const contorllerPayment = require('./controller');
const { verifytokenUser } = require('../../utils/verifitoke');


router.get('/getToken/:IdPlan/:token', verifytokenUser, contorllerPayment.getToken);
router.post('/postPayment', verifytokenUser, contorllerPayment.postPayment);
router.use('/getPayments/:IdPerson',verifytokenUser,contorllerPayment.getPayments)

module.exports = router;
