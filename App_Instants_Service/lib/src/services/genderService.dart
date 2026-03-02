import 'package:instant_service/src/models/genderModel.dart';
import 'package:dio/dio.dart';
import 'package:instant_service/src/utilities/constant.dart';

class ListarGeneroProvider {
  /*
   This is an asynchronous type method  
   and through a get method, it communicates with the API, and it returns a list of objects,
   these objects are genders dispose
    */

  final Dio _dio = Dio(
    BaseOptions(baseUrl: Utilities.urlApi),
  );
  // ignore: missing_return
  Future<List<GenderModel>?> getGenero() async {
    var response = await this._dio.get("/user/getGender");

    if (response.statusCode == 200) {
      var datos = response.data;
      var registros = <GenderModel>[];
      for (datos in datos) {
        registros.add(GenderModel.fromJson(datos));
      }
      return registros;
    } else {
      print(
          "Request failed with status: NO SIRVE ESTA MONDA ${response.statusCode}.");
      return null;
    }
  }
}
