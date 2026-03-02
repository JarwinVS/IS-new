const { Knex } = require('knex');
const knex = require('../../database');

const historyNotification = async (Person_IdPerson) => {
  const query = await knex
    .select(
      'idNotifications',
      'typeNotification',
      'title',
      'description',
      'dateNotifications',
      'fkPerson',
      'FkServiceRE',
      knex.raw('FLOOR(HOUR(TIMEDIFF(dateNotifications, NOW())) / 24) as Dias'),
      knex.raw('MOD(HOUR(TIMEDIFF(dateNotifications,  NOW() )), 24) as Horas'),
      knex.raw('MINUTE(TIMEDIFF(dateNotifications, NOW() )) as Minutos')
    )
    .from('notifications')
    .where({fkPerson: Person_IdPerson, stateNotification:'A' })
    .orderBy('dateNotifications','desc')
  return query;
};

const deleteNotification = async (
  idNotifications
) => {
  return knex('notifications')
    .where({ idNotifications: idNotifications })
    .update({stateNotification: 'I'});
};

const reservationNotification = async () => {
  const query = await knex
    .select(
      'TokenUser',
      'IdReservation',
      'ReservationDate',
      'ReservationHour',
      'ServiceName',
      'Reservation.Person_IdPerson',
      'IdService',
      'IdReservation'
    )
    .from('Reservation')
    .join('Person', 'Person_IdPerson', 'IdPerson')
    .join('ServicePerson', 'ServicePerson_IdServicePerson', 'IdServicePerson')
    .join('Service', 'Service_IdService', 'IdService')
    .where({ ReservationState: 'A', StateNotification: '1', ReservationDate: knex.raw('CURDATE()') });
  return query;
};

const reservationNotificationUser = async () => {
  const query = await knex
    .select(
      'TokenUser',
      'IdReservation',
      'ReservationDate',
      'ReservationHour',
      'ServiceName',
      'Reservation.Person_IdPerson',
      'IdService',
      'IdReservation',
      'ServicePerson.Person_IdPerson as user'
    )
    .from('Reservation')
    .join('ServicePerson', 'ServicePerson_IdServicePerson', 'IdServicePerson')
    .join('Person', 'ServicePerson.Person_IdPerson', 'IdPerson')
    .join('Service', 'Service_IdService', 'IdService')
    .where({ ReservationState: 'A', StateNotification: '0' });
  return query;
};

const insertNotification = async (
  idUser,
  title,
  Description,
  idService,
  TypeNotification
) => {
  return knex('notifications')
    .insert({
      fkPerson: idUser,
      title: title,
      description: Description,
      FkServiceRE: idService,
      typeNotification: TypeNotification
    })
};

const updateReservation = async (idReservation) => {
  return knex('Reservation')
    .where({ IdReservation: idReservation })
    .update({ StateNotification: 2 })
}

const updateReservationUser = async (idReservation) => {
  return knex('Reservation')
    .where({ IdReservation: idReservation })
    .update({ StateNotification: 1 })
}

const ServiceNotificationUser = async () => {
  const query = await knex
    .select(
      'TokenUser',
      'FinishService',
      'Person_IdPerson'
    )
    .from('Person')
    .join('ServicePerson', 'IdPerson', 'Person_IdPerson')
    .groupBy('Person_IdPerson')
  return query;
};

module.exports = {
  reservationNotification,
  insertNotification,
  updateReservation,
  reservationNotificationUser,
  updateReservationUser,
  historyNotification,
  deleteNotification,
  ServiceNotificationUser
};
