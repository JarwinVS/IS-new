import 'package:instant_service/src/utilities/constant.dart';

import 'package:dio/dio.dart';
import 'package:instant_service/src/models/sessionModel.dart';
import 'package:instant_service/src/models/typeService_model.dart';

class ListarTipoServicioService {
  ListarTipoServicioService._internal();
  static ListarTipoServicioService _instance =
      ListarTipoServicioService._internal();
  static ListarTipoServicioService get instance => _instance;
  Session session = new Session();
  final Dio _dio = Dio(
    BaseOptions(baseUrl: Utilities.urlApi),
  );
  /*
   This is an asynchronous type method that receives as a parameter the id categoriçy service , 
   and through a get method, it communicates with the API, and it returns a list of objects,
   these objects are the types services  
    */

  // ignore: missing_return
  Future<List<TypeService>?> getTipoServicio(int idCategoryService) async {
    session.getSession();
    try {
      var response = await this._dio.get(
            "/service/getTypeService/$idCategoryService",
            options: Options(
              followRedirects: false,
              // will not throw errors
              validateStatus: (status) => true,
              headers: <String, String>{
                'Content-Type': 'application/json; charset=UTF-8',
                'Authorization': 'Bearer ${session.tokens}',
              },
            ),
          );

      TypeService x = new TypeService();

      if (response.statusCode == 200) {
        List<TypeService> aux = [];

        if (response.data == "no hay datos para mostrar") {
          return null;
        } else {
          // List data = jsonDecode(response.data);

          for (var i = 0; i < response.data.length; i++) {
            TypeService stData = new TypeService();
            stData = x.fromJson(response.data[i]);
            aux.add(stData);
          }
          return aux;
        }
      } else {
        throw Exception('Failed to load categoria');
      }
    } catch (e) {
      print(e);
      return null;
    }
  }
}
