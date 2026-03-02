import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:instant_service/presentacion/themes/theme.dart';

Widget verifyConnection(BuildContext context) {
  final double screenHeight = MediaQuery.of(context).size.height;
  return Scaffold(
    backgroundColor: reserveColors.fontGray,
    body: SingleChildScrollView(
      child: Center(
        child: Container(
          height: screenHeight,
          padding: EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(
                Icons.sentiment_dissatisfied,
                size: 160,
                color: reserveColors.darkTextBlue,
              ),
              Text(
                "Oops!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: reserveColors.darkTextBlue,
                  fontSize: 80,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                "Sin Conexión a Internet...",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: reserveColors.darkTextBlue,
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                child: SpinKitPulse(
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
