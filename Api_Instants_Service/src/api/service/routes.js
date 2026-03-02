const router = require('express').Router();
const contorllerService = require('./controller');
const { verifytokenUser } = require('./../../utils/verifitoke');


router.post('/postService',verifytokenUser, contorllerService.postService);
router.get('/getServices/:IdPerson', verifytokenUser, contorllerService.getService);
router.get('/getCategory', verifytokenUser, contorllerService.getCategory);
router.get('/getTypeService/:Idcategory',verifytokenUser,contorllerService.getTypeService);
router.get('/getServiceForCategory/:Idcategory/:IdPerson',verifytokenUser,contorllerService.getServiceForCategory);
router.post('/postFilterService',verifytokenUser, contorllerService.postFilterService);
router.get('/getServiceIdService/:IdService', verifytokenUser, contorllerService.getServiceIdService);
router.delete('/DleteService/:IdService',verifytokenUser, contorllerService.DleteService);
router.put('/updateService',verifytokenUser, contorllerService.updateService);
router.get('/getServiceActivo/:IdPerson', verifytokenUser, contorllerService.getServiceActivo);
router.post('/postCommentCalifation',verifytokenUser,contorllerService.postCommentCalifation);
router.get('/getCommentCalifation/:IdService', verifytokenUser, contorllerService.getCommentCalifation);
router.get('/informationServiceReservation/:IdService', verifytokenUser, contorllerService.informationServiceReservation);

module.exports = router;
