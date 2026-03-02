const repo = require('./repository');
const jwt = require('jsonwebtoken');


/**
 * obtiene el token verificando que exista con usuario en estado activo y trae los datos delplan elegido
 * @param {IdPlan}
 * @param {token}
 * @returns token y datos delplan elegido
 */
const getToken = async (req, res) => {
  try {
    const { IdPlan, token } = req.params;
    const [data] = await repo.getPlan(IdPlan)
    if ([data] != "") {
      var verify = await jwt.verify(token, process.env.KEY_SECRET);
      res.send({ token: verify.data, data })
    } else {
      res.status(200).send({ message: "Error plan no existe " });
    }
  } catch (error) {
    res.status(500).send({ message: error });
  }
};

/**
 * esta funcion inserta un Payments y la relaciona con la personaServicio
 * @param {ServicePerson_IdServicePerson}//id de ServicePerson(servicio relacionado con la persona)
 * @param {Plan_IdPlan}// id del plan 
 * @returns Transacion Exitosa
 */
const postPayment = async (req, res) => {
  try {
    const { IdPerson, Plan_IdPlan } = req.body;

    const [month] = await repo.monthPlan(Plan_IdPlan);

    var dateFinishPayments = new Date()
    dateFinishPayments.setMonth(dateFinishPayments.getMonth() + month.TimePlan)
    const FinishPayments = dateFinishPayments.getFullYear() + "-" + (dateFinishPayments.getMonth() + 1) + "-" + dateFinishPayments.getDate()

    const data = await repo.postPayment(IdPerson, Plan_IdPlan, FinishPayments);
    if (data == 2) {
      res.status(200).send({ message: 'Transacción Exitosa' });
    } else {
      res.status(500).send({ message: data.sqlMessage });
    }
  } catch (error) {
    res.send(error);
  }
};

const getPayments = async (req, res) => {
  try {
    const { IdPerson } = req.params;
    const data = await repo.getPayments(IdPerson);
    if (data != "") {
      res.status(200).send(data);
    } else {
      res.status(200).send("no hay datos para mostrar");
    }

  } catch (error) {
    res.status(500).send({ message: error });
  }
};

module.exports = { getToken, postPayment, getPayments };
