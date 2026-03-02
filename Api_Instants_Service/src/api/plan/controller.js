const repo = require('./repository');


/**
 * obtiene los datos de los planes
 * @param {}
 * @returns datos de plan
 */
const getPlan = async (req, res) => {
  try {
    const data = await repo.getPlan();
    res.status(200).send(data);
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
 const postPlan = async (req, res) => {
  try {
    const {
      ServicePerson_IdServicePerson,
      Plan_IdPlan
    } = req.body;
    const data = await repo.postPlan(
      ServicePerson_IdServicePerson,
      Plan_IdPlan
    );
    if (data != "") {
      res.status(200).send({ message: 'Transacción Exitosa' });
    } else {
      res.status(500).send({ message: data.sqlMessage });
    }
  } catch (error) {
    res.send(error);
  }
};

module.exports = {getPlan, postPlan};
