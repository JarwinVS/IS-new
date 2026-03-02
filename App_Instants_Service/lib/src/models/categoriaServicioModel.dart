//model from Category of a service

class CategoriaServicioModel {
  String? name;
  int? id;
  String? imagen;

  CategoriaServicioModel({this.id, this.name, this.imagen});

  List<CategoriaServicioModel>? information;
  List<CategoriaServicioModel>? informationaux;

  CategoriaServicioModel fromJson(Map<String, dynamic> json) {
    CategoriaServicioModel aux = new CategoriaServicioModel();
    aux.name = json["CategoryName"];
    aux.id = json["IdCategory"];
    aux.imagen = json["ImagenCategory"];

    return aux;
  }
}
