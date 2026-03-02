import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/notifications/widgets/notificationCard.dart';
import 'package:instant_service/presentacion/themes/theme.dart';

import 'package:instant_service/presentacion/widgets/adaptive.dart';
import 'package:instant_service/presentacion/widgets/section_heading.dart';
import 'package:instant_service/presentacion/widgets/verifyConnection.dart';
import 'package:instant_service/src/models/notificationsModel.dart';
import 'package:instant_service/src/models/sessionModel.dart';
import 'package:instant_service/src/providers/notificatonProvider.dart';
import 'package:instant_service/util/values.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';
import 'package:connectivity/connectivity.dart';
import 'dart:async';

class NotificacionesScreen extends StatefulWidget {
  @override
  _NotificacionesScreenState createState() => _NotificacionesScreenState();
}

class _NotificacionesScreenState extends State<NotificacionesScreen> {
  bool loadData = false;
  List<NotificationModel>? listNotifications;
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<ConnectivityResult> _connectivitySubscription;
  bool isOffline = false;

  @override
  void initState() {
    // _resetSelectedDate();
    initConnectivity();

    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
    // listServiceForCategory.cast<String>();
    super.initState();
  }

  @override
  void dispose() {
    _connectivitySubscription.cancel();

    super.dispose();
  }

  Future loadNotifications() async {
    await Provider.of<NotificationProvider>(context, listen: false)
        .getListCategory();

    listNotifications =
        Provider.of<NotificationProvider>(context, listen: false)
            .listNotications;

    if (listNotifications == null) {
      loadData = false;
    }
  }

  Future<void> initConnectivity() async {
    ConnectivityResult result = ConnectivityResult.none;
    // Platform messages may fail, so we use a try/catch PlatformException.
    try {
      result = await _connectivity.checkConnectivity();
    } on PlatformException catch (e) {
      print(e.toString());
    }

    // If the widget was removed from the tree while the asynchronous platform
    // message was in flight, we want to discard the reply rather than calling
    // setState to update our non-existent appearance.
    if (!mounted) {
      return Future.value(null);
    }

    return _updateConnectionStatus(result);
  }

  Future<void> _updateConnectionStatus(ConnectivityResult result) async {
    print("--------------------");
    print(isOffline);
    switch (result) {
      case ConnectivityResult.wifi:
        setState(() => isOffline = false);
        loadNotifications();

        break;
      case ConnectivityResult.mobile:
        setState(() => isOffline = false);
        loadNotifications();

        isOffline = false;
        break;
      case ConnectivityResult.none:
        setState(() => isOffline = true);

        isOffline = true;
        break;
      default:
        setState(() => isOffline = true);

        break;
    }
  }

  String auxTiemNotificiation = "";

  @override
  Widget build(BuildContext context) {
    var providerSession = Provider.of<Session>(context, listen: false);
    providerSession.clearContNotifications();
    providerSession.getNotificacion();

    return isOffline
        ? verifyConnection(context)
        : Scaffold(
            body: ListView(children: [
            Stack(children: [
              SingleChildScrollView(
                  child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      //crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(20, 10, 0, 10),
                      child: SectionHeading(
                        title1: "Notificaciones ",
                        hasTitle2: false,
                      ),
                    ),
                    Consumer<NotificationProvider>(
                        builder: (context, snapshot, child) {
                      if (snapshot.listNotications == null) {
                        return loadData
                            ? Center(
                                child: Container(
                                width: 200,
                                height: 100,
                                child: Column(children: [
                                  CircularProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                          Colors.lightBlue)),
                                ]),
                              ))
                            : Container(
                                width: 300,
                                height: 65,
                                child: Column(children: [
                                  Text("No hay notificaciones"),
                                ]));
                      } else {
                        return ListView.builder(
                          primary: false,
                          physics: NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: snapshot.listNotications == null
                              ? 0
                              : snapshot.listNotications!.length,
                          itemBuilder: (BuildContext context, int index) {
                            if (snapshot.listNotications![index].dias == 0 &&
                                snapshot.listNotications![index].horas == 0) {
                              auxTiemNotificiation =
                                  ("${snapshot.listNotications![index].minutos.toString()} Minutos");
                            } else if (snapshot.listNotications![index].dias ==
                                    0 &&
                                snapshot.listNotications![index].horas! > 0) {
                              auxTiemNotificiation =
                                  ("${snapshot.listNotications![index].horas.toString()} Horas");
                            } else if (snapshot.listNotications![index].dias! >
                                0) {
                              auxTiemNotificiation =
                                  ("${snapshot.listNotications![index].dias.toString()} Días");
                            }
                            return NotificationCard(
                              width: double.infinity,
                              headMainAxisAlignment: MainAxisAlignment.start,

                              // footerMainAxisAlignment: MainAxisAlignment.end,
                              height: assignHeight(
                                  context: context, fraction: 0.18),
                              padding: const EdgeInsets.all(Sizes.PADDING_16),
                              color: reserveColors.cardblue,
                              title: snapshot.listNotications![index].tittle,
                              content3:
                                  snapshot.listNotications![index].description,
                              content4: auxTiemNotificiation,
                            );
                          },
                        );
                      }
                    })
                  ]))
            ])
          ]));
  }

  // SpaceH4(),
}
