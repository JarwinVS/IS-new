import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:instant_service/src/models/rolSesionModel.dart';
import 'package:instant_service/src/models/sessionModel.dart';

class Logeo {
  /*
  This is an asynchronous logging method that receives a number as a parameter.
   of cell phone, which through a POST method, communicates with the API,
   and this answers us if that user exists, if it exists, it returns a list with the information
   of said user, otherwise it returns a NULL
   */
  int obj = 0;
  Future<Session?> fecthCellUser(String phone, String tokens) async {
    final response = await http.post(
      Uri.parse('https://api.instantservices.com.co/login'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, String>{'Phone': phone, "tokenUser": tokens}),
    );

    Map<String, dynamic> aux = jsonDecode(response.body.toString());

    if (response.statusCode == 500) {
      return null;
    } else if (response.statusCode != 200) {
      return null;
    }

    if (aux.length > 0) {
      return decode(
        RolSesion.fromJson(aux).token,
        RolSesion.fromJson(aux),
      );
    } else {
      return null;
    }
  }

//function to capture session data
  Session decode(String token, RolSesion obj) {
    Session session = new Session();
    session.cell = obj.dates.personPhone1;
    session.tokens = token;
    session.idUser = obj.dates.idPerson;
    session.photo = obj.dates.personPhoto;
    session.city = obj.dates.city;

    return session;
  }

/*
  This is an asynchronous logging method that receives parameters of usser, which through a PUT method,
   communicates with the API,
   and this answers us if that user exists, if it exists, return 200 and usser date uptdate, otherwise it returns a false
   */
  Future<bool> updateDataProfile(int idUser, String nameUser,
      String identificacion, String email, String city) async {
    final response = await http.post(
      Uri.parse('https://api.instantservices.com.co/login'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, dynamic>{
        "idUser": idUser,
        "nameUser": nameUser,
        "identification": identificacion,
        "email": email,
        "city": city
      }),
    );

    // Map<String, dynamic> aux = jsonDecode(response.body.toString());

    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }
}
