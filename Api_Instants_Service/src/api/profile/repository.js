const knex = require('../../database');

const getProfile = async (IdPerson) => {
  const query = await knex
  .select(
    'PersonName',
    'PersonIdentification',
    'PersonPhone1',
    'PersonAddress',
    'PersonPhoto',
    'PersonDateBirth',
    'country',
    'Department',
    'City',
    'Gender',
    'IdGender'
  )
  .from('Person')
  .join('Ubication','Ubication_IdUbication','IdUbication')
  .join('Gender','Gender_IdGender','IdGender')
  .where({IdPerson: IdPerson});
  return query;
};

const getUbication = async (IdPerson) => {
  const query = await knex
    .select('Ubication_IdUbication')
    .from('Person')
    .where({ IdPerson: IdPerson });
  return query;
};

const updateProfile = async (
  IdPerson,
  PersonName,
  PersonAddress,
  PersonPhoto,
  PersonDateBirth,
  country,
  Department,
  City,
  Gender_IdGender,
  Ubication_IdUbication
) => {
  return knex
      .transaction(function (txr) {
          return knex('Person')
              .transacting(txr)
              .where({IdPerson: IdPerson})
              .update({
                PersonName: PersonName,
                PersonAddress: PersonAddress,
                PersonPhoto: PersonPhoto,
                PersonDateBirth: PersonDateBirth,
                Gender_IdGender: Gender_IdGender
              })
              .then(function () {
                  return knex('Ubication')
                      .transacting(txr)
                      .where({IdUbication: Ubication_IdUbication})
                      .update({
                        country: country,
                        Department: Department,
                        City: City
                      })
                      .then(txr.commit)
                      .catch(txr.rollback);

              });
      })
      .then(function (e) {
          return 2;
      })
      .catch(function (e) {
          throw e;
      });
};

module.exports = { getProfile, updateProfile, getUbication };
