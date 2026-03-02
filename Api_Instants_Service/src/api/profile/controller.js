const repo = require('./repository');

/**
 * obtiene los datos del usuario deacuerdo con el id de usuario
 * @param {IdPerson} // ide del usuario
 * @returns datos de del usuario
 */
const getProfile = async (req, res) => {
  try {
    const { IdPerson } = req.params;
    const data = await repo.getProfile(IdPerson);
    if (data != "") {
      res.status(200).send(data);
    } else {
      res.status(200).send("no hay datos para mostrar");
    }
  } catch (error) {
    res.status(500).send(error);
  }
};

/**
 * actualiza el perfil del usuario deacuerdo con el id de usuario
 * @param {IdPerson} // id del usuario
 * @param {PersonName} // nombre del usuario
 * @param {PersonAddress} // direccion del usuario
 * @param {PersonPhoto} // foto del usuario
 * @param {PersonDateBirth} // fecha cumpleaños de usuario
 * @param {country} // paias del usuario
 * @param {Department} // departamento del usuario
 * @param {City} // ciudad del usuario
 * @param {Gender_IdGender} // id del genero del usuario 
 * @returns Datos Actualizados correctamente
 */
const updateProfile = async (req, res) => {
  try {
    const {
      IdPerson,
      PersonName,
      PersonAddress,
      PersonPhoto,
      PersonDateBirth,
      country,
      Department,
      City,
      Gender_IdGender
    } = req.body;

    var DataUbication = await repo.getUbication(IdPerson);
    var Ubication_IdUbication = DataUbication[0].Ubication_IdUbication;

      const data = await repo.updateProfile(
        IdPerson,
        PersonName,
        PersonAddress,
        PersonPhoto,
        PersonDateBirth,
        country,
        Department,
        City,
        Gender_IdGender,
        Ubication_IdUbication);
      if (data === 2) {
        res.status(200).send({ Message: "Datos Actualizados correctamente", state: "ok" });
      } else {
        res.status(500).send({ Message: " Error", state: "ERROR" });
      }
  } catch (error) {
    res.status(500).send(error);
  }
};

module.exports = { getProfile, updateProfile };
