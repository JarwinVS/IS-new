import 'package:instant_service/src/utilities/constant.dart';

import 'package:dio/dio.dart';
import 'package:instant_service/src/models/planModel.dart';
import 'package:instant_service/src/models/sessionModel.dart';

class ListarPlanService {
  ListarPlanService._internal();
  static ListarPlanService _instance = ListarPlanService._internal();
  static ListarPlanService get instance => _instance;
  Session session = new Session();
  final Dio _dio = Dio(
    BaseOptions(baseUrl: Utilities.urlApi),
  );
  /*
   This is an asynchronous type method that receives as a parameter the token, 
   and through a get method, it communicates with the API, and it returns a list of objects,
   these objects are plans list
    */
  Future<List<PlanModel>> getPlan(String token) async {
    var response = await this._dio.get(
          "/plan/getPlan",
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

    PlanModel x = new PlanModel();
    if (response.statusCode == 200) {
      List<PlanModel> aux = [];
      // List data = jsonDecode(response.data);

      for (var i = 0; i < response.data.length; i++) {
        PlanModel stData = new PlanModel();
        stData = x.fromJson(response.data[i]);
        aux.add(stData);
      }
      return aux;
    } else {
      throw Exception('Failed to load plan');
    }

    //if (response.statusCode == 200) {
    //var datos = jsonDecode( response.data);
    //var registros = <CategoriaServicioModel>[];
    //for (datos in datos) {
    //  registros.add(CategoriaServicioModel.fromJson(datos));
    // }
    //return registros;
    //} else {
    // print(
    //    "Request failed with status: NO SIRVE ESTA MONDA ${response.statusCode}.");
    //}
  }
}
