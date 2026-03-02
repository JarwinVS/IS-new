const repo = require('./repository');
const jwt = require('jsonwebtoken');
const { response } = require('express');

/**
 * esta funcion obtiene los datos de un usuario logeado del sistema
 * @param {Phone} // numero de telefono registrado 
 * @param {tokenUser} // token del dispositivo movil que es unico 
 * @returns datos de usuario logeado en el sistema
 */

const getUsersLogin = async (req, res) => {
  try {
    const { Phone, tokenUser } = req.body;
    const [data] = await repo.getUsersLogin(Phone);
    if (!data == []) {
      const data2 = await repo.UpdateToken(Phone, tokenUser);
      if (data2 == 1) {
        const token = await jwt.sign(
          { rol: data.Role, data: data },
          process.env.KEY_SECRET,
          {}
        );
        res.status(200).json({ data, token });
      } else {
        res.status(200).json({ data: [] });
      }
    } else {
      res.status(500).send({ Message: 'Credenciales Invalidas' });
    }
  } catch (error) {
    res.status(500).send({ Message: error.sqlMessage });
  }
};

module.exports = { getUsersLogin };
