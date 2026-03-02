const router = require('express').Router();
const controllergetProfile = require('./controller');
const { verifytokenUser } = require('./../../utils/verifitoke');

router.get('/getProfile/:IdPerson',verifytokenUser, controllergetProfile.getProfile);
router.put('/updateProfile',verifytokenUser, controllergetProfile.updateProfile);

module.exports = router;