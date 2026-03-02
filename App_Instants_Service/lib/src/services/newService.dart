import 'dart:convert';

import 'package:instant_service/src/models/newModel.dart';
import 'package:instant_service/src/models/responseApi.dart';
import 'package:instant_service/src/models/sessionModel.dart';
import 'package:instant_service/src/models/typeNewModel.dart';
import 'package:instant_service/src/utilities/constant.dart';

import 'package:dio/dio.dart';

class NewService {
  NewService._internal();
  static NewService _instance = NewService._internal();
  static NewService get instance => _instance;
  final Dio _dio = Dio(
    BaseOptions(baseUrl: Utilities.urlApi),
  );
  /*
   This is an asynchronous type method that receives as a parameter the token, and cities
   and through a get method, it communicates with the API, and it returns a list of objects,
   these objects are news filters for cities 
    */

  Future<List<NewModel>?> getNewsCities(String token, String ciudad) async {
    var response = await this._dio.get(
          "/news/getNews/$ciudad",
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

    print(response.data);
    print(response.statusCode);

    NewModel x = new NewModel();
    if (response.statusCode == 200) {
      if (response.data == "no hay datos para mostrar") {
        return null;
      } else {
        List<NewModel> aux = [];
        List data = response.data;

        for (var i = 0; i < data.length; i++) {
          NewModel stData = new NewModel();
          stData = x.fromJson(data[i]);
          aux.add(stData);
        }
        return aux;
      }
    } else {
      throw Exception('Failed to load new');
    }
  }

  /*
   This is an asynchronous type method that receives as a parameter the token, and objet type new
   and through a post method, it communicates with the API, and send notice and returns status code 200 for transactions successful 
    */
  Future<ResponseApi> postNew(NewModel news, String token) async {
    ResponseApi responseApi = new ResponseApi();

    try {
      final response = await this._dio.post('/news/postNews',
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
            'NewsName': news.nameNew,
            'NewsDescriptions': news.description,
            'Service_IdService': news.idService,
            'NewsDateHour': news.fechaNews,
            'FkTypeNews': news.fktypeNews,
          });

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

  /*
   This is an asynchronous type method that receives as a parameter the token, and idUSer
   and through a get method, it communicates with the API, and it returns a list of objects,
   these objects are news filters for usser in specific 
    */
  Future<List<NewModel>?> getNewUser(String token, int idUser) async {
    var response = await this._dio.get(
          "/news/getNewsUser/$idUser",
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

    NewModel x = new NewModel();
    if (response.statusCode == 200) {
      if (response.data == "no hay datos para mostrar") {
        return null;
      } else if (response.data == "no hay noticias para mostrar") {
        return null;
      } else {
        List<NewModel> aux = [];

        // List data = jsonDecode(response.data);

        for (var i = 0; i < response.data.length; i++) {
          NewModel stData = new NewModel();
          stData = x.fromJson(response.data[i]);
          aux.add(stData);
        }

        print(aux);
        return aux;
      }
    } else {
      throw Exception('Failed to load new');
    }
  }

  /*
   This is an asynchronous type method that receives as a parameter the token, and objet type new
   and through a put method, it communicates with the API, and modifies notice it returns  status code 200 
   for transactions successful 
    */
  Future<ResponseApi> putNew(NewModel news, String token, int idNew) async {
    ResponseApi responseApi = new ResponseApi();

    try {
      final response = await this._dio.put('/news/updateNews',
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
            'NewsName': news.nameNew,
            'NewsDescriptions': news.description,
            "NewsDateHour": news.fechaNews,
            "IdNews": idNew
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

  Session session = new Session();

  Future<List<TypeNewModel>> getTypeNews() async {
    // ignore: await_only_futures
    await session.getSession();
    var response = await this._dio.get(
          "/news/getTypeNews",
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
    TypeNewModel x = new TypeNewModel();
    if (response.statusCode == 200) {
      List<TypeNewModel> aux = [];
      // List data = jsonDecode(response.data);

      for (var i = 0; i < response.data.length; i++) {
        TypeNewModel stData = new TypeNewModel();
        stData = x.fromJson(response.data[i]);
        aux.add(stData);
      }
      return aux;
    } else {
      throw Exception('Failed to load type new');
    }
  }

  Future<bool> deleteNew(int idNew, String token) async {
    // ignore: await_only_futures

    final response = await this._dio.delete(
          '/news/deleteNews/$idNew',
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
    print("Se borro");
    print(response.statusCode);
    if (response.statusCode == 200) {
      return true;
    } else
      return false;
  }
}
