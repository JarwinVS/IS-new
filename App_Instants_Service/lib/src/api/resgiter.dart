import 'package:flutter/material.dart';
import 'package:instant_service/src/models/usserModel.dart';
import 'package:instant_service/src/services/regisPhoneUser.dart';

class User extends ChangeNotifier {
  Future<bool> register(
      String userName,
      String identifcation,
      String cell,
      String addres,
      String photo,
      String birdthay,
      int gender,
      int document,
      String country,
      String city,
      String state,
      int idEmployed) async {
    final user = new PhoneUserRegis();
    final modelUser = new UsuarioModel(
      userName: userName,
      cell: cell,
      identifcation: identifcation,
      addres: addres,
      photo: photo,
      birdthay: birdthay,
      gender: gender,
      document: document,
      country: country,
      city: city,
      state: state,
      idUser: null,
      idEmployed: idEmployed,
    );

    int? response = await user.registerUser(modelUser);
    if (response == 1) {
      return true;
    } else {
      return false;
    }
  }
}
