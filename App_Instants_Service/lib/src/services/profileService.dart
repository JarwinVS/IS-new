import 'package:instant_service/src/models/profileUser.dart';
import 'package:instant_service/src/models/responseApi.dart';
import 'package:instant_service/src/models/usserModel.dart';
import 'package:instant_service/src/utilities/constant.dart';

import 'package:dio/dio.dart';

class ProfileService {
  /*
   * Crea una unica instancia de la clase ServiceLogin
   */
  ProfileService._internal();
  static ProfileService _instance = ProfileService._internal();
  static ProfileService get instance => _instance;
  final Dio _dio = Dio(
    BaseOptions(baseUrl: Utilities.urlApi),
  );
  /*
   This is an asynchronous type method that receives as a parameter the token and idUSer, 
   and through a get method, it communicates with the API, and it returns a list of objects,
   these objects are dates of usser 
    */

  // ignore: missing_return
  Future<List<ProfileModel>?> getDataPerson(String token, int idUser) async {
    final response = await this._dio.get(
          '/profile/getProfile/$idUser',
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
    try {
      ProfileModel x = new ProfileModel();
      if (response.statusCode == 200) {
        List<ProfileModel> aux = [];
        // List data = jsonDecode(response.data);

        for (var i = 0; i < response.data.length; i++) {
          ProfileModel stData = new ProfileModel();
          stData = x.fromJson(response.data[i]);
          aux.add(stData);
        }
        return aux;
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

  /*
   This is an asynchronous type method that receives as a parameter the token, idPerson and objet type usser
   and through a put method, it communicates with the API, and modifies date person it returns  status code 200 
   for transactions successful 
    */

  Future<ResponseApi> setUserUpdate(
      UsuarioModel updateUser, String token, int idPerson) async {
    ResponseApi responseApi = new ResponseApi();

    try {
      final response = await this._dio.put('/profile/updateProfile',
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
            "IdPerson": idPerson,
            "PersonName": updateUser.userName,
            "PersonAddress": updateUser.addres,
            "PersonPhoto": updateUser.photo,
            "PersonDateBirth": updateUser.birdthay,
            "country": updateUser.country,
            "Department": updateUser.state,
            "City": updateUser.city,
            "Gender_IdGender": updateUser.gender
          });
      print("provider");
      print(response.statusCode);
      print(updateUser.photo);
      print(updateUser.birdthay);
      print(updateUser.gender);
      print(updateUser.country);
      print(updateUser.state);
      if (response.statusCode == 200) {
        print(response);
        responseApi.state = true;
      } else {
        print(response);
        responseApi.state = false;
        // responseApi.message = ResponseApi.fromJson( response.data);
      }
    } catch (e) {
      print(
          "-------------5657-----------------------------------------------------");
      print(e);
    }
    return responseApi;
  }
}
