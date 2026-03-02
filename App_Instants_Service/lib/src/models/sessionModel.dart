import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:instant_service/src/services/login.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Session extends ChangeNotifier {
  String? cell;
  int? idUser = 0;
  String? city;
  String? photo;

  String tokens = '';
  var lat;
  var long;
  int notifications = 0;

  void getNotificacion() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    notifications = (prefs.getInt('contNotifications') ?? 0);
    notifyListeners();
  }

  void setNotificacion() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    notifications = notifications + 1;
    await prefs.setInt('contNotifications', notifications);
    notifyListeners();
  }

  void clearContNotifications() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    notifications = 0;
    await prefs.setInt('contNotifications', notifications);
    notifyListeners();
  }

/*
  Este es un metodo asincrono que que guarda los datos del usuario
  en el sharedPreferences.
 */
  void setSession(
    String cell,
    String tokens,
    String city,
    int idUser,
    String photo,
  ) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setString('Phone', cell);
    await prefs.setString('tokenUser', tokens);
    await prefs.setString('City', city);
    await prefs.setInt('IdPerson', idUser);
    await prefs.setString('PersonPhoto', photo);
  }

  /*
  Este es un metodo asincrono para obtener los datos del usuario
  que estan en el sharedPreferences.
 */

  Future<void> getSession() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    cell = (prefs.getString('Phone') ?? null);
    tokens = (prefs.getString('tokenUser') ?? '');
    city = (prefs.getString('City') ?? '');
    photo = (prefs.getString('PersonPhoto') ?? '');
    idUser = (prefs.getInt('IdPerson') ?? 0);
    notifyListeners();
  }

  Future<bool> checkDataSession() async {
    // ignore: await_only_futures
    await getSession();
    // ignore: unrelated_type_equality_checks
    if (cell != 0 && idUser != 0 && tokens.isNotEmpty) {
      return true;
    }
    return false;
  }

  /*
  Este es el metodo que trae los datos del usuario, que se guardan en el
  sharedPreferences
   */
  Future<Session?> checkSession(String phone) async {
    String? token = await FirebaseMessaging.instance.getToken();

    Session? data = await Logeo().fecthCellUser(phone, token!);

    if (data != null) {
      cell = data.cell;
      tokens = data.tokens;
      city = data.city;
      photo = data.photo;
      idUser = data.idUser;
    }
    return data;
  }

  Future<bool> updateDataProfile(int idUser, String nameUser,
      String identificacion, String email, String city) async {
    bool response = await Logeo()
        .updateDataProfile(idUser, nameUser, identificacion, email, city);
    return response;
  }

  /*
  Este es el metodo para borrar los datos guardados en el sharedPreferences,
  y se cierre la session guardad en el telefono celular
   */
  Future<void> logoutSession() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.clear();
  }

  void showToastError(BuildContext context) {
    final scaffold = ScaffoldMessenger.of(context);
    scaffold.showSnackBar(
      SnackBar(
        content: const Text('Por favor llenar todos los campos'),
        action: SnackBarAction(
            label: 'ok', onPressed: scaffold.hideCurrentSnackBar),
      ),
    );
  }

  void showToastFull(BuildContext context) {
    final scaffold = ScaffoldMessenger.of(context);
    scaffold.showSnackBar(
      SnackBar(
        content: const Text('Transacción exitosa '),
        action: SnackBarAction(
            label: 'ok', onPressed: scaffold.hideCurrentSnackBar),
      ),
    );
  }
}
