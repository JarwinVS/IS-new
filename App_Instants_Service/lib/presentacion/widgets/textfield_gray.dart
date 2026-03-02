import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/themes/theme.dart';

// ignore: must_be_immutable
class TextfieldGray extends StatelessWidget {
  TextfieldGray({this.controler, this.tipo, this.initial, this.maxLine});

  final TextEditingController? controler;
  final TextInputType? tipo;
  String? initial;
  int? maxLine;

  @override
  Widget build(BuildContext context) {
    // controler.text = initial;

    return Container(
        margin: EdgeInsets.symmetric(vertical: 3, horizontal: 25),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              TextFormField(
                style: (TextStyle(
                    color: reserveColors.grayleter,
                    fontWeight: FontWeight.w400)),
                textAlign: TextAlign.start,
                textDirection: TextDirection.ltr,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Campo requerido';
                  }

                  return null;
                },
                keyboardType: tipo,
                cursorColor: reserveColors.grayleter,
                controller: controler,
                maxLines: maxLine,
                decoration: InputDecoration(
                  filled: true,
                  contentPadding: EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 10.0),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: BorderSide(
                          color: reserveColors.grayborder, width: 1.0)),

                  fillColor: reserveColors.fontGray,
                  //   prefixIcon: Image.asset('images/icon_email.png'),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: BorderSide(
                          color: reserveColors.grayborder, width: 3.0)),
                ),
              ),
            ]));
  }
}
