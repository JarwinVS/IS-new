import 'dart:convert';
import 'package:instant_service/src/models/serviceUserModel.dart';
import 'package:instant_service/src/utilities/constant.dart';

import 'package:dio/dio.dart';
import 'package:instant_service/src/models/serviceModel.dart';

class ServicesService {
  ServicesService._internal();
  static ServicesService _instance = ServicesService._internal();
  static ServicesService get instance => _instance;
  final Dio _dio = Dio(
    BaseOptions(baseUrl: Utilities.urlApi),
  );
  /*
   This is an asynchronous type method that receives as a parameter the token, 
   and through a get method, it communicates with the API, and it returns a list of objects,
   these objects are categories list of services
    */

  Future<List<ServiceModel>> getService(String token, int idUser) async {
    final response = await this._dio.get(
          "/service/getServices/$idUser",
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
          ),
        );

    // ServiceModel x = new ServiceModel();

    ServiceModel x = new ServiceModel();
    if (response.statusCode == 200) {
      List<ServiceModel> aux = [];
      // List data = jsonDecode(response.data);

      for (var i = 0; i < response.data.length; i++) {
        ServiceModel stData = new ServiceModel();
        stData = x.fromJson(response.data[i]);
        aux.add(stData);
      }
      return aux;
    } else {
      throw Exception('Failed to load service');
    }
  }

  /*
   This is an asynchronous type method that receives as a parameter the token, id of category service and id user
   and through a get method, it communicates with the API, and it returns a list of objects,
   these objects are services list filtred for category, and no show services with id usser
    */
  Future<List<ServiceUserModel>?> getServiceCategory(
      String token, int idCategory, int idUser) async {
    final response = await this._dio.get(
          "/service/getServiceForCategory/$idCategory/$idUser",
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
          ),
        );

    ServiceUserModel x = new ServiceUserModel();

    if (response.data == "no hay datos para mostrar") {
      return null;
    } else if (response.data == null) {
      return null;
    } else {
      List<ServiceUserModel> aux = [];

      // List data = jsonDecode(response.data);

      for (var i = 0; i < response.data.length; i++) {
        ServiceUserModel stData = new ServiceUserModel();
        stData = x.fromJson(response.data[i]);
        aux.add(stData);
      }

      return aux;
    }
  }

/*
   This is an asynchronous type method that receives as a parameter the token,  and id user
   and through a get method, it communicates with the API, and it returns a list of objects,
   these objects are services list of usser with equals id User paramater
    */
  Future<List<ServiceUserModel>> getInfoService(
      String token, int idService) async {
    print(idService);
    final response = await this._dio.get(
          "/service/getServiceIdService/$idService",
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
          ),
        );

    // ServiceModel x = new ServiceModel();
    print(response.data);
    print(response.statusCode);

    ServiceUserModel x = new ServiceUserModel();
    if (response.statusCode == 200) {
      List<ServiceUserModel> aux = [];
      List data = jsonDecode(response.data);

      for (var i = 0; i < data.length; i++) {
        ServiceUserModel stData = new ServiceUserModel();
        stData = x.fromJson(data[i]);
        aux.add(stData);
      }
      return aux;
    } else {
      throw Exception('Failed to load service');
    }
  }

/*
   This is an asynchronous type method that receives as a parameter the token,  and id service
   and through a get method, it communicates with the API, and it returns a list of objects,
   these objects are services dispose
    
    */

  Future<List<ServiceUserModel>> getHoursDisposeService(
      String token, int idService) async {
    final response = await this._dio.get(
          "/service/getServiceIdService/$idService",
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
          ),
        );

    // ServiceModel x = new ServiceModel();

    ServiceUserModel x = new ServiceUserModel();
    if (response.statusCode == 200) {
      List<ServiceUserModel> aux = [];
      List data = jsonDecode(response.data);

      for (var i = 0; i < data.length; i++) {
        ServiceUserModel stData = new ServiceUserModel();
        stData = x.fromJson(data[i]);
        aux.add(stData);
      }
      return aux;
    } else {
      throw Exception('Failed to load service');
    }
  }
}
