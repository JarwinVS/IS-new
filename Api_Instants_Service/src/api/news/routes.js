const router = require('express').Router();
const contorllerPlan = require('./controller');
const { verifytokenUser } = require('../../utils/verifitoke');


router.post('/postNews', verifytokenUser, contorllerPlan.postNews);
router.get('/getNews/:ciudadService', verifytokenUser, contorllerPlan.getNews);
router.get('/getTypeNews', verifytokenUser, contorllerPlan.getTypeNews);
router.delete('/deleteNews/:IdNews',verifytokenUser,contorllerPlan.deleteNews)
router.put('/updateNews',verifytokenUser, contorllerPlan.updateNews)
router.get('/getNewsUser/:IdPerson', verifytokenUser, contorllerPlan.getNewsUser);

module.exports = router;
