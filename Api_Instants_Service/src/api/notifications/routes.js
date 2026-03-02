const router = require('express').Router();
const controllerNotification = require('./controller');
const { verifytokenUser } = require('../../utils/verifitoke');

router.get('/historyNotification/:Person_IdPerson',verifytokenUser,controllerNotification.historyNotification)
router.delete('/deleteNotification/:idNotifications', verifytokenUser,controllerNotification.deleteNotification)

module.exports = router;
