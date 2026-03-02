const router = require('express').Router();
const controllerLogin = require('./controller');

router.post('/', controllerLogin.getUsersLogin);

module.exports = router;
