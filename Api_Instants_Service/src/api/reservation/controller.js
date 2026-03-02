const repo = require('./repository');
const moment = require('moment');


/**
 * obtiene los datos de hora inicio, hora fin y el tiempo del servicio de un servicio
 * @param {IdService} // ide del servicio
 * @returns datos de las horas
 */
const getServiceHourAviable = async (req, res) => {
  try {
    const { IdService, date } = req.params;
    const [data] = await repo.getServiceHourAviable(IdService);
    const data2 = await repo.getServiceHoursReservation(IdService, date);

    const arrReservation = []
    if (data2[0].reservation != null) {
      for (let i = 0; i < data2.length; i++) {
        let hour = data2[i].reservation;
        let hour2 = hour.split(',');
        hour2.forEach(element => {
          var myDate = moment(element, 'hh:mm A')
          let hourReservation = (moment(myDate).format('HH:mm:ss'));
          arrReservation.push(hourReservation)
        });
        data2[i] = hour2;

      }
    }

    var horaActual = moment().format("HH");
    var fechaActual = moment().format("YYYY-MM-DD");

    let arr = [];
    const hourini = moment(data.ServiceStartHour, 'HH:mm:ss')
    const arr1 = hourini.format('HH:mm:ss');
    const hourini2 = hourini.format('HH');
    if (fechaActual == date && hourini2 > horaActual) {
      arr.push(arr1)
    }
    if (date > fechaActual) {
      arr.push(arr1)
    }


    const hourfin = moment(data.ServiceEndHour, 'HH:mm:ss')
    const hourfin2 = hourfin.format('HH');

    var hora = 3600;
    var horaInicio = horaEnSegundos(hourini2);
    var horaFin = horaEnSegundos(hourfin2);
    var progresion = minutosEnSegundos(data.ServiceTime);

    function horaEnSegundos(q) {
      return q * 60 * 60;
    }

    function minutosEnSegundos(q) {
      return q * 60;
    }


    while (horaInicio < horaFin) {
      horaInicio = horaInicio + progresion;
      var hora = parseInt(horaInicio / 3600) % 24;
      var minutos = parseInt(horaInicio / 60) % 60;
      var segundos = horaInicio % 60;
      var resultado = (hora < 10 ? "0" + hora : hora) + ":" + (minutos < 10 ? "0" + minutos : minutos) + ":" + (segundos < 10 ? "0" + segundos : segundos);
      if (fechaActual == date && hora > horaActual) {
        arr.push(resultado);
      }
      if (date > fechaActual) {
        arr.push(resultado);
      }


    }

    for (let i = 0; i < arrReservation.length; i++) {
      for (let j = 0; j < arr.length; j++) {
        if (arrReservation[i] == arr[j]) {
          arr.splice(j, 1)
        }
      }

    }
    arr.pop();

    res.status(200).send(arr);
  } catch (error) {
    res.status(500).send({ message: error });
  }
};

/**
 * obtiene los datos de hora inicio, hora fin y el tiempo del servicio de un servicio
 * @param {IdService} // ide del servicio
 * @returns datos de las horas
 */
const getServiceHours = async (req, res) => {
  try {
    const { IdService } = req.params;
    const data = await repo.getServiceHours(IdService);
    res.status(200).send(data);
  } catch (error) {
    res.status(500).send({ message: error });
  }
};

/**
 * obtiene los datos de las horas reservadas de un servicio en una fecha
 * @param {IdService}, // ide del servicio
 * @param {date} // una fecha
 * @returns datos de las horas de la reserva
 */
const getServiceHoursReservation = async (req, res) => {
  try {
    const { IdService, date } = req.params;
    const data = await repo.getServiceHoursReservation(IdService, date);
    console.log(data[0]);
    if (data[0].reservation != null) {
      for (let i = 0; i < data.length; i++) {
        let hour = data[i].reservation;
        let hour2 = hour.split(',');
        data[i].reservation = hour2;
      }
      res.status(200).send(data[0]);
    } else {
      res.status(200).send({ message: 'No hay datospara mostrar' });
    }


  } catch (error) {
    res.status(500).send({ message: error });
  }
};

/**
 * esta funcion inserta una reserva
 * @param {ReservationDate}//fecha a reservar )
 * @param {ReservationHour} // hora a reservar 
 * @param {ReservationRegisterDate} // fecha en la que seresrvo
 * @param {idService} // id del servicio 
 * @param {Person_IdPerson} // id de la persona 
 * @param {ReservationReasonCancellation} //
 * @param {reservationName} // nombre de la reserva 
 * @param {reservationHome} // domicilio
 * @param {timeHome} // tiempo dezplasamiento 
 * @returns Transacion Exitosa
 */
const postReservation = async (req, res) => {
  try {
    const {
      ReservationDate,
      ReservationHour,
      ReservationRegisterDate,
      idService,
      Person_IdPerson,
      ReservationReasonCancellation,
      reservationName,
      reservationHome,
      timeHome,
      phone
    } = req.body;
    var id = await repo.idService(idService)
    var ServicePerson_IdServicePerson = id[0].IdServicePerson;

    var data2 = await repo.serviceA(ServicePerson_IdServicePerson);

    if (data2[0].SPState == "A") {
      const data = await repo.postReservation(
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
      );
      if (data != "") {
        res.status(200).send({ message: 'Transacción Exitosa' });
      } else {
        res.status(500).send({ message: data.sqlMessage });
      }
    } else {
      res.status(500).send({ message: "Servicio inactivo" });
    }

  } catch (error) {
    res.status(500).send({ message: "Verifique sus datos " });
  }
};

/**
 * obtiene los datos de las reservas que han echo a un servicio de una persona incluyendo las reservas
 * del mismo usuario dueño del servicio
 * @param {IdService}, // ide del servicio
 * @param {date} // una fecha
 * @returns datos de las reservas 
 */
const getReservationUser = async (req, res) => {
  try {
    const { IdPerson, date } = req.params;
    const data = await repo.getReservationUser(IdPerson, date);
    res.status(200).send(data);
  } catch (error) {
    res.status(500).send({ message: error });
  }
};

/**
 * obtiene los datos de las reservas que han echo un usuario en servicios diferentes al de el mismo
 * @param {IdService}, // ide del servicio
 * @param {date} // una fecha
 * @returns datos de las reservas 
 */
const getReservationUser2 = async (req, res) => {
  try {
    const { IdPerson, date } = req.params;
    const data = await repo.getReservationUser2(IdPerson, date);
    res.status(200).send(data);
  } catch (error) {
    res.status(500).send({ message: error });
  }
};

/**
 * obtiene los datos de una reserva
 * @param {IdReservation}, // id de la reserva
 * @returns datos de las reservas 
 */
const getReservation = async (req, res) => {
  try {
    const { IdReservation } = req.params;
    const data = await repo.getReservation(IdReservation);
    res.status(200).send(data);
  } catch (error) {
    res.status(500).send({ message: error });
  }
};

/**
 * cambia el estado de la reserva a "I"
 * @param {IdReservation}, // id de la reserva
 * @returns Reserva cancelada correctamente
 */
const deleteReservation = async (req, res) => {
  try {
    const {
      IdReservation,
    } = req.params;

    const data = await repo.deleteReservation(
      IdReservation
    );
    if (data != "") {
      res.status(200).send({ message: 'Reserva cancelada correctamente' });
    } else {
      res.status(500).send({ message: data.sqlMessage });
    }

  } catch (error) {
    res.status(500).send({ error });
  }
};

const confirmReservation = async (req, res) => {
  try {
    const { IdReservation } = req.params;
    const data = await repo.confirmReservation(IdReservation);
    if (data != "") {
      res.status(200).send({ message: 'Reserva confirmada correctamente' });
    } else {
      res.status(500).send({ message: 'No se puede confirmar la reserva' });
    }
  } catch (error) {
    res.status(500).send({ error });
  }
};

const AssistedConfirmedReservation = async (req, res) => {
  try {
    const { IdReservation } = req.params;
    const data = await repo.AssistedConfirmedReservation(IdReservation);
    if (data != "") {
      res.status(200).send({ message: 'La reserva confirmada fue asistida' });
    } else {
      res.status(500).send({ message: 'No se puede confirmar la reserva' });
    }
  } catch (error) {
    res.status(500).send({ error });
  }
};

const UnassistedConfirmedReservation = async (req, res) => {
  try {
    const { IdReservation } = req.params;
    const data = await repo.UnassistedConfirmedReservation(IdReservation);
    if (data != "") {
      res.status(200).send({ message: 'La reserva confirmada no fue asistida' });
    } else {
      res.status(500).send({ message: 'No se puede confirmar la reserva' });
    }
  } catch (error) {
    res.status(500).send({ error });
  }
};

module.exports = {
  postReservation,
  getServiceHours,
  getServiceHoursReservation,
  getReservationUser,
  getReservationUser2,
  deleteReservation,
  getReservation,
  confirmReservation,
  AssistedConfirmedReservation,
  UnassistedConfirmedReservation,
  getServiceHourAviable
};
