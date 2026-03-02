const moment = require('moment');
const repo = require('./repository');

/**
 * esta funcion inserta un servicio y la relaciona con la persona
 * @param {IdPerson}// id de la persona 
 * @param {ServiceName}// nombre del servicio
 * @param {ServiceDescription}// descripcion del servico
 * @param {ServicePrice}// precio del servicio
 * @param {ServiceStartHour}// hora de pertura del servicio
 * @param {ServiceEndHour}// hora cierre del servicio
 * @param {ServiceOptionalLocal}// local del servicio si tiene
 * @param {ServiceOptionalLatitude}// latitud del local donde presta el servicio
 * @param {ServiceOptionalLongitude}// longitud del local donde presta el servicio
 * @param {ServiceType_IdServiceType}// id del tipo de servicio 
 * @param {ServiceTime}// tiempo aproximado que dura el servicio
 * @param {ServiceDomicilio}// si el servicio es a domicilio 
 * @param {ServiceCalification}// calificacion del servicio 
 * @returns Transacion Exitosa
 */
const postService = async (req, res) => {
  try {
    const {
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
      ServiceCalification
    } = req.body;
    const dateFinish = await repo.finishService(IdPerson)
    if (dateFinish != "") {
      FinishService = dateFinish[0].FinishService;
      SPState = dateFinish[0].SPState;
      FkPayment = dateFinish[0].FkPayment;
    } else {
      var dateFinishPayments = new Date()
      dateFinishPayments.setMonth(dateFinishPayments.getMonth() + 1)
      FinishService = dateFinishPayments.getFullYear() + "-" + (dateFinishPayments.getMonth() + 1) + "-" + dateFinishPayments.getDate();
      SPState = 'A',
      FkPayment = null;
    }
    const data = await repo.postService({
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
    });
    if (data == 2) {
      res.status(200).send({ message: 'Transacción Exitosa' });
    } else {
      res.status(500).send({ message: data.sqlMessage });
    }
  } catch (error) {
    res.status(500).send({ message: error });
  }
};

/**
 * esta funcion obtiene todos los servicios que tenga una persona 
 * @param {IdPerson}// id de la persona 
 * @returns datos de los servicios activos
 */
const getService = async (req, res) => {
  try {
    const { IdPerson } = req.params;
    const data = await repo.getService(IdPerson);
    if (data != "") {
      for (let i = 0; i < data.length; i++) {
        if (data[i].ServiceDomicilio == 1) {
          data[i].ServiceDomicilio = "si";
        } else {
          data[i].ServiceDomicilio = "no";
        }
      }
      res.status(200).send(data);
    } else {
      res.status(200).send("no hay datos para mostrar");
    }
  } catch (error) {
    res.status(500).send({ message: error });
  }
};
const getServiceActivo = async (req, res) => {
  try {
    const { IdPerson } = req.params;
    const data = await repo.getServiceActivo(IdPerson);
    if (data != "") {
      for (let i = 0; i < data.length; i++) {
        if (data[i].ServiceDomicilio == 1) {
          data[i].ServiceDomicilio = "si";
        } else {
          data[i].ServiceDomicilio = "no";
        }
      }
      res.status(200).send(data);
    } else {
      res.status(200).send("no hay datos para mostrar");
    }

  } catch (error) {
    res.status(500).send({ message: error });
  }
};

/**
 * esta funcion obtiene los datos de un servicios
 * @param {IdService}// id del servicio
 * @returns datos de los servicios activos
 */
const getServiceIdService = async (req, res) => {
  try {
    const { IdService } = req.params;
    const data = await repo.getServiceIdService(IdService);
    if (data != "") {
      if (data[0].ServiceDomicilio == 1) {
        data[0].ServiceDomicilio = "si";
      } else {
        data[0].ServiceDomicilio = "no";
      }
      res.status(200).send(data);
    } else {
      res.status(200).send("no hay datos para mostrar");
    }

  } catch (error) {
    res.status(500).send({ message: error });
  }
};

/**
 * obtiene los datos de las categorias
 * @param {}
 * @returns datos de categoria
 */
const getCategory = async (req, res) => {
  try {
    const data = await repo.getCategory();
    res.status(200).send(data);
  } catch (error) {
    res.status(500).send({ message: error });
  }
};

/**
 * obtiene los datos de tipo de servicio de acuerdo con el id de la categoria
 * @param {Idcategory}// id de la categoria
 * @returns datos de typo de servicio
 */
const getTypeService = async (req, res) => {
  try {
    const { Idcategory } = req.params;
    const data = await repo.getTypeService(Idcategory);
    if (data != "") {
      res.status(200).send(data);
    } else {
      res.status(200).send("no hay datos para mostrar");
    }

  } catch (error) {
    res.status(500).send({ message: error });
  }
};

/**
 * obtiene los datos de los servicios de acuerdo con el id de la categoria que no son mis servicios 
 * @param {Idcategory} // id de la categoria
 * @param {IdPerson} // id de la persona dueña del servicio
 * @returns datos de servicios
 */
const getServiceForCategory = async (req, res) => {
  try {
    const { Idcategory, IdPerson } = req.params;
    const dateState = await repo.StateServiceForCategory(Idcategory)
    if (dateState != "") {
      const fecha = moment().format('YYYY-MM-DD')
      dateState.forEach(element => {
        if (element.FinishService == null || element.FinishService < fecha) {
          let IdServicePerson = element.IdServicePerson
          const updateSPState = repo.updateServicePerson(IdServicePerson)
        }
      });
    }
    const data = await repo.getServiceForCategory(Idcategory, IdPerson);
    if (data != "") {
      res.status(200).send(data);
    } else {
      res.status(200).send("no hay datos para mostrar");
    }

  } catch (error) {
    res.status(500).send({ message: error });
  }
};

/**
 * esta funcion actualiza un servicio 
 * @param {IdService}// id del servicio 
 * @param {ServiceName}// nombre del servicio
 * @param {ServiceDescription}// descripcion del servico
 * @param {ServicePrice}// precio del servicio
 * @param {ServiceOptionalLocal}// local del servicio si tiene
 * @param {ServiceType_IdServiceType}// id del tipo de servicio 
 * @param {ServiceTime}// tiempo aproximado que dura el servicio
 * @param {ServiceDomicilio}// si el servicio es a domicilio 
 * @returns El servicio se actualizo correctamente
 */
const updateService = async (req, res) => {
  try {
    const {
      IdService,
      ServiceName,
      ServiceDescription,
      ServicePrice,
      ServiceOptionalLocal,
      ServiceType_IdServiceType,
      ServiceTime,
      ServiceDomicilio
    } = req.body;
    const data = await repo.updateService(
      IdService,
      ServiceName,
      ServiceDescription,
      ServicePrice,
      ServiceOptionalLocal,
      ServiceType_IdServiceType,
      ServiceTime,
      ServiceDomicilio
    );
    if (data != "") {
      res.status(200).send({ message: ' El servicio se actualizo correctamente' });
    } else {
      res.status(500).send({ message: 'no se encontro el servicio' });
    }
  } catch (error) {
    res.status(500).send({ message: error });
  }
};

/**
 * cambia el estado de servicePerson a "I"
 * @param {IdService}, // id del servicio
 * @returns El servicio se elimino correctamente
 */
const DleteService = async (req, res) => {
  try {
    const { IdService } = req.params;
    const data = await repo.DleteService(IdService);
    if (data != "") {
      res.status(200).send({ message: ' El servicio se elimino correctamente' });
    } else {
      res.status(500).send({ message: 'no se encontro el servicio' });
    }
  } catch (error) {
    res.status(500).send({ message: error });
  }
};

const postFilterService = async (req, res) => {
  try {
    const {
      rangePrice1,
      rangrPrice2,
      domicilio,
      local,
      calificacion,
      timeService
    } = req.body;
    const data = await repo.postFilterService(
      rangePrice1,
      rangrPrice2,
      domicilio,
      local,
      calificacion,
      timeService
    );
    res.status(200).send(data);
  } catch (error) {
    res.status(500).send({ message: error });
  }
};

/**
 * inserta calificacion y comentario de un servicio 
 * @param {fkService} // id del servicio
 * @param {fkPerson} // id de la persona
 * @param {califation} // calificacion 
 * @param {comment} // comentario
 * @returns Transacción Exitosa
 */
const postCommentCalifation = async (req, res) => {
  try {
    const {
      fkService,
      fkPerson,
      califation,
      comment
    } = req.body;
    console.log("asdfds");
    const data = await repo.postCommentCalifation(
      fkService,
      fkPerson,
      califation,
      comment
    );
    console.log(data + "sss");
    if (data != "") {
      res.status(200).send({ message: 'Transacción Exitosa' });
    } else {
      res.status(500).send({ message: data.sqlMessage });
    }
  } catch (error) {
    res.status(500).send({ message: error });
  }
};

/**
 * muestra los comentarios y calificacion de un servicio
 * @param {fkService} // id del servicio
 * @returns datos comentario, calificacion de el servicio
 */
const getCommentCalifation = async (req, res) => {
  try {
    const { IdService } = req.params;
    console.log(IdService + "sssss");
    const data = await repo.getCommentCalifation(IdService);
    if (data != "") {
      res.status(200).send(data);
    } else {
      res.status(200).send("no hay datos para mostrar");
    }
  } catch (error) {
    res.status(500).send({ message: error });
  }
};

/**
 * esta funcion me devuelve la cantidad reservas de ayer, hoy y mañana de un servicio
 * @param {IdService} // 
 * @returns devuelve la cantidad de reserva ayer, hoy, mañana
 */
const informationServiceReservation = async (req, res) => {
  try {
    const { IdService } = req.params;
    console.log(IdService + "sssss");
    const data = await repo.informationServiceReservation(IdService);
    if (data != "") {
      res.status(200).send(data);
    } else {
      res.status(200).send("no hay datos para mostrar");
    }
  } catch (error) {
    res.status(500).send({ message: error });
  }
};

module.exports = {
  getService,
  DleteService,
  getServiceIdService,
  getCategory,
  getTypeService,
  postService,
  getServiceForCategory,
  postFilterService,
  updateService,
  getServiceActivo,
  postCommentCalifation,
  getCommentCalifation,
  informationServiceReservation
};
