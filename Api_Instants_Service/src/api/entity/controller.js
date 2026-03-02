const repo = require('./repository');

/**
 * obtiene los datos de los roles
 * @param {} 
 * @returns datos de roles
 */
const getUsers = async (req, res) => {
  try {
    const data = await repo.getUsers();
    res.status(200).json(data);
  } catch (error) {
    res.status(500).send(JSON.stringify(error));
  }
};

module.exports = { getUsers };
