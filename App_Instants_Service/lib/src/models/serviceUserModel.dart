//model list services

class ServiceUserModel {
  List<ServiceUserModel>? information;
  int? idService;
  int? idServiceType;
  int? idCategory;
  String? horarioService;
  int? timeService;
  String? phone1;
  String? phone2;
  //String serviceState;
  String? nameServicePersona;
  String? serviceName;
  String? serviceDescription;
  int? servicePrice;
  String? ubication;
  String? nameTypeService;
  String? categoryName;
  String? photo;
  int? calification;
  String? stateService;
  String? serviceDomicilio;

  //ServiceModel( );

  ServiceUserModel(
      {this.horarioService,
      this.timeService,
      this.nameServicePersona,
      this.phone1,
      this.categoryName,
      this.serviceName,
      this.serviceDescription,
      this.servicePrice,
      this.nameTypeService,
      this.idService,
      this.photo,
      this.calification,
      this.ubication,
      this.idCategory,
      this.idServiceType,
      this.serviceDomicilio});

  ServiceUserModel fromJson(Map<dynamic, dynamic> json) {
    ServiceUserModel aux = new ServiceUserModel();
    aux.idService = json['IdService'] ?? 0;
    aux.idCategory = json['IdCategory'] ?? 0;
    aux.idServiceType = json['IdServiceType'] ?? 0;
    aux.serviceName = json['ServiceName'] ?? '';
    aux.serviceDescription = json['ServiceDescription'] ?? '';
    aux.servicePrice = json['ServicePrice'] ?? '';
    aux.nameTypeService = json['ServiceTypeName'] ?? '';
    aux.phone1 = json['PersonPhone1'] ?? '';
    aux.photo = json['PersonPhoto'] ?? '';
    aux.nameServicePersona = json['PersonName'] ?? '';
    aux.horarioService = json['horario'] ?? '';
    aux.timeService = json['ServiceTime'] ?? '';
    aux.categoryName = json['CategoryName'] ?? '';
    aux.calification = json['ServiceCalification'] ?? '';
    aux.stateService = json['SPState'] ?? '';
    aux.ubication = json['ServiceOptionalLocal'] ?? '';
    aux.serviceDomicilio = json['ServiceDomicilio'] ?? '';

    return aux;
  }
}
