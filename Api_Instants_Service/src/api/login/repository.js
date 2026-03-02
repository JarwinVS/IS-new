const knex = require('../../database');

const getUsersLogin = async (Phone) => {
  const query = await knex
    .select(
      'IdPerson',
      'PersonName',
      'PersonIdentification',
      'PersonPhone1',
      'PersonPhone2',
      'PersonPhoto',
      'PersonAddress',
      'PersonDateBirth',
      'PersonAge',
      'PersonNameUser',
      'PersonNit',
      'PersonProfession',
      'PersonState',
      'DocumentType',
      'Gender',
      'Role',
      'City',
      'Department',
      'country'
    )
    .from('Person')
    .join(
      'DocumentType',
      'Person.DocumentType_IdDocumentType',
      'DocumentType.IdDocumentType'
    )
    .join('Gender', 'Person.Gender_IdGender ', 'Gender.IdGender')
    .join('Role', 'Person.Role_IdRole', 'Role.IdRole')
    .join('Ubication','Person.Ubication_IdUbication','Ubication.IdUbication')
    .where({
      PersonPhone1: Phone
    });
  return query;
};
const UpdateToken = async (Phone, tokenUser) => {
  const query = await knex('Person')
    .where({ PersonPhone1: Phone })
    .where('Role_IdRole', '2')
    .update({ TokenUser: tokenUser });
  return query;
};
module.exports = { getUsersLogin, UpdateToken };
