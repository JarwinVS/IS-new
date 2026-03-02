const knex = require('../../database');

const getPlan = async (IdPlan) => {
  return await knex
    .select('IdPlan','PlanName', 'Planprice', 'TimePlan')
    .from('Plan')
    .where({ IdPlan: IdPlan });
}


const monthPlan = async (Plan_IdPlan) => {
  return await knex
    .select('TimePlan')
    .from('Plan')
    .where({ IdPlan: Plan_IdPlan });
}

const postPayment = async (IdPerson, Plan_IdPlan, FinishPayments) => {
  return knex
    .transaction(function (t) {
      return knex('Payments')
        .transacting(t)
        .insert({

          Plan_IdPlan: Plan_IdPlan,
          dateFinishPayments: FinishPayments,
          IdUserPayments: IdPerson
        })
        .then(function (IdPayments) {
          return knex('ServicePerson')
            .transacting(t)
            .where({ Person_IdPerson: IdPerson })
            .update({
              SPState: 'A',

              FkPayment: IdPayments,
              FinishService: FinishPayments
            })
            .then(t.commit)
            .catch(t.rollback);
        })
    })
    .then(function (e) {
      return 2;
    })
    .catch(function (e) {
      return e;
    });
};


const getPayments = async (IdPerson) => {
  return await knex
    .select('PlanName','PaymentsDate','dateFinishPayments')
    .from('Payments')
    .join('Plan', 'Plan_IdPlan', 'IdPlan')
    .where({ IdUserPayments: IdPerson });
};

module.exports = { getPlan, postPayment, monthPlan, getPayments };
