//Exports all endpoints of availability
const express = require('express');
const genericRoutes = express.Router();

const entity = require('./entity');
const user = require('./user');
const login = require('./login');
const service = require('./service');
const plan = require('./plan');
const news = require('./news');
const profile = require('./profile');
const reservation = require('./reservation')
const notification = require('./notifications')
const Payment = require('./payment');

genericRoutes.use('/entity', entity);
genericRoutes.use('/user', user);
genericRoutes.use('/login', login);
genericRoutes.use('/service', service);
genericRoutes.use('/plan', plan);
genericRoutes.use('/news', news);
genericRoutes.use('/profile', profile);
genericRoutes.use('/reservation', reservation)
genericRoutes.use('/notification',notification)
genericRoutes.use('/Payment',Payment)

module.exports = genericRoutes;
