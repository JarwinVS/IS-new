import 'dart:io';

import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/register/register.dart';
import 'package:instant_service/presentacion/register/validation.dart';
import 'package:instant_service/presentacion/themes/theme.dart';
import 'package:instant_service/presentacion/widgets/large_buttom.dart';
import 'package:instant_service/presentacion/widgets/rounded_btn.dart';
import 'package:instant_service/presentacion/widgets/spaces.dart';
import 'package:instant_service/src/models/sessionModel.dart';
import 'package:instant_service/src/services/login.dart';
import 'package:instant_service/src/utilities/constant.dart';
import 'package:provider/provider.dart';

class Login extends StatefulWidget {
  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool showSpinner = false;
  TextEditingController _controllerUser = TextEditingController();
  String textError = "";
  late Logeo loginProvider;
  final _formKey = GlobalKey<FormState>();
  bool load = false;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (_) async {
        exit(0);
      },
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: DefaultTabController(
          length: 2,
          child: (Scaffold(
            resizeToAvoidBottomInset: true,
            backgroundColor: reserveColors.fontGray,
            body: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SpaceH48(),
                    SpaceH48(),
                    SpaceH48(),
                    Center(
                      //padding: const EdgeInsets.fromLTRB(20, 15, 20, 8),
                      child: Text(
                        'Bienvenido a ',
                        style: TextStyle(
                            color: reserveColors.darkTextBlue,
                            fontWeight: FontWeight.bold,
                            fontSize: 15),
                      ),
                    ),
                    Center(
                      //padding: const EdgeInsets.fromLTRB(20, 15, 20, 8),
                      child: Text(
                        'Instant Services',
                        style: TextStyle(
                            color: reserveColors.darkTextBlue,
                            fontWeight: FontWeight.bold,
                            fontSize: 30),
                      ),
                    ),
                    SpaceH48(),
                    SpaceH24(),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 28.0),
                      child: Container(
                        margin: EdgeInsets.symmetric(vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            SizedBox(
                              height: 10,
                            ),
                            TextFormField(
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Por favor ingrese un número de celular';
                                }
                                if (value.length != 10) {
                                  return 'Debe de ingresar 10 caracteres númericos';
                                }
                                return null;
                              },
                              style: (TextStyle(
                                color: reserveColors.grayleter,
                                fontWeight: FontWeight.w400,
                              )),
                              controller: _controllerUser,
                              keyboardType: TextInputType.number,
                              maxLength: 10,
                              cursorColor: reserveColors.grayleter,
                              decoration: InputDecoration(
                                hintText: 'Número de teléfono',
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: reserveColors.withe, width: 1.0),
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(20.0),
                                  ),
                                ),
                                fillColor: reserveColors.withe,
                                filled: true,
                                //   prefixIcon: Image.asset('images/icon_email.png'),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Color(0xff114B5F), width: 1.0),
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(20.0),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(100, 40, 100, 0),
                      child: Center(
                        child: load
                            ? CircularProgressIndicator(
                                color: reserveColors.darkTextBlue,
                              )
                            : RoundedButton(
                                width: 200.0,
                                height: 20.0,
                                texColor: reserveColors.grayleter,
                                btnText: 'Iniciar sesión',
                                color: reserveColors.buttonBlueClare,
                                onPressed: () async {
                                  if (_formKey.currentState!.validate()) {
                                    setState(() {
                                      load = true;
                                    });
                                    Provider.of<Session>(context, listen: false)
                                        .checkSession(_controllerUser.text)
                                        .then((response) {
                                      print("entroaqui");

                                      if (response == null) {
                                        print("vuelve a entrar quie");
                                        textError =
                                            "Numero de telefono incorrecto";
                                        Utilities.showAlertToast(
                                            context, reserveColors.red, 1);
                                        setState(() {
                                          load = false;
                                        });
                                      } else {
                                        setState(() {
                                          load = false;
                                        });

                                        Navigator.of(context).push(
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                ValidacionScreen(
                                                    _controllerUser.text),
                                          ),
                                        );
                                      }
                                    });
                                  }
                                },
                              ),
                      ),
                    ),
                    SizedBox(
                      height: 25,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(0.5),
                      child: Center(
                        child: LargeButton(
                          btnText: 'Registrarse con el telefono',
                          textColor: reserveColors.withe,
                          color: Color(0xff212121),
                          onPressed: () async {
                            // Add login code
                            setState(() {
                              showSpinner = true;
                            });
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Register(),
                              ),
                            );

                            setState(() {
                              showSpinner = false;
                            });
                          },
                        ),
                      ),
                    ),
                    Center(
                      child: Text(
                        '$textError',
                        style: TextStyle(
                            color: reserveColors.red,
                            fontSize: 18,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )),
        ),
      ),
    );
  }
}
