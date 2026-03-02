const router = require('express').Router();
const contorllerUser = require('./controller');

router.get('/getTypeDocument', contorllerUser.getTypeDocument);
router.get('/getGender', contorllerUser.getGender);
router.get('/getEmployed', contorllerUser.getEmployed);
router.post('/postRegisterUser', contorllerUser.postRegisterUser);

module.exports = router;
