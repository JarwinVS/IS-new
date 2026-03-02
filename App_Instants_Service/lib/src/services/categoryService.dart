import 'package:dio/dio.dart';
import 'package:instant_service/src/utilities/constant.dart';

import 'package:instant_service/src/models/categoriaServicioModel.dart';

class ListarCategoriaServicio {
  ListarCategoriaServicio._internal();
  static ListarCategoriaServicio _instance =
      ListarCategoriaServicio._internal();
  static ListarCategoriaServicio get instance => _instance;

  final Dio _dio = Dio(
    BaseOptions(baseUrl: Utilities.urlApi),
  );
  /*
   This is an asynchronous type method that receives as a parameter the token, 
   and through a get method, it communicates with the API, and it returns a list of objects,
   these objects are categories list of services
    */

  Future<List<CategoriaServicioModel>> getCategoriaServicioModel(
      String token) async {
    var response = await this._dio.get(
          "/service/getCategory",
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Content-Type': 'application/json; charset=UTF-8',
              'Authorization': 'Bearer $token',
            },
          ),
        );

    print("response.body--------------------------");
    print(response.data);
    CategoriaServicioModel x = new CategoriaServicioModel();
    if (response.statusCode == 200) {
      List<CategoriaServicioModel> aux = [];
      // List data = jsonDecode(response.data);

      for (var i = 0; i < response.data.length; i++) {
        CategoriaServicioModel stData = new CategoriaServicioModel();
        stData = x.fromJson(response.data[i]);
        aux.add(stData);
      }
      return aux;
    } else {
      throw Exception('Failed to load categoria');
    }
  }
}
