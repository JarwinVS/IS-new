import 'package:instant_service/src/models/usserModel.dart';
import 'package:instant_service/src/utilities/constant.dart';

import 'package:dio/dio.dart';

class PhoneUserRegis {
  final Dio _dio = Dio(
    BaseOptions(baseUrl: Utilities.urlApi),
  );
  /*
This is an asynchronous type method that receives one objet tupe usuario as parameters, 
which through a POST method communicates with the API, and registers the user,
and returns a 1 if  response is 200, 2 if the user already exists, 3 if there is an error in the data
   */

  // ignore: missing_return
  Future<int?> registerUser(UsuarioModel user) async {
    try {
      final response = await this._dio.post('/user/postRegisterUser',
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Content-Type': 'application/json; charset=UTF-8',
            },
          ),
          data: {
            'PersonName': user.userName,
            'PersonIdentification': user.identifcation,
            'PersonPhone1': user.cell,
            'PersonAddress': user.addres,
            'PersonPhoto': user.photo,
            'PersonDateBirth': user.birdthay,
            'Gender': user.gender,
            'DocumentType_IdDocumentType': user.document,
            "City": user.city,
            "Department": user.state,
            "country": user.country,
            "employed": user.idEmployed
          });
      print(".........................");
      print(user.gender);
      print(user.idEmployed);
      print(response.statusCode);
      print(response.data);
      if (response.statusCode == 200) {
        // Si el servidor devuelve una repuesta OK, parseamos el JSON
        return 1;
      } else if (response.statusCode == 500) {
        // Numero de celular repetir
        return 2;
      } else if (response.statusCode == 401) {
        // no found
        return 3;
      }
      return null;
    } catch (e) {
      print(e);
      return null;
    }
  }
}
