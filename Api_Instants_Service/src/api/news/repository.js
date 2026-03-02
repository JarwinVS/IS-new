const knex = require('../../database');



const postNews = async (NewsName, NewsDescriptions, Service_IdService, NewsDateHour, FkTypeNews) => {
  return knex('News')
    .insert({
      NewsName: NewsName,
      NewsDescriptions: NewsDescriptions,
      Service_IdService: Service_IdService,
      NewsDateHour: NewsDateHour,
      FkTypeNews: FkTypeNews
    });
};

const getNews = async (ciudadService) => {
  return await knex('Ubication')
    .select(
      'PersonName',
      'ServiceName',
      'NewsName',
      'NewsDescriptions',
      'NameTypeNews'
    )
    .join('Person', 'Ubication.IdUbication', 'Person.Ubication_IdUbication')
    .join('ServicePerson', 'Person.IdPerson', 'ServicePerson.Person_IdPerson')
    .join('Service', 'ServicePerson.Service_IdService', 'Service.IdService')
    .join('News', 'Service.IdService', 'News.Service_IdService')
    .join('TypeNews', 'News.FkTypeNews', 'TypeNews.IdTypeNews')
    .where({ City: ciudadService })
    .where('SPState', 'A')
    .andWhere({ NewsState: 'A' });
};

const getNewsUser = async (IdPerson) => {
  return await knex('Person')
    .select(
      'PersonName',
      'ServiceName',
      'IdNews',
      'NewsName',
      'NewsDescriptions',
      'NameTypeNews',
      'NewsState'
    )
    .join('ServicePerson', 'Person.IdPerson', 'ServicePerson.Person_IdPerson')
    .join('Service', 'ServicePerson.Service_IdService', 'Service.IdService')
    .join('News', 'Service.IdService', 'News.Service_IdService')
    .join('TypeNews', 'News.FkTypeNews', 'TypeNews.IdTypeNews')
    .where({ IdPerson: IdPerson })
    .where('SPState', 'A')
    .andWhere({ NewsState: 'A' });
};

const deleteNews = async (IdNews) => {
  return knex('News')
    .where({ IdNews: IdNews })
    .update({ NewsState: 'I' });
};

const updateNews = async (
  NewsName,
  NewsDescriptions,
  NewsDateHour,
  IdNews) => {
  return knex('News')
    .where({ IdNews: IdNews })
    .update({
      NewsName: NewsName,
      NewsDescriptions: NewsDescriptions,
      NewsDateHour: NewsDateHour
    });
};

const getTypeNews = async () => {
  return await knex('TypeNews')
    .select(
      'NameTypeNews',
      'IdTypeNews'
    )
};
module.exports = { postNews, getNews, getTypeNews, deleteNews, updateNews, getNewsUser };
