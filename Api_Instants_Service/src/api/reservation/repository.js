const knex = require('../../database');

const getServiceHours = async (IdService) => {
  return await knex
    .select('ServiceStartHour', 'ServiceEndHour', 'ServiceTime')
    .from('Service')
    .where({ IdService: IdService });
};

const getServiceHourAviable = async (IdService) => {
  return await knex
    .select('ServiceStartHour', 'ServiceEndHour', 'ServiceTime')
    .from('Service')
    .where({ IdService: IdService });
};

const getServiceHoursReservation = async (IdService, date) => {
  return await knex
    .select(
      knex.raw('GROUP_CONCAT(DISTINCT Reservation.ReservationHour,"") as reservation'))
    .from('Service')
    .join('ServicePerson', 'IdService', 'Service_IdService')
    .join('Reservation', 'IdServicePerson', 'ServicePerson_IdServicePerson')
    .where({ IdService: IdService, ReservationDate: date, ReservationState: 'A' })
    .orderBy('Reservation.ReservationHour', 'desc')
};

const getServiceDaysAviable = async (IdPerson, date) => {
  return await knex
    .select(
      knex.raw('GROUP_CONCAT(DISTINCT Reservation.ReservationHour,"") as reservation'))
    .from('Service')
    .join('ServicePerson', 'IdService', 'Service_IdService')
    .join('Reservation', 'IdServicePerson', 'ServicePerson_IdServicePerson')
    .where({ IdService: IdService, ReservationDate: date })
};

const idService = async (Service_IdService) => {
  return await knex
    .select('IdServicePerson')
    .from('ServicePerson')
    .where({ Service_IdService: Service_IdService });
};

const serviceA = async (x) => {
  return await knex
    .select('SPState')
    .from('ServicePerson')
    .where({ IdServicePerson: x });
};

const postReservation = async (
  ReservationDate,
  ReservationHour,
  ReservationRegisterDate,
  ServicePerson_IdServicePerson,
  Person_IdPerson,
  ReservationReasonCancellation,
  reservationName,
  reservationHome,
  timeHome,
  phone
) => {
  return knex('Reservation')
    .insert({
      ReservationDate: ReservationDate,
      ReservationHour: ReservationHour,
      ReservationRegisterDate: ReservationRegisterDate,
      ServicePerson_IdServicePerson: ServicePerson_IdServicePerson,
      Person_IdPerson: Person_IdPerson,
      ReservationReasonCancellation: ReservationReasonCancellation,
      reservationName: reservationName,
      reservationHome: reservationHome,
      timeHome: timeHome,
      phone: phone
    });
};

const deleteReservation = async (
  IdReservation
) => {
  return knex('Reservation')
    .where({ IdReservation: IdReservation })
    .update({ReservationState: 'I',StateNotification: '0' });
};

const confirmReservation = async (
  IdReservation
) => {
  return knex('Reservation')
    .where({ IdReservation: IdReservation, ReservationState: 'A' })
    .update('ReservationState', 'C');
};

const AssistedConfirmedReservation = async (
  IdReservation
) => {
  return knex('Reservation')
    .where({ IdReservation: IdReservation, ReservationState: 'A' })
    .update('ReservationState', 'AA');
};

const UnassistedConfirmedReservation = async (
  IdReservation
) => {
  return knex('Reservation')
    .where({ IdReservation: IdReservation, ReservationState: 'A' })
    .update('ReservationState', 'AN');
};

const getReservationUser = async (IdPerson, date) => {
  return await knex
    .select(
      'ServicePerson.Service_IdService',
      'IdReservation',
      'IdPerson',
      'ReservationDate',
      'ReservationHour',
      'ReservationRegisterDate',
      'SPRegisterDate',
      'IdPerson',
      'PersonName',
      'phone')
    .from('Reservation')
    .join('ServicePerson', 'Reservation.ServicePerson_IdServicePerson', 'ServicePerson.IdServicePerson')
    .join('Person', 'ServicePerson.Person_IdPerson', 'Person.IdPerson')
    .where('ServicePerson.Person_IdPerson', IdPerson)
    .andWhere('ReservationDate', date)
    .andWhere('ReservationState', 'A')
};

const getReservationUser2 = async (IdPerson, date) => {
  return await knex
    .select(
      'ServicePerson.Service_IdService',
      'IdReservation',
      'IdPerson',
      'ReservationDate',
      'ReservationHour',
      'ReservationRegisterDate',
      'SPRegisterDate',
      'IdPerson',
      'PersonName')
    .from('Reservation')
    .join('ServicePerson', 'Reservation.ServicePerson_IdServicePerson', 'ServicePerson.IdServicePerson')
    .join('Person', 'ServicePerson.Person_IdPerson', 'Person.IdPerson')
    .where('Reservation.Person_IdPerson', IdPerson)
    .whereNot('ServicePerson.Person_IdPerson', IdPerson)
    .andWhere('ReservationDate', date)
    .andWhere('ReservationState', 'A')
};

const getReservation = async (IdReservation) => {
  return await knex
    .select(
      'ServicePerson.Service_IdService',
      'Reservation.Person_IdPerson',
      'ReservationDate',
      'ReservationHour',
      'ReservationState',
      'reservationName',
      'reservationHome',
      'timeHome',
      'ServiceName')
    .from('Reservation')
    .join('ServicePerson', 'Reservation.ServicePerson_IdServicePerson', 'ServicePerson.IdServicePerson')
    .join('Service','Service_IdService', 'IdService')
    .where({IdReservation: IdReservation})
};

module.exports = {
  postReservation,
  serviceA, idService,
  getServiceHours,
  getServiceHoursReservation,
  getServiceDaysAviable,
  getReservationUser,
  getReservationUser2,
  deleteReservation,
  getReservation,
  confirmReservation,
  AssistedConfirmedReservation,
  UnassistedConfirmedReservation,
  getServiceHourAviable
};
