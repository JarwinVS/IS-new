//model type new of news

class TypeNewModel {
  String? nameTypeNew;
  int? idTypeNew;

  TypeNewModel({this.idTypeNew, this.nameTypeNew});

  List<TypeNewModel>? information;

  TypeNewModel fromJson(Map<String, dynamic> json) {
    TypeNewModel aux = new TypeNewModel();
    aux.idTypeNew = json["IdTypeNews"];
    aux.nameTypeNew = json["NameTypeNews"];

    return aux;
  }
}
