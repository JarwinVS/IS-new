class CityModel {
  final String nameCity;
  final int idCity;

  CityModel(this.idCity, this.nameCity);

  CityModel.fromJson(Map<String, dynamic> json)
      : idCity = json['id'],
        nameCity = json['name'];

  Map<String, dynamic> toJson() => {'id': idCity, 'name': nameCity};
}
