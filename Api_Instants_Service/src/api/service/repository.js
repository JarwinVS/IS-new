const knex = require('./../../database');

const postService = async ({
  IdPerson,
  ServiceName,
  ServiceDescription,
  ServicePrice,
  ServiceStartHour,
  ServiceEndHour,
  ServiceOptionalLocal,
  ServiceOptionalLatitude,
  ServiceOptionalLongitude,
  ServiceType_IdServiceType,
  ServiceTime,
  ServiceDomicilio,
  ServiceCalification,
  FinishService,
  SPState,
  FkPayment
}) => {
  return knex
    .transaction(function (t) {
      return knex('Service')
        .transacting(t)
        .insert({
          ServiceName: ServiceName,
          ServiceDescription: ServiceDescription,
          ServicePrice: ServicePrice,
          ServiceStartHour: ServiceStartHour,
          ServiceEndHour: ServiceEndHour,
          ServiceOptionalLocal: ServiceOptionalLocal,
          ServiceOptionalLatitude: ServiceOptionalLatitude,
          ServiceOptionalLongitude: ServiceOptionalLongitude,
          ServiceType_IdServiceType: ServiceType_IdServiceType,
          ServiceTime: ServiceTime,
          ServiceDomicilio: ServiceDomicilio,
          ServiceCalification: ServiceCalification
        })
        .then(function (IdService) {
          return knex('ServicePerson')
            .transacting(t)
            .insert({
              Service_IdService: IdService,
              Person_IdPerson: IdPerson,
              FinishService: FinishService,
              SPState: SPState,
              FkPayment: FkPayment
            })
            .then(t.commit)
            .catch(t.rollback);
        })
    })
    .then(function (e) {
      return 2;
    })
    .catch(function (e) {
      return e;
    });
};
const getServiceActivo = async (IdPerson) => {
  return knex('Person')
    .select(
      'IdService',
      'ServiceName',
      'CategoryName',
      'ServiceTypeName',
      'ServiceDescription',
      'ServicePrice',
      'PersonPhoto',
      knex.raw('CONCAT("Desde ",ServiceStartHour," hasta ",ServiceEndHour) as horario'),
      'ServiceTime',
      'ServiceOptionalLocal',
      'ServiceDomicilio',
      'PersonName',
      'PersonPhone1',
      'PersonPhone2',
      'ServiceCalification',
      'IdServicePerson',
      'SPState'
    )
    .join('ServicePerson', 'Person.IdPerson', 'ServicePerson.Person_IdPerson')
    .join('Service', 'ServicePerson.Service_IdService', 'Service.IdService')
    .join('ServiceType', 'Service.ServiceType_IdServiceType', 'ServiceType.IdServiceType')
    .join('Category', 'ServiceType.Category_IdCategory', 'Category.IdCategory')
    .where({ Person_IdPerson: IdPerson })
    .where('SPState', 'A');
};

const getService = async (IdPerson) => {
  return knex('Person')
    .select(
      'IdService',
      'IdServiceType',
      'IdCategory',
      'ServiceName',
      'CategoryName',
      'ServiceTypeName',
      'ServiceDescription',
      'ServicePrice',
      'PersonPhoto',
      knex.raw('CONCAT("Desde ",ServiceStartHour," hasta ",ServiceEndHour) as horario'),
      'ServiceOptionalLocal',
      'ServiceDomicilio',
      'ServiceTime',
      'PersonName',
      'PersonPhone1',
      'PersonPhone2',
      'ServiceCalification',
      'IdServicePerson',
      'SPState'
    )
    .join('ServicePerson', 'Person.IdPerson', 'ServicePerson.Person_IdPerson')
    .join('Service', 'ServicePerson.Service_IdService', 'Service.IdService')
    .join('ServiceType', 'Service.ServiceType_IdServiceType', 'ServiceType.IdServiceType')
    .join('Category', 'ServiceType.Category_IdCategory', 'Category.IdCategory')
    .where({ Person_IdPerson: IdPerson })
    .whereNot('SPState', 'I');
};

const getServiceIdService = async (IdService) => {
  return knex('Person')
    .select(
      'ServiceName',
      'CategoryName',
      'ServiceTypeName',
      'ServiceDescription',
      'ServicePrice',
      'PersonPhoto',
      knex.raw('CONCAT("Desde ",ServiceStartHour," hasta ",ServiceEndHour) as horario'),
      'ServiceTime',
      'PersonName',
      'PersonPhone1',
      'PersonPhone2',
      'ServiceCalification',
      'ServiceDomicilio',
      'IdServicePerson',
      'ServiceOptionalLocal'
    )
    .join('ServicePerson', 'Person.IdPerson', 'ServicePerson.Person_IdPerson')
    .join('Service', 'ServicePerson.Service_IdService', 'Service.IdService')
    .join('ServiceType', 'Service.ServiceType_IdServiceType', 'ServiceType.IdServiceType')
    .join('Category', 'ServiceType.Category_IdCategory', 'Category.IdCategory')
    .where('SPState', 'A')
    .where({ IdService: IdService });
};

const getCategory = async () => {
  return await knex
    .select('IdCategory', 'CategoryName', 'ImagenCategory')
    .from('Category')
    .where('CategoryState', 'A');
};

const getTypeService = async (Idcategory) => {
  return await knex
    .select('IdServiceType', 'ServiceTypeName', 'IdCategory')
    .from('ServiceType')
    .join('Category', 'ServiceType.Category_IdCategory', 'Category.IdCategory')
    .where('ServiceTypeState', 'A')
    .where({ Category_IdCategory: Idcategory });
};

const getServiceForCategory = async (Idcategory, IdPerson) => {
  return knex('ServicePerson')
    .select(
      'ServiceName',
      'CategoryName',
      'ServiceTypeName',
      'ServiceDescription',
      'ServicePrice',
      'PersonPhoto',
      knex.raw('CONCAT("Desde ",ServiceStartHour," hasta ",ServiceEndHour) as horario'),
      'ServiceTime',
      'PersonName',
      'PersonPhone1',
      'PersonPhone2',
      'ServiceCalification',
      'IdServicePerson',
      'IdService',
      'FinishService'
    )
    .join('Person', 'ServicePerson.Person_IdPerson', 'Person.IdPerson')
    .join('Service', 'ServicePerson.Service_IdService', 'Service.IdService')
    .join(
      'ServiceType',
      'Service.ServiceType_IdServiceType',
      'ServiceType.IdServiceType'
    )
    .join('Category', 'ServiceType.Category_IdCategory', 'Category.IdCategory')
    .where({ IdCategory: Idcategory })
    .andWhere({ SPState: 'A' })
    .whereNot('Person_IdPerson', IdPerson)
};

const StateServiceForCategory = async (Idcategory) => {
  return knex('ServicePerson')
    .select(
      'FinishService',
      'IdServicePerson'
    )
    .join('Service', 'ServicePerson.Service_IdService', 'Service.IdService')
    .join(
      'ServiceType',
      'Service.ServiceType_IdServiceType',
      'ServiceType.IdServiceType'
    )
    .join('Category', 'ServiceType.Category_IdCategory', 'Category.IdCategory')
    .where({ IdCategory: Idcategory })
};

const updateServicePerson = async (IdServicePerson) => {
  return knex('ServicePerson')
    .update({
      SPState: 'U'
    })
    .where({ IdServicePerson: IdServicePerson });
};

const updateService = async (
  IdService,
  ServiceName,
  ServiceDescription,
  ServicePrice,
  ServiceOptionalLocal,
  ServiceType_IdServiceType,
  ServiceTime,
  ServiceDomicilio,) => {
  return knex('Service')
    .update({
      ServiceName: ServiceName,
      ServiceDescription: ServiceDescription,
      ServicePrice: ServicePrice,
      ServiceOptionalLocal: ServiceOptionalLocal,
      ServiceType_IdServiceType: ServiceType_IdServiceType,
      ServiceTime: ServiceTime,
      ServiceDomicilio: ServiceDomicilio,
    })
    .where({ IdService: IdService });
};

const DleteService = async (IdService) => {
  return knex('ServicePerson')
    .update({ SPState: "I" })
    .where({ Service_IdService: IdService });
};

const postFilterService = async (
  rangePrice1,
  rangrPrice2,
  domicilio,
  local,
  calificacion,
  timeService
) => {
  return await knex('ServicePerson')
    .select(
      'ServiceName',
      'CategoryName',
      'ServiceTypeName',
      'ServiceDescription',
      'ServicePrice',
      'PersonPhoto',
      knex.raw('CONCAT("Desde ",ServiceStartHour," hasta ",ServiceEndHour) as horario'),
      knex.raw('(ServiceTime+ServiceTimeDomicilio) as ServiceTotalTime'),
      'PersonName',
      'PersonPhone1',
      'PersonPhone2',
      'ServiceCalification',
      'IdServicePerson'
    )
    .join('Person', 'ServicePerson.Person_IdPerson', 'Person.IdPerson')
    .join('Service', 'ServicePerson.Service_IdService', 'Service.IdService')
    .join(
      'ServiceType',
      'Service.ServiceType_IdServiceType',
      'ServiceType.IdServiceType'
    )
    .join('Category', 'ServiceType.Category_IdCategory', 'Category.IdCategory')
    .where('ServiceState', 'A')
    .whereBetween('ServicePrice', [rangePrice1, rangrPrice2])
    .where('ServiceDomicilio', domicilio)
    .where('ServiceOptionalLocal', local)
    .where('ServiceCalification', calificacion)
    .where('ServiceTime', '<=', timeService);
};

const postCommentCalifation = async (
  fkService,
  fkPerson,
  califation,
  comment) => {
  return knex('commentCalifation')
    .insert({
      fkService: fkService,
      fkPerson: fkPerson,
      califation: califation,
      comment: comment
    })
};


const getCommentCalifation = async (IdService) => {
  return await knex
    .select('idCommentCalifation', 'comment', 'califation')
    .from('commentCalifation')
    .where('commentCalifationState', 'A')
    .andWhere({ fkService: IdService });
};

const informationServiceReservation = async (IdService) => {
  return await knex
    .select(
      knex.raw('(SELECT COUNT(IdReservation) from Reservation ' +
        'inner join ServicePerson  on ServicePerson_IdServicePerson = IdServicePerson ' +
        'where Service_IdService = ' + IdService + ' and ReservationDate = DATE_SUB(CURDATE(),INTERVAL 1 DAY)) as ayer'),
      knex.raw('COUNT(IdReservation) as hoy'),
      knex.raw('(SELECT COUNT(IdReservation) from Reservation ' +
        'inner join ServicePerson  on ServicePerson_IdServicePerson = IdServicePerson ' +
        'where Service_IdService = ' + IdService + ' and ReservationDate = DATE_ADD(CURDATE(),INTERVAL 1 DAY)) as mañana'))
    .from('Reservation')
    .join('ServicePerson', 'ServicePerson_IdServicePerson', 'IdServicePerson')
    .where('Service_IdService', IdService)
    .andWhere('ReservationDate', knex.raw('CURDATE()'));
};

const finishService = async (IdPerson) => {
  return await knex
    .select('FinishService', 'SPState', 'FkPayment')
    .from('ServicePerson')
    .where({ Person_IdPerson: IdPerson })
    .groupBy('FinishService');
}

module.exports = {
  getService,
  DleteService,
  getCategory,
  getServiceIdService,
  getTypeService,
  postService,
  getServiceForCategory,
  postFilterService,
  updateService,
  getServiceActivo,
  postCommentCalifation,
  getCommentCalifation,
  informationServiceReservation,
  finishService,
  StateServiceForCategory,
  updateServicePerson
};
