const knex = require('../../database');

const getUsers = async () => {
  const query = await knex.select().from('Role');
  return query;
};

module.exports = { getUsers };
