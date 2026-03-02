import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_countdown_timer/countdown_timer_controller.dart';
import 'package:flutter_countdown_timer/current_remaining_time.dart';
import 'package:flutter_countdown_timer/flutter_countdown_timer.dart';
import 'package:instant_service/presentacion/home/main_screen.dart';
import 'package:instant_service/presentacion/themes/theme.dart';
import 'package:instant_service/src/models/sessionModel.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';

class ValidacionScreen extends StatefulWidget {
  final String phone;
  ValidacionScreen(this.phone);

  @override
  _ValidacionScreenState createState() => _ValidacionScreenState();
}

class _ValidacionScreenState extends State<ValidacionScreen> {
  Duration _duration = Duration(seconds: 60);
  late CountdownTimerController controller;
  String? _verificationCode;
  bool? reenviarBoton;
  final TextEditingController _pinPutController = TextEditingController();
  final FocusNode _pinPutFocusNode = FocusNode();
  final BoxDecoration pinPutDecoration = BoxDecoration(
    color: reserveColors.darkTextBlue,
    borderRadius: BorderRadius.circular(0.0),
    border: Border.all(
      color: reserveColors.darkTextBlue,
    ),
  );

  _verifyPhone() async {
    await FirebaseAuth.instance.verifyPhoneNumber(
        phoneNumber: '+57${widget.phone}',
        verificationCompleted: (PhoneAuthCredential credential) async {
          await FirebaseAuth.instance
              .signInWithCredential(credential)
              .then((value) async {
            if (value.user != null) {
              Provider.of<Session>(context, listen: false)
                  .checkSession(widget.phone)
                  .then((response) {
                if (response != null) {
                  Provider.of<Session>(context, listen: false).setSession(
                    response.cell!,
                    response.tokens,
                    response.city!,
                    response.idUser!,
                    response.photo!,
                  );

                  Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => MainScreen()),
                      (route) => false);
                } else {
                  showToast2(context);
                }
              });
            }
          });
        },
        verificationFailed: (FirebaseAuthException e) {
          print(e.message);
        },
        codeSent: (String verficationID, int? resendToken) {
          setState(() {
            _verificationCode = verficationID;
          });
        },
        codeAutoRetrievalTimeout: (String verificationID) {
          setState(() {
            _verificationCode = verificationID;
          });
        },
        timeout: _duration);
  }

  void showToast(BuildContext context) {
    final scaffold = ScaffoldMessenger.of(context);
    scaffold.showSnackBar(
      SnackBar(
        content: const Text('Verificación incorrecta'),
        action: SnackBarAction(
            label: 'ok', onPressed: scaffold.hideCurrentSnackBar),
      ),
    );
  }

  void showToast3(BuildContext context, int segundosRestantes) {
    String msg = "Aún debe esperar" +
        segundosRestantes.toString() +
        " segundos para reenviar el codigo";
    final scaffold = ScaffoldMessenger.of(context);
    scaffold.showSnackBar(
      SnackBar(
        content: Text(msg),
        action: SnackBarAction(
            label: 'ok', onPressed: scaffold.hideCurrentSnackBar),
      ),
    );
  }

  void showToast2(BuildContext context) {
    final scaffold = ScaffoldMessenger.of(context);
    scaffold.showSnackBar(
      SnackBar(
        content: const Text('Error numero de celular, no esta registrado'),
        action: SnackBarAction(
            label: 'ok', onPressed: scaffold.hideCurrentSnackBar),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _verifyPhone();
    controller = CountdownTimerController(
        endTime:
            DateTime.now().millisecondsSinceEpoch + _duration.inMilliseconds);
    controller.start();
    reenviarBoton = false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: reserveColors.fontGray,
      appBar: AppBar(
        title: Text("Instant Services",
            style: TextStyle(fontSize: 25, color: reserveColors.darkTextBlue)),
        shadowColor: reserveColors.fontGray,
        backgroundColor: reserveColors.fontGray,
        leading: BackButton(color: reserveColors.darkTextBlue),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(left: 20, right: 20),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    alignment: Alignment.center,
                    padding: EdgeInsets.only(top: 20),
                    child: Text(
                      'Ingrese el codigo de verificación',
                      style: TextStyle(
                        color: reserveColors.darkTextBlue,
                        fontWeight: FontWeight.w300,
                        fontSize: 20,
                        fontFamily: 'Roboto',
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Pinput(
                      length: 6,
                      keyboardType: TextInputType.numberWithOptions(),
                      focusNode: _pinPutFocusNode,
                      controller: _pinPutController,
                      androidSmsAutofillMethod:
                          AndroidSmsAutofillMethod.smsRetrieverApi,
                      onCompleted: (pin) async {
                        try {
                          await FirebaseAuth.instance
                              .signInWithCredential(
                            PhoneAuthProvider.credential(
                                verificationId: _verificationCode!,
                                smsCode: pin),
                          )
                              .then((value) async {
                            if (value.user != null) {
                              Provider.of<Session>(context, listen: false)
                                  .checkSession(widget.phone)
                                  .then((response) {
                                if (response != null) {
                                  Provider.of<Session>(context, listen: false)
                                      .setSession(
                                    response.cell!,
                                    response.tokens,
                                    response.city!,
                                    response.idUser!,
                                    response.photo!,
                                  );

                                  Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => MainScreen(),
                                      ),
                                      (route) => false);
                                } else {
                                  showToast2(context);
                                }
                              });
                            }
                          });
                        } catch (e) {
                          FocusScope.of(context).unfocus();
                          showToast(context);
                        }
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: 40, bottom: 10),
                    child: Center(
                      child: CountdownTimer(
                        controller: controller,
                        textStyle: TextStyle(
                          fontSize: 30,
                          color: Colors.red,
                        ),
                        widgetBuilder:
                            (BuildContext context, CurrentRemainingTime? time) {
                          if (time == null) {
                            return Padding(
                              padding: EdgeInsets.only(
                                  top: 10, left: 34, right: 36, bottom: 10),
                              child: InkWell(
                                onTap: () {
                                  setState(() {
                                    _verifyPhone();
                                    controller = CountdownTimerController(
                                        endTime: DateTime.now()
                                                .millisecondsSinceEpoch +
                                            _duration.inMilliseconds);
                                    controller.start();
                                    // reenviarBoton = false;
                                  });
                                },
                                child: Text(
                                  'Reenviar código',
                                  style: TextStyle(
                                    color: reserveColors.darkTextBlue,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                    fontFamily: 'Roboto',
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            );
                          } else {
                            return Text(
                              time.sec.toString() + " segundos restantes",
                              style: TextStyle(
                                  fontFamily: 'Roboto',
                                  fontWeight: FontWeight.w500,
                                  color: reserveColors.darkTextBlue,
                                  fontSize: 16),
                            );
                          }
                        },
                        /* onEnd: () {
                        print("activa reenviar codigo");
                        setState(() {
                          controller.start();
                          reenviarBoton = true;
                        });
                      }*/
                      ), /*SlideCountdownClock(
                    duration: _duration,
                    slideDirection: SlideDirection.Up,
                    separator: ":",
                    textStyle: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    onDone: () {
                      print("activa reenviar codigo");
                      setState(() {
                        reenviarBoton=true;
                      });
                    },
                  ),*/
                    ),
                  ),
                  reenviarBoton == true
                      ? Padding(
                          padding: EdgeInsets.only(
                              top: 10, left: 34, right: 36, bottom: 10),
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                _verifyPhone();
                                reenviarBoton = false;
                              });
                            },
                            child: Text(
                              'Reenviar código',
                              style: TextStyle(
                                color: reserveColors.darkTextBlue,
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                                fontFamily: 'Roboto',
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        )
                      : Container(),
                  Padding(
                    padding: EdgeInsets.only(
                        top: 90, left: 34, right: 36, bottom: 50),
                    child: Container(
                      alignment: Alignment.center,
                      child: SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: reserveColors.blackSlidebar,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Validar',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 18,
                              fontFamily: 'Roboto',
                            ),
                          ),
                          onPressed: () {},
                        ),
                      ),
                    ),
                  )
                ]),
          ),
        ),
      ),
    );
  }
}
