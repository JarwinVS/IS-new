import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/themes/theme.dart';

class Utilities {
  static String urlApi = "https://api.instantservices.com.co";

  static String getErrorMessage(int errorCode) {
    String msj = "";
    switch (errorCode) {
      case 1:
        msj = "Error, datos incorrectos";
        break;
      case 2:
        msj = "Error, Datos no Registrados";
        break;
      case 3:
        msj =
            "Registro Exitoso, Revisa tu correo electronico y sigue las instrucciones.";
        break;

      default:
    }

    return msj;
  }

  static void showAlertToast(
      BuildContext context, Color backgroundColor, int errorCode) {
    final scaffold = ScaffoldMessenger.of(context);

    scaffold.showSnackBar(
      SnackBar(
        backgroundColor: backgroundColor,
        content: Text(
          Utilities.getErrorMessage(errorCode),
          style:
              Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 16.0),
        ),
        action: SnackBarAction(
            textColor: reserveColors.withe,
            label: 'ok',
            onPressed: scaffold.hideCurrentSnackBar),
      ),
    );
  }

  static void showAlertToastMsj(
      BuildContext context, Color backgroundColor, String errorCode) {
    final scaffold = ScaffoldMessenger.of(context);

    scaffold.showSnackBar(
      SnackBar(
        backgroundColor: backgroundColor,
        content: Text(
          '$errorCode',
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                fontSize: 16.0,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
        ),
        action: SnackBarAction(
            textColor: reserveColors.withe,
            label: 'ok',
            onPressed: scaffold.hideCurrentSnackBar),
      ),
    );
  }
}
