import 'package:instant_service/src/utilities/constant.dart';

import 'package:dio/dio.dart';
import '../models/userTypeModel.dart';

class TypeUserService {
  /*
   This is an asynchronous type method  
   and through a get method, it communicates with the API, and it returns a list of objects,
   these objects are type documents 
    */
  final Dio _dio = Dio(
    BaseOptions(baseUrl: Utilities.urlApi),
  );
  // ignore: missing_return
  Future<List<TypeUser>?> getTypeUser() async {
    var response = await this._dio.get("/user/getEmployed");

    if (response.statusCode == 200) {
      var datos = response.data;
      var registros = <TypeUser>[];
      for (datos in datos) {
        registros.add(TypeUser.fromJson(datos));
      }
      return registros;
    } else {
      print(
          "Request failed with status: NO SIRVE ESTA MONDA ${response.statusCode}.");
      return null;
    }
  }
}
