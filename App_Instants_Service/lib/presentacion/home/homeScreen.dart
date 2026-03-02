import 'dart:async';

import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/home/widgets/expantiosCards.dart';
import 'package:instant_service/presentacion/reserve/addReserve.dart';
import 'package:instant_service/presentacion/widgets/appbar.dart';
import 'package:instant_service/presentacion/widgets/rounded_btn.dart';
import 'package:instant_service/presentacion/widgets/search_bar.dart'
    as SearchBar;
import 'package:instant_service/presentacion/themes/theme.dart';
import 'package:instant_service/presentacion/widgets/section_heading.dart';
import 'package:instant_service/presentacion/widgets/verifyConnection.dart';
import 'package:instant_service/src/models/serviceUserModel.dart';
import 'package:instant_service/src/providers/servicesProvider.dart';
import 'package:instant_service/presentacion/widgets/spaces.dart';
import 'package:instant_service/util/values.dart';
import 'package:provider/provider.dart';
import 'package:calendar_timeline/calendar_timeline.dart';

import 'package:flutter/services.dart';
import 'package:connectivity/connectivity.dart';

const double kSidePadding = Sizes.PADDING_24;
const double kButtonWidth = Sizes.WIDTH_56;

class HomeScreen extends StatefulWidget {
  final int categoria;

  HomeScreen(this.categoria);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late int categoria;
  late PageController pageViewController;
  bool loadData = true;
  // var _searchview = new TextEditingController();

  DateTime _selectedDate = DateTime.now();
  List<ServiceUserModel>? listServiceForCategory = List.empty();
  bool selected = false;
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
        loadServiceForCategory();

        break;
      case ConnectivityResult.mobile:
        isOffline = false;
        loadServiceForCategory();

        break;
      case ConnectivityResult.none:
        setState(() => isOffline = true);
        break;
      default:
        setState(() => isOffline = true);
        isOffline = true;

        break;
    }
  }

  @override
  void dispose() {
    _connectivitySubscription.cancel();

    super.dispose();
  }

  Future loadServiceForCategory() async {
    await Provider.of<ServiceProvider>(context, listen: false)
        .getListServiceCategory(widget.categoria);

    listServiceForCategory =
        Provider.of<ServiceProvider>(context, listen: false).listServices;

    loadData = false;
  }

  @override
  Widget build(BuildContext context) {
    var providerService = Provider.of<ServiceProvider>(context, listen: false);

    return isOffline
        ? verifyConnection(context)
        : Scaffold(
            appBar: MyCustomAppBar(
              height: 80,
              appBar: AppBar(
                backgroundColor: reserveColors.blackSlidebar,
                title: Text("Instant Services",
                    style: TextStyle(
                      fontSize: 18,
                    )),
              ),
            ),
            backgroundColor: reserveColors.withe,
            body: ListView(
              padding: const EdgeInsets.symmetric(
                horizontal: kSidePadding,
                vertical: Sizes.PADDING_8,
              ),
              children: [
                SpaceH20(),
                SearchBar.SearchBar(
                  // searchControl: _searchview,
                  ontap: (text) {
                    text = text.toLowerCase();
                    providerService.searchLocal(text);
                  },
                ),
                SpaceH24(),
                SectionHeading(
                  title1: "Elige un servicio para reservar",
                  hasTitle2: false,
                ),
                SpaceH12(),
                buildVerticalList(),
              ],
            ));
  }

  buildVerticalList() {
    return Padding(
        padding: EdgeInsets.fromLTRB(5, 0, 20, 20),
        child: Consumer<ServiceProvider>(builder: (context, snapshot, child) {
          print(snapshot.listServices);
          // ignore: unrelated_type_equality_checks
          if (snapshot.listServices == null) {
            return loadData
                ? Center(
                    child: Container(
                    width: 200,
                    height: 100,
                    child: Column(children: [
                      CircularProgressIndicator(
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.lightBlue)),
                    ]),
                  ))
                : Container(
                    width: 300,
                    height: 65,
                    child: Column(children: [
                      Text("No se encuentraron servicios para esta categoría"),
                    ]));
          } else {
            return ListView.builder(
                primary: false,
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: snapshot.listServices == null
                    ? 0
                    : snapshot.listServices!.length,
                itemBuilder: (BuildContext context, int index) {
                  return ExpansionTileCardDemo(
                    title: snapshot.listServices![index].serviceName!,
                    // subtitle: RoamData.ServiceCardItems[index].subtitle,
                    content: snapshot.listServices![index].nameServicePersona!,
                    conte2: "${snapshot.listServices![index].servicePrice}",
                    conte3: "${snapshot.listServices![index].horarioService}",
                    photo: snapshot.listServices![index].photo!,
                    ontap: () {
                      showModalBottomSheet(
                          context: context,
                          backgroundColor: Colors.transparent,
                          builder: (builder) {
                            return new Container(
                              // height: 800,
                              color: Colors.transparent,
                              child: new Container(
                                decoration: new BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: new BorderRadius.only(
                                    topLeft: const Radius.circular(10.0),
                                    topRight: const Radius.circular(10.0),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black26,
                                      blurRadius:
                                          10.0, // has the effect of softening the shadow
                                      spreadRadius:
                                          0.0, // has the effect of extending the shadow
                                    )
                                  ],
                                ),
                                alignment: Alignment.topLeft,
                                child: Column(
                                  children: <Widget>[
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: <Widget>[
                                        Container(
                                          margin:
                                              EdgeInsets.only(top: 5, left: 20),
                                          child: Center(
                                              child: Text(
                                            "Detalle del Servicio",
                                            style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w900,
                                                color:
                                                    reserveColors.darkTextBlue),
                                          )),
                                        ),
                                        Container(
                                            margin: EdgeInsets.only(
                                                top: 5, right: 5),
                                            padding:
                                                EdgeInsets.fromLTRB(5, 0, 5, 0),
                                            child: TextButton(
                                              onPressed: () {
                                                Navigator.pop(context);
                                              },
                                              child: Text(
                                                "Salir",
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color: Color(0xff999999),
                                                ),
                                              ),
                                            )),
                                      ],
                                    ),
                                    SizedBox(height: 5),
                                    Container(
                                      padding:
                                          EdgeInsets.fromLTRB(20, 10, 20, 10),
                                      decoration: BoxDecoration(
                                        border: Border(
                                          top: BorderSide(
                                            color: const Color(0xfff8f8f8),
                                            width: 1,
                                          ),
                                        ),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(children: [
                                            RichText(
                                              textAlign: TextAlign.justify,
                                              text: TextSpan(
                                                  text:
                                                      "Persona que presta el servicio: ",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w900,
                                                      fontSize: 14,
                                                      color: reserveColors
                                                          .darkTextBlue,
                                                      wordSpacing: 1)),
                                            ),
                                            RichText(
                                              textAlign: TextAlign.justify,
                                              text: TextSpan(
                                                  text:
                                                      "${snapshot.listServices![index].nameServicePersona}",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: 14,
                                                      color: Colors.black,
                                                      wordSpacing: 1)),
                                            ),
                                          ]),
                                          SizedBox(
                                            height: 10,
                                          ),
                                          Row(children: [
                                            RichText(
                                              textAlign: TextAlign.justify,
                                              text: TextSpan(
                                                  text: "Nombre del servicio: ",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w900,
                                                      fontSize: 14,
                                                      color: reserveColors
                                                          .darkTextBlue,
                                                      wordSpacing: 1)),
                                            ),
                                            RichText(
                                              textAlign: TextAlign.justify,
                                              text: TextSpan(
                                                  text:
                                                      "${snapshot.listServices![index].serviceName}",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: 14,
                                                      color: Colors.black,
                                                      wordSpacing: 1)),
                                            ),
                                          ]),
                                          SizedBox(
                                            height: 10,
                                          ),
                                          Row(children: [
                                            RichText(
                                              textAlign: TextAlign.justify,
                                              text: TextSpan(
                                                  text: "Descripción: ",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w900,
                                                      fontSize: 14,
                                                      color: reserveColors
                                                          .darkTextBlue,
                                                      wordSpacing: 1)),
                                            ),
                                            RichText(
                                              textAlign: TextAlign.justify,
                                              text: TextSpan(
                                                  text:
                                                      "${snapshot.listServices![index].serviceDescription}",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: 14,
                                                      color: Colors.black,
                                                      wordSpacing: 1)),
                                            ),
                                          ]),
                                          SizedBox(
                                            height: 10,
                                          ),
                                          Row(children: [
                                            RichText(
                                              textAlign: TextAlign.justify,
                                              text: TextSpan(
                                                  text: "Horario de atención: ",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w900,
                                                      fontSize: 14,
                                                      color: reserveColors
                                                          .darkTextBlue,
                                                      wordSpacing: 1)),
                                            ),
                                            RichText(
                                              textAlign: TextAlign.justify,
                                              text: TextSpan(
                                                  text:
                                                      "${snapshot.listServices![index].horarioService}",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: 14,
                                                      color: Colors.black,
                                                      wordSpacing: 1)),
                                            ),
                                          ]),
                                          SizedBox(
                                            height: 10,
                                          ),
                                          Row(children: [
                                            RichText(
                                              textAlign: TextAlign.justify,
                                              text: TextSpan(
                                                  text: "Calificación : ",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w900,
                                                      fontSize: 14,
                                                      color: reserveColors
                                                          .darkTextBlue,
                                                      wordSpacing: 1)),
                                            ),
                                            RichText(
                                              textAlign: TextAlign.justify,
                                              text: TextSpan(
                                                  text:
                                                      "${snapshot.listServices![index].calification}",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: 14,
                                                      color: Colors.black,
                                                      wordSpacing: 1)),
                                            ),
                                          ]),
                                          SizedBox(
                                            height: 10,
                                          ),
                                          Row(children: [
                                            RichText(
                                              textAlign: TextAlign.justify,
                                              text: TextSpan(
                                                  text: "Contacto: ",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w900,
                                                      fontSize: 14,
                                                      color: reserveColors
                                                          .darkTextBlue,
                                                      wordSpacing: 1)),
                                            ),
                                            RichText(
                                              textAlign: TextAlign.justify,
                                              text: TextSpan(
                                                  text:
                                                      "${snapshot.listServices![index].phone1}",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: 14,
                                                      color: Colors.black,
                                                      wordSpacing: 1)),
                                            ),
                                          ]),
                                          SizedBox(
                                            height: 10,
                                          ),
                                          Row(children: [
                                            RichText(
                                              textAlign: TextAlign.justify,
                                              text: TextSpan(
                                                  text: "Precio del servicio: ",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w900,
                                                      fontSize: 14,
                                                      color: reserveColors
                                                          .darkTextBlue,
                                                      wordSpacing: 1)),
                                            ),
                                            RichText(
                                              textAlign: TextAlign.justify,
                                              text: TextSpan(
                                                  text:
                                                      "${snapshot.listServices![index].servicePrice}",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: 14,
                                                      color: Colors.black,
                                                      wordSpacing: 1)),
                                            ),
                                          ]),
                                          SizedBox(
                                            height: 10,
                                          ),
                                          Row(children: [
                                            RichText(
                                              textAlign: TextAlign.justify,
                                              text: TextSpan(
                                                  text:
                                                      "Duración del Servicio: ",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w900,
                                                      fontSize: 14,
                                                      color: reserveColors
                                                          .darkTextBlue,
                                                      wordSpacing: 1)),
                                            ),
                                            RichText(
                                              textAlign: TextAlign.justify,
                                              text: TextSpan(
                                                  text:
                                                      "${snapshot.listServices![index].timeService} minutos",
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: 14,
                                                      color: Colors.black,
                                                      wordSpacing: 1)),
                                            ),
                                          ]),
                                          SpaceH24(),
                                          Center(
                                            child: Image.network(
                                              snapshot
                                                  .listServices![index].photo!,
                                              width: 100,
                                              height: 100,
                                              fit: BoxFit.cover,
                                            ),
                                          )
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            );
                          });
                    },
                    ontap2: () {
                      showModalBottomSheet(
                          context: context,
                          backgroundColor: reserveColors.blackSlidebar,
                          builder: (builder) {
                            return new Container(
                                // height: 800,
                                color: Colors.transparent,
                                child: new Container(
                                    decoration: new BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: new BorderRadius.only(
                                        topLeft: const Radius.circular(10.0),
                                        topRight: const Radius.circular(10.0),
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black26,
                                          blurRadius:
                                              10.0, // has the effect of softening the shadow
                                          spreadRadius:
                                              0.0, // has the effect of extending the shadow
                                        )
                                      ],
                                    ),
                                    alignment: Alignment.topLeft,
                                    child: Column(
                                      children: <Widget>[
                                        Padding(
                                          padding: const EdgeInsets.all(16),
                                          child: Text(
                                            'Seleccione la fecha',
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleLarge!
                                                .copyWith(
                                                    color: reserveColors
                                                        .darkTextBlue),
                                          ),
                                        ),
                                        CalendarTimeline(
                                          showYears: true,
                                          initialDate: _selectedDate,
                                          firstDate: DateTime.now(),
                                          lastDate: DateTime.now()
                                              .add(Duration(days: 365)),
                                          onDateSelected: (date) {
                                            setState(() {
                                              _selectedDate = date;
                                            });
                                          },
                                          leftMargin: 20,

                                          monthColor: Color(0xFF3E5888),
                                          dayColor: reserveColors.grayleter,
                                          dayNameColor: Color(0xFF3E5888),
                                          activeDayColor: Colors.white,
                                          activeBackgroundDayColor:
                                              reserveColors.historias2,
                                          dotsColor: Color(0xFF333A47),
                                          // selectableDayPredicate:
                                          //     (DateTime val) =>
                                          //         val.weekday == 5 ||
                                          //                 val.weekday == 6
                                          //             ? false
                                          //             : true,
                                          locale: 'es',
                                        ),
                                        SizedBox(height: 5),
                                        Padding(
                                          padding: EdgeInsets.only(
                                              top: 20, left: 30, right: 30),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            verticalDirection:
                                                VerticalDirection.up,
                                            children: [
                                              Icon(
                                                Icons.arrow_circle_left,
                                                color: reserveColors.historias2,
                                                size: 40,
                                              ),
                                              Icon(
                                                Icons.arrow_circle_right,
                                                color: reserveColors.historias2,
                                                size: 40,
                                              ),
                                            ],
                                          ),
                                        ),

                                        // Padding(
                                        //   padding: EdgeInsets.fromLTRB(
                                        //       200, 10, 10, 0),
                                        //   child: Image.network(
                                        //     "https://media.giphy.com/media/NU4il2utBo5Lq/giphy.gif",
                                        //     width: 60,
                                        //     height: 60,
                                        //   ),
                                        // ),
                                        SpaceH30(),
                                        RoundedButton(
                                          width: 200,
                                          height: 40,
                                          texColor: reserveColors.withe,
                                          color: reserveColors.darkTextBlue,
                                          btnText: "Seleccionar",
                                          onPressed: () => setState(() =>
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          AddReserveScreen(
                                                              snapshot
                                                                  .listServices![
                                                                      index]
                                                                  .idService!,
                                                              _selectedDate
                                                                  .toString()
                                                                  .substring(
                                                                      0, 10)
                                                                  .toString(),
                                                              false)))),
                                        ),
                                      ],
                                    )));
                          }
                          //ontap: ,
                          //   imagePath: RoamData.ServiceCardItems[index].imagePath,
                          );
                    },
                  );
                });
          }
        }));
  }
}
