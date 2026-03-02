import 'dart:convert';
import 'package:instant_service/src/models/calificationModel.dart';
import 'package:instant_service/src/models/informatioRerveDaysModel.dart';
import 'package:instant_service/src/models/responseApi.dart';
import 'package:instant_service/src/models/serviceUserModel.dart';
import 'package:instant_service/src/utilities/constant.dart';

import 'package:dio/dio.dart';
import 'package:instant_service/src/models/serviceModel.dart';
import 'package:instant_service/src/models/sessionModel.dart';

class ServicesUserService {
  /*
  Este es un metodo de tipo asincrono que recibe como parametros la longuitud y la
  latitud del telefono celular, en pocas palabras las coordenadas donde se encuentra
  el usuario, se envian esto parametros por medio de un metodo POST a la ruta que nos
  proporciona la API, y esta nos retorna un listado de objetos.
   */

  ServicesUserService._internal();
  static ServicesUserService _instance = ServicesUserService._internal();
  static ServicesUserService get instance => _instance;
  Session session = new Session();
  final Dio _dio = Dio(
    BaseOptions(baseUrl: Utilities.urlApi),
  );
  Future<List<ServiceUserModel>?> getService() async {
    // ignore: await_only_futures
    await session.getSession();

    final response = await this._dio.get(
          "/service/getServices/${session.idUser}",
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${session.tokens}',
            },
          ),
        );

    ServiceUserModel x = new ServiceUserModel();
    if (response.statusCode == 200) {
      List<ServiceUserModel> aux = [];

      if (response.data == "no hay datos para mostrar") {
        return null;
      } else {
        // List data = jsonDecode(response.data);

        for (var i = 0; i < response.data.length; i++) {
          ServiceUserModel stData = new ServiceUserModel();
          stData = x.fromJson(response.data[i]);
          aux.add(stData);
        }
        return aux;
      }
    } else {
      throw Exception('Failed to load service');
    }
  }

  Future<List<ServiceUserModel>?> getServiceDispose() async {
    // ignore: await_only_futures
    await session.getSession();

    final response = await this._dio.get(
          "/service/getServiceActivo/${session.idUser}",
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${session.tokens}',
            },
          ),
        );
    // print(session.idUser);
    // print( response.data);
    // print(response.statusCode);
    ServiceUserModel x = new ServiceUserModel();
    if (response.statusCode == 200) {
      List<ServiceUserModel> aux = [];

      if (response.data == "no hay datos para mostrar") {
        return null;
      } else {
        // List data = jsonDecode(response.data);

        for (var i = 0; i < response.data.length; i++) {
          ServiceUserModel stData = new ServiceUserModel();
          stData = x.fromJson(response.data[i]);
          aux.add(stData);
        }
        return aux;
      }
    } else {
      throw Exception('Failed to load service activo');
    }
  }

  Future<ResponseApi> postService(
      ServiceModel service, String token, int idPerson) async {
    ResponseApi responseApi = new ResponseApi();

    try {
      final response = await this._dio.post("/service/postService",
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json; charset=UTF-8',
            },
          ),
          data: {
            'IdPerson': idPerson,
            'ServiceName': service.serviceName,
            'ServiceDescription': service.serviceDescription,
            'ServicePrice': service.servicePrice,
            'ServiceStartHour': service.starhour,
            'ServiceEndHour': service.finhour,
            'ServiceOptionalLocal': service.local,
            "ServiceOptionalLatitude": "no",
            "ServiceOptionalLongitude": "no",
            "ServiceType_IdServiceType": service.typeService,
            "ServiceTime": service.timeService,
            "ServiceDomicilio": service.domicilio,
            "ServiceCalification": service.calification,
            "SPState": service.stateService
          });
      print("-------------------------------");

      print(response.statusCode);
      if (response.statusCode == 200) {
        responseApi.state = true;
      } else {
        responseApi.state = false;
        // responseApi.message = ResponseApi.fromJson( response.data.data);
      }
    } catch (e) {
      print("--------------");
      print(e);
    }
    return responseApi;
  }

  Future<bool> deleteService(int idService) async {
    // ignore: await_only_futures
    await session.getSession();

    final response = await this._dio.delete("/service/DleteService/$idService",
        options: Options(
          followRedirects: false,
          // will not throw errors
          validateStatus: (status) => true,
          headers: <String, String>{
            'Content-Type': 'application/json; charset=UTF-8',
          },
        ));
    print("Se borro");
    print(response.statusCode);
    if (response.statusCode == 200) {
      return true;
    } else
      return false;
  }

  Future<ResponseApi> putService(
      ServiceModel service, int idService, String token) async {
    ResponseApi responseApi = new ResponseApi();

    try {
      final response = await this._dio.put("/service/updateService",
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json; charset=UTF-8',
            },
          ),
          data: {
            'IdService': idService,
            'ServiceName': service.serviceName,
            'ServiceDescription': service.serviceDescription,
            'ServicePrice': service.servicePrice,
            'ServiceOptionalLocal': service.local,
            "ServiceType_IdServiceType": service.typeService,
            "ServiceTime": service.timeService,
            "ServiceDomicilio": service.domicilio,
          });

      print("------------");
      print(idService);
      print(service.serviceName);
      print(service.serviceDescription);
      print(service.servicePrice);
      print(service.local);
      print(service.typeService);
      print(service.timeService);
      print(service.domicilio);
      print(response.data);
      print(response.statusCode);

      if (response.statusCode == 200) {
        responseApi.state = true;
      } else {
        responseApi.state = false;
        // responseApi.message = ResponseApi.fromJson( response.data.data);
      }
    } catch (e) {
      print("--------------");
      print(e);
    }
    return responseApi;
  }

  Future<ResponseApi> postCalificationService(
      CalificationServiceModel calification, String token, int idPerson) async {
    ResponseApi responseApi = new ResponseApi();

    try {
      final response = await this._dio.post("/service/postCommentCalifation",
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json; charset=UTF-8',
            },
          ),
          data: {
            "fkService": calification.fkService,
            "fkPerson": idPerson,
            "califation": calification.calification,
            "comment": calification.comment
          });

      print(response.statusCode);

      if (response.statusCode == 200) {
        responseApi.state = true;
      } else {
        responseApi.state = false;
        // responseApi.message = ResponseApi.fromJson( response.data.data);
      }
    } catch (e) {
      print("--------------");
      print(e);
    }
    return responseApi;
  }

  Future<List<CalificationServiceModel>?> getCaification(int idServicio) async {
    // ignore: await_only_futures

    final response = await this._dio.get(
          "/service/getCommentCalifation/$idServicio",
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${session.tokens}',
            },
          ),
        );
    print(response.data);
    print(response.statusCode);
    CalificationServiceModel x = new CalificationServiceModel();
    if (response.statusCode == 200) {
      List<CalificationServiceModel> aux = [];
      if (response.data == "no hay datos para mostrar") {
        return null;
      } else {
        List data = jsonDecode(response.data);

        for (var i = 0; i < data.length; i++) {
          CalificationServiceModel stData = new CalificationServiceModel();
          stData = x.fromJson(data[i]);
          aux.add(stData);
        }
        return aux;
      }
    } else {
      throw Exception('Failed to load service');
    }
  }

  // ignore: missing_return
  Future<InfoReservedaysModel?> getInforReserve(
      String token, int idService) async {
    final response = await this._dio.get(
          "/profile/getProfile/$idService",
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

    print(response.data);
    print(response.statusCode);
    try {
      InfoReservedaysModel x = new InfoReservedaysModel();
      if (response.statusCode == 200) {
        if (response.data == "no hay datos para mostrar") {
          return null;
        } else {
          InfoReservedaysModel? aux;
          List data = jsonDecode(response.data);

          for (var i = 0; i < data.length; i++) {
            aux = x.fromJson(data[i]);
          }
          return aux;
        }
      } else {
        print(response);
        return null;
      }
    } catch (e) {
      print(
          "-------------5657-----------------------------------------------------");
      print(e);
      return null;
    }
  }
}
