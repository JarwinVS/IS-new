//model from news

class NewModel {
  String? namePerson, fechaNews;
  String? nameService;
  String? nameNew;
  String? description;
  String? nameTypeNews, newsState;
  int? idNews, idService, fktypeNews;

  NewModel(
      {this.description,
      this.nameNew,
      this.namePerson,
      this.nameService,
      this.nameTypeNews,
      this.idNews,
      this.newsState,
      this.fechaNews,
      this.fktypeNews,
      this.idService});

  List<NewModel>? information;
  List<NewModel>? informationaux;

  NewModel fromJson(Map<String, dynamic> json) {
    NewModel aux = new NewModel();
    aux.namePerson = json["PersonName"] ?? '';
    aux.nameService = json["ServiceName"] ?? '';
    aux.nameNew = json["NewsName"] ?? '';
    aux.description = json["NewsDescriptions"] ?? '';
    aux.nameTypeNews = json["NameTypeNews"] ?? '';
    aux.idNews = json["IdNews"] ?? 0;
    aux.newsState = json["NewsState"] ?? '';

    aux.idService = json["Service_IdService"] ?? 0;
    aux.fechaNews = json["NewsDateHour"] ?? '';
    aux.fktypeNews = json["FkTypeNews"] ?? 0;

    return aux;
  }
}
