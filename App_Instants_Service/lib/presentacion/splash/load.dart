import 'dart:async';
import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/home/main_screen.dart';
import 'package:instant_service/presentacion/splash/onboarding.dart';
import 'package:instant_service/presentacion/themes/theme.dart';

import 'package:instant_service/src/models/sessionModel.dart';
import 'package:instant_service/util/values.dart';

class Splash extends StatefulWidget {
  @override
  _SplashState createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  int currentPage = 0;
  final _timeout = const Duration(seconds: 1);
  final _stopWatch = new Stopwatch();
  Session session = Session();
  int? seg;

  @override
  void initState() {
    session.getSession();
    _stopWatch.start();
    _startTimeout();

    super.initState();
  }

  void _startTimeout() {
    new Timer(_timeout, _handleTimeout);
  }

  void _handleTimeout() {
    if (_stopWatch.isRunning) {
      _startTimeout();
    }
    setState(() {
      _setStopwatchText();
    });
  }

  void _setStopwatchText() async {
    seg = (_stopWatch.elapsed.inSeconds % 60);

    if (seg! >= 3) {
      _stopWatch.stop();
      if (await session.checkDataSession()) {
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => MainScreen()));
      } else {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => OnBoardingScreen()));
      }
      // Navigator.of(context).pushNamed('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
        type: MaterialType.transparency,
        child: Container(
          color: reserveColors.fontGray,
          // backgroundColor: reserveColors.fontGray,
          child: SizedBox(
            width: double.infinity,
            child: Column(
              children: <Widget>[
                Expanded(
                  flex: 3,
                  child: Column(
                    children: <Widget>[
                      Spacer(flex: 2),
                      Text(
                        "",
                        style: TextStyle(
                          fontSize: 36,
                          color: reserveColors.fontGray,
                          //fontWeight: FontWeight.bold,
                        ),
                      ),
                      Spacer(),
                      Text(
                        "Instant Services",
                        style: TextStyle(
                          fontSize: 30,
                          color: reserveColors.darkTextBlue,
                          //fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Spacer(flex: 2),
                      Image.asset(
                        RoamImagePath.INSTAD_LOGO,
                        height: 200,
                        width: 300,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Center(
                      child: CircularProgressIndicator(
                        color: reserveColors.darkTextBlue,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
