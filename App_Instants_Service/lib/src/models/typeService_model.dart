//model type service model

class TypeService {
  String? name;
  int? id;
  int? idCategory;

  TypeService({this.id, this.name, this.idCategory});
  TypeService fromJson(Map<String, dynamic> json) {
    TypeService aux = new TypeService();
    aux.name = json["ServiceTypeName"];
    aux.id = json["IdServiceType"];
    aux.idCategory = json["IdCategory"];

    return aux;
  }
}
