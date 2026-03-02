const router = require('express').Router();
const contorllerReservation = require('./controller');
const { verifytokenUser } = require('../../utils/verifitoke');

router.post('/postReservation', verifytokenUser, contorllerReservation.postReservation);
router.get('/getServiceHours/:IdService',verifytokenUser,contorllerReservation.getServiceHours)
router.get('/getServiceHourAviable/:IdService/:date',verifytokenUser,contorllerReservation.getServiceHourAviable)
router.get('/getServiceHoursReservation/:IdService/:date',verifytokenUser,contorllerReservation.getServiceHoursReservation)
router.get('/getReservationUser/:IdPerson/:date',verifytokenUser,contorllerReservation.getReservationUser)
router.get('/getReservationUser2/:IdPerson/:date',verifytokenUser,contorllerReservation.getReservationUser2)
router.delete('/deleteReservation/:IdReservation', verifytokenUser, contorllerReservation.deleteReservation)
router.get('/getReservation/:IdReservation',verifytokenUser,contorllerReservation.getReservation)
router.put('/confirmReservation/:IdReservation', verifytokenUser, contorllerReservation.confirmReservation)
router.put('/AssistedConfirmedReservation/:IdReservation', verifytokenUser, contorllerReservation.AssistedConfirmedReservation)
router.put('/UnassistedConfirmedReservation/:IdReservation', verifytokenUser, contorllerReservation.UnassistedConfirmedReservation)

module.exports = router;