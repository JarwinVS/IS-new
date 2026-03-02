//model from services

class ServiceModel {
  String? horarioService;
  int? timeService;

  String? nameServicePersona;
  String? serviceName;
  String? serviceDescription;
  int? servicePrice;
  String? categoryName;
  String? photo;
  bool? domicilio;
  String? starhour;
  String? finhour;
  String? local;
  int? typeService;
  int? calification;
  String? stateService;

  ServiceModel(
      {this.serviceName,
      this.serviceDescription,
      this.servicePrice,
      this.timeService,
      this.starhour,
      this.finhour,
      this.typeService,
      this.domicilio,
      this.calification,
      this.local,
      this.stateService});

  ServiceModel fromJson(Map<String, dynamic> json) {
    //  ServiceModel aux = new ServiceModel();

    return ServiceModel(
      serviceName: json['ServiceName'] ?? '',
      serviceDescription: json['ServiceDescription'] ?? '',
      servicePrice: json['ServicePrice'] ?? '',
      timeService: json['ServiceTime'] ?? '',
      starhour: json['ServiceStartHour'] ?? '',
      finhour: json['ServiceEndHour'] ?? '',
      typeService: json['ServiceType_IdServiceType'] ?? '',
      domicilio: json['ServiceDomicilio'] ?? '',
      calification: json['ServiceCalification'] ?? '',
      local: json['ServiceOptionalLocal'] ?? '',
      stateService: json['SPState'] ?? '',
    );
  }
}
