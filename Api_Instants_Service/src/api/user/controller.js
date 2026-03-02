const repo = require('./repository');
const calculate = require('./../../utils/age');
/**
 * esta funcion obtiene todos los datos del tipo de documento
 * @param {}
 * @returns id de tipo de documento, tipo de docuemnto , estado
 */
const getTypeDocument = async (req, res) => {
  try {
    const data = await repo.getTypeDocument();
    res.status(200).send(data);
  } catch (error) {
    res.send(error);
  }
};

/**
 * esta funcion obtiene todos los datos de genero
 * @param {}
 * @returns id del genero,genero, estado
 */
const getGender = async (req, res) => {
  try {
    const data = await repo.getGender();
    res.status(200).send(data);
  } catch (error) {
    res.send(error);
  }
};

/**
 * esta funcion obtiene todos los datos de los empleados, para saber a traves de que empleaod se estan registrando a la app
 * @param {}
 * @returns id del employed, identifiacion y nombre concatenado
 */
const getEmployed = async (req, res) => {
  try {
    const data = await repo.getEmployed();
    console.log(data);
    res.status(200).send(data);
  } catch (error) {
    res.send(error);
  }
};

/**
 * esta funcion registra a un usuario, sin auntenticacion de google
 * @param {PersonName} //nombre de la persona
 * @param {PersonIdentification} // identificacion de la persona
 * @param {PersonPhone1}// telefono de la persona
 * @param {PersonAddress} // direccion de la persona
 * @param {PersonPhoto} // foto de la persona
 * @param {PersonDateBirth}// fecha de cumpleaños
 * @param {Gender_IdGender}// id del genero de la persona
 * @param {DocumentType_IdDocumentType}// id del tipo de documento de la persona
 * @param {City}// ciudad donde recide la persona
 * @param {Department}// departamento donde recide la persona
 * @param {country}// pais donde recide la persona
 * @returns Transacion Exitosa
 */
const postRegisterUser = async (req, res) => {
  try {
    const {
      PersonName,
      PersonIdentification,
      PersonPhone1,
      PersonAddress,
      PersonPhoto,
      PersonDateBirth,
      Gender,
      DocumentType_IdDocumentType,
      City,
      Department,
      country,
      employed
    } = req.body;
    let age = calculate.calculatesAge(PersonDateBirth);
    const data = await repo.postRegisterUser({
      PersonName,
      PersonIdentification,
      PersonPhone1,
      PersonAddress,
      PersonPhoto,
      PersonDateBirth,
      age,
      Gender,
      DocumentType_IdDocumentType,
      City,
      Department,
      country,
      employed
    });
    console.log('xxxxx ' + data);
    if (data == 2) {
      res.status(200).send({ message: 'Transacción Exitosa' });
    } else {
      res.status(500).send({ message: data.sqlMessage });
    }
  } catch (error) {
    res.send(error);
  }
};
module.exports = { getTypeDocument, getGender, postRegisterUser, getEmployed };
