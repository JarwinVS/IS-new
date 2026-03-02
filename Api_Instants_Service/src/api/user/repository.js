const knex = require('../../database');

const getTypeDocument = async () => {
  const query = await knex
    .select('IdDocumentType', 'DocumentType')
    .from('DocumentType')
    .where({ DocumentTypeState: 'A' });
  return query;
};

const getGender = async () => {
  const query = await knex
    .select('IdGender', 'Gender')
    .from('Gender')
    .where({ GenderState: 'A' });
  return query;
};

const postRegisterUser = async ({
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
}) => {
  return knex
    .transaction(function (t) {
      return knex('Ubication')
        .transacting(t)
        .insert({
          City: City,
          Department: Department,
          country: country
        })
        .then(function (IdUbication) {
          return knex('Person').transacting(t).insert({
            PersonName: PersonName,
            PersonIdentification: PersonIdentification,
            PersonPhone1: PersonPhone1,
            PersonAddress: PersonAddress,
            PersonPhoto: PersonPhoto,
            PersonDateBirth: PersonDateBirth,
            PersonAge: age,
            Gender_IdGender: Gender,
            DocumentType_IdDocumentType: DocumentType_IdDocumentType,
            Role_IdRole: 2,
            Ubication_IdUbication: IdUbication
          });
        })
        .then(function (IdPerson) {
          return knex('PersonEmployed')
            .transacting(t)
            .insert({
              idPersonFk: IdPerson,
              idEmployedFk: employed
            })
            .then(t.commit)
            .catch(t.rollback);
        });
    })
    .then(function (e) {
      return 2;
    })
    .catch(function (e) {
      return e;
    });
};

const getEmployed = async () => {
  const query = await knex
    .select(
      'idEmployed',
      knex.raw('CONCAT(identification, " - ", name) as "displayName"')
    )
    .from('Employed')
    .where({ employedState: 'A' });
  return query;
};

module.exports = { getTypeDocument, getGender, postRegisterUser, getEmployed };
