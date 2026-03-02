//model from country appi

class CountryModel {
  final String nameCountry;
  final int idPais;

  CountryModel(this.idPais,this.nameCountry);

  CountryModel.fromJson(Map<String, dynamic> json) : idPais=json['id'], nameCountry = json['name'];

  Map<String, dynamic> toJson() => {'id':idPais,'name': nameCountry};
  
}
