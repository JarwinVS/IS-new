const knex = require('./../../database');

const getPlan = async () => {
  return await knex
    .select('IdPlan','PlanName', 'Planprice', 'TimePlan')
    .from('Plan')
    .where('PlanState', 'A');
};

const postPlan = async ( ServicePerson_IdServicePerson,Plan_IdPlan) => {
  return knex('Payments')
    .insert({
      ServicePerson_IdServicePerson: ServicePerson_IdServicePerson,
      Plan_IdPlan: Plan_IdPlan});
};

module.exports = { getPlan, postPlan};
