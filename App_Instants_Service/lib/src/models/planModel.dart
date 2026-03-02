//model from plan

class PlanModel {
  String? name;
  String? price;
  int? duration;
  int? idPlan;

  PlanModel({this.name, this.price, this.duration, this.idPlan});

  PlanModel fromJson(Map<String, dynamic> json) {
    PlanModel aux = new PlanModel();
    aux.name = json['PlanName'];
    aux.price = json['Planprice'];
    aux.duration = json['TimePlan'];
    aux.idPlan = json['IdPlan'];

    return aux;
  }
}
