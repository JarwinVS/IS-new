//model from horary of service

class SchuleModel {
  String? starHourService;
  String? endHourService;
  int? durationService;

  SchuleModel({this.starHourService, this.endHourService});

  List<SchuleModel>? information;

  SchuleModel fromJson(Map<String, dynamic> json) {
    SchuleModel aux = new SchuleModel();
    aux.starHourService = json["ServiceStartHour"];
    aux.endHourService = json["ServiceEndHour"];
    aux.durationService = json["ServiceTime"];

    return aux;
  }
}
