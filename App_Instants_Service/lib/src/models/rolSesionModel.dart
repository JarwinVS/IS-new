import 'package:instant_service/src/models/dateSesionModel.dart';

//model save token and session dates
class RolSesion {
  final String token;
  final DateSesion dates;

  RolSesion({
    required this.dates,
    required this.token,
  });
  /*
   * parsea o deserializa los datos obtenidos de la Api 
   * y retorna un objeto DataSuperHeroe
   */
  static RolSesion fromJson(Map<String, dynamic> json) {
    return RolSesion(
        dates: DateSesion.fromJson(json['data']), token: json['token']);
  }
}
