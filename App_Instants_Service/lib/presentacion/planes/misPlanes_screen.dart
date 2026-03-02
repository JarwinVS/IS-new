import 'dart:async';

import 'package:connectivity/connectivity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:instant_service/presentacion/home/main_screen.dart';
import 'package:instant_service/presentacion/themes/theme.dart';
import 'package:instant_service/presentacion/widgets/adaptive.dart';
import 'package:instant_service/presentacion/widgets/simpleCard.dart';
import 'package:instant_service/presentacion/widgets/spaces.dart';
import 'package:instant_service/presentacion/widgets/verifyConnection.dart';
import 'package:instant_service/src/models/paymentsModel.dart';
import 'package:instant_service/src/providers/paymentProvider.dart';
import 'package:provider/provider.dart';

//import 'package:fluttercatalog/routes/router.gr.dart';

const double kSidePadding = 18;

class MisPlanes extends StatefulWidget {
  @override
  _MisPlanesState createState() => _MisPlanesState();
}

class _MisPlanesState extends State<MisPlanes> with TickerProviderStateMixin {
  List<PaymentModel>? listPayment;
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<ConnectivityResult> _connectivitySubscription;
  bool isOffline = false;
  bool loadData = true;

  Future loadHistoryPayments() async {
    await Provider.of<PaymentProvider>(context, listen: false)
        .getListCategory();
    listPayment = Provider.of<PaymentProvider>(context, listen: false)
        .historyPaymentService;

    if (listPayment == null) {
      loadData = false;
    }
  }

  @override
  void initState() {
    initConnectivity();
    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);

    super.initState();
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
    switch (result) {
      case ConnectivityResult.wifi:
        isOffline = false;
        loadHistoryPayments();

        break;
      case ConnectivityResult.mobile:
        isOffline = false;
        loadHistoryPayments();

        break;
      case ConnectivityResult.none:
        setState(() => isOffline = true);
        break;
      default:
        setState(() => isOffline = true);

        break;
    }
  }

  @override
  void dispose() {
    _connectivitySubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return isOffline
        ? verifyConnection(context)
        : PopScope(
            // ignore: missing_return
            onPopInvoked: (_) async {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => MainScreen()));
            },
            child: Scaffold(
              backgroundColor: reserveColors.withe,
              body: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: kSidePadding,
                  vertical: 10,
                ),
                children: [
                  Consumer<PaymentProvider>(
                      builder: (context, snapshot, child) {
                    if (snapshot.historyPaymentService == null) {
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
                                Text("No se encuentran pagos"),
                              ]));
                    } else {
                      return new Container(
                          height:
                              assignHeight(context: context, fraction: 0.70),
                          padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                          child: Container(
                            child: ListView.separated(
                              scrollDirection: Axis.vertical,
                              itemCount: snapshot.historyPaymentService!.length,
                              padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
                              itemBuilder: (BuildContext context, int index) {
                                return Card2(
                                  title:
                                      "${snapshot.historyPaymentService![index].name}",
                                  // subtitle: "Fecha de transacion: 20-01-2020",
                                  content:
                                      "Finalización: ${snapshot.historyPaymentService![index].fechaFin}",
                                  //   imagePath: RoamData.ServiceCardItems[index].imagePath,
                                  rating:
                                      "Inicio: ${snapshot.historyPaymentService![index].fecha}",
                                );
                              },
                              separatorBuilder:
                                  (BuildContext context, int index) {
                                return SpaceW20();
                              },
                            ),
                          ));
                    }
                  })
                ],
              ),
            ));
  }
}
