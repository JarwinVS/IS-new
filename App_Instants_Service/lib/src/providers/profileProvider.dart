import 'package:flutter/cupertino.dart';
import 'package:instant_service/src/models/profileUser.dart';
import 'package:instant_service/src/models/responseApi.dart';

import 'package:instant_service/src/models/sessionModel.dart';
import 'package:instant_service/src/models/usserModel.dart';

import 'package:instant_service/src/services/profileService.dart';

class ProfileProvider extends ChangeNotifier {
  Session _session = Session();
  List<ProfileModel>? personModel;
  ResponseApi? responseApi;
//function that brings the data of a specific user, receives as parameter the token
//and the id of the user that is in the session data, returns a list of object type "ProfileModel"
  Future getDataPerson() async {
    // ignore: await_only_futures
    await _session.getSession();
    personModel = await ProfileService.instance
        .getDataPerson(_session.tokens, _session.idUser!);
    notifyListeners();
  }

//function that modifies the data of a specific user, receives as a parameter the token and the user
//id that are in the session data, and an object with the user data to modify, returns true if they
//were modified and false if not

  setUserUpdate(UsuarioModel updateUser) async {
    // ignore: await_only_futures
    await _session.getSession();
    responseApi = await ProfileService.instance
        .setUserUpdate(updateUser, _session.tokens, _session.idUser!);
    notifyListeners();
  }
}
