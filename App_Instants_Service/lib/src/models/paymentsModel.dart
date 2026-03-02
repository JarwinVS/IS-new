//model from plan

class PaymentModel {
  String? name;
  String? fecha;
  String? fechaFin;

  PaymentModel({this.name, this.fechaFin, this.fecha});

  PaymentModel fromJson(Map<String, dynamic> json) {
    PaymentModel aux = new PaymentModel();
    aux.name = json['PlanName'];
    aux.fechaFin = json['dateFinishPayments'];
    aux.fecha = json['PaymentsDate'];

    return aux;
  }
}
