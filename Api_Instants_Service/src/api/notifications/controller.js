const repo = require('./repository');
const { key_firebase } = process.env;
const cron = require('node-cron');
const axios = require('axios');
const moment = require('moment');

const historyNotification = async (req, res) => {
  try {
    const { Person_IdPerson } = req.params;
    const data = await repo.historyNotification(Person_IdPerson);

    if (data != '') {
      res.status(200).send(data)
    } else {
      res.status(200).send('no hay notificaciones')
    }
  } catch (error) {
    res.status(500).send(JSON.stringify(error));
  }
};

const deleteNotification = async (req, res) => {
  try {
    const { idNotifications } = req.params;
    const data = await repo.deleteNotification(idNotifications);

    if (data != '') {
      res.status(200).send('Notificacion eliminada correctamente')
    } else {
      res.status(500).send('no hay notificaciones')
    }
  } catch (error) {
    res.status(500).send(JSON.stringify(error));
  }
};

/**
 * obtiene los datos de los roles
 * @param {} 
 * @returns datos de roles
 */
cron.schedule('*/1 * * * *', async () => {
  let TypeNotification = 'Reservation';
  const data = await repo.reservationNotification();
  if (data != '') {
    data.forEach(async (item) => {
      var hoy = new Date();
      var hora22 = hoy.getHours() + ':' + hoy.getMinutes() + ':' + hoy.getSeconds();
      const hour = moment(item.ReservationHour, "hh:mm A");
      var hora11 = hour.format('H:mm:ss').toString();
      var hora1 = (hora11).split(":"),
        hora2 = (hora22).split(":"),
        t1 = new Date(),
        t2 = new Date();
      t1.setHours(hora1[0], hora1[1], hora1[2]);
      t2.setHours(hora2[0], hora2[1], hora2[2]);
      t1.setHours(t1.getHours() - t2.getHours(), t1.getMinutes() - t2.getMinutes(), t1.getSeconds() - t2.getSeconds());
      var h = t1.getHours();
      var m = t1.getMinutes();
      if (h == 0 && m <= 30) {
        let title = 'Recordatoria de reserva';
        let Description = 'No olvidé su reserva para hoy a las ' +
          item.ReservationHour + ' en ' + item.ServiceName;
        let idUser = item.Person_IdPerson;
        let idService = item.IdService;
        let idReservation = item.IdReservation;
        if (item != '') {
          await axios
            .post(
              'https://fcm.googleapis.com/fcm/send',
              {
                to: item.TokenUser,
                notification: {
                  title: title,
                  body: Description
                }
              },
              {
                headers: {
                  Authorization: 'key=' + key_firebase
                }
              }
            )
            .then(async function (response) {
              await repo.insertNotification(
                idUser,
                title,
                Description,
                idService,
                TypeNotification
              );
              await repo.updateReservation(idReservation);
              title = '';
              Description = '';
            })
            .catch(function (error) {
              console.log(error)
            })
        }
      }
    });
  }
});

cron.schedule('*/1 * * * *', async () => {

  let TypeNotification = 'Reservation';
  const data = await repo.reservationNotificationUser();
  if (data != '') {
    data.forEach(async (item) => {
      let title = 'Reservación';
      let Description = 'Hay una nueva reservación el ' + item.ReservationDate +
        ' a las ' + item.ReservationHour;
      let idUser = item.user;
      let idService = item.IdService;
      let idReservation = item.IdReservation;
      if (item != '') {
        console.log("entro 1");
        await axios
          .post(
            'https://fcm.googleapis.com/fcm/send',
            {
              to: item.TokenUser,
              notification: {
                title: title,
                body: Description
              }
            },
            {
              headers: {
                Authorization: 'key=' + key_firebase
              }
            }
          )
          .then(async function (response) {
            await repo.insertNotification(
              idUser,
              title,
              Description,
              idService,
              TypeNotification
            );
            await repo.updateReservationUser(idReservation);
            title = '';
            Description = '';
          })
          .catch(function (error) {
            console.log(error)
          })
      }
    });
  }
});

cron.schedule('00 08 * * * ', async () => {

  let TypeNotification = 'Servicios vencidos';
  const data = await repo.ServiceNotificationUser();
  if (data != '') {
    data.forEach(async (item) => {
      const fecha = moment().format('YYYY-MM-DD')
      let title = 'Servicios';
      let Description = 'Tus servicios se han desactivado y ya no son visibles para otros usuarios, activa tu plan de manera fácil y segura desde la App.';
      let idUser = item.Person_IdPerson;
      let idService = null;
      let date = item.FinishService;
      if (item != '' && date != null && date < fecha) {
        console.log("entro 1");
        await axios
          .post(
            'https://fcm.googleapis.com/fcm/send',
            {
              to: item.TokenUser,
              notification: {
                title: title,
                body: Description
              }
            },
            {
              headers: {
                Authorization: 'key=' + key_firebase
              }
            }
          )
          .then(async function (response) {
            await repo.insertNotification(
              idUser,
              title,
              Description,
              idService,
              TypeNotification
            );
            title = '';
            Description = '';
          })
          .catch(function (error) {
            console.log(error)
          })
      }
    });
  }
});

module.exports = { historyNotification, deleteNotification };
