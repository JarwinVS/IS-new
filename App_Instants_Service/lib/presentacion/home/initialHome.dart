import 'dart:async';

import 'package:connectivity/connectivity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:instant_service/presentacion/home/widgets/cardInit.dart';
import 'package:instant_service/presentacion/themes/theme.dart';
import 'package:instant_service/presentacion/widgets/section_heading.dart';
import 'package:instant_service/presentacion/widgets/spaces.dart';
import 'package:instant_service/presentacion/widgets/verifyConnection.dart';
import 'package:instant_service/src/models/categoriaServicioModel.dart';
import 'package:instant_service/src/models/newModel.dart';
import 'package:instant_service/src/models/serviceModel.dart';
import 'package:instant_service/src/providers/categoryProvider.dart';
import 'package:instant_service/src/providers/newProvider.dart';
import 'package:instant_service/util/values.dart';
import 'package:provider/provider.dart';

import 'homeScreen.dart';

const double kSidePadding = Sizes.PADDING_24;
const double kButtonWidth = Sizes.WIDTH_56;

class InitialScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<InitialScreen>
    with TickerProviderStateMixin {
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<ConnectivityResult> _connectivitySubscription;

  late int serviceSelect;
  bool selected = false;
  List<CategoriaServicioModel>? listCategoryService;
  List<NewModel>? listNew;
  late AnimationController controller;
  bool loadData = true;
  bool loadCategories = true;
  bool isOffline = false;

  //notice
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
        setState(() => isOffline = false);
        loadCategory();
        loadNew();

        break;
      case ConnectivityResult.mobile:
        setState(() => isOffline = false);
        loadCategory();
        loadNew();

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
    controller.dispose();
    super.dispose();
  }

  var snackBar = SnackBar(
    content: Text('Sin conexión a internet'),
  );

  void loadCategory() async {
    await Provider.of<CategoryServiceProvider>(context, listen: false)
        .getListCategory();
    listCategoryService =
        Provider.of<CategoryServiceProvider>(context, listen: false)
            .listCategoryService;
    if (listCategoryService == null) {
      loadCategories = false;
    }
  }

  void loadNew() async {
    await Provider.of<NewProvider>(context, listen: false).getListNew();
    listNew = Provider.of<NewProvider>(context, listen: false).listNew;

    if (listNew == null) {
      loadData = false;
    }
  }

  //final List<String> _filters = <String>[];
  bool checkboxValue = false;
  ServiceModel? get stagedata => null;
  @override
  Widget build(BuildContext context) {
    return isOffline
        ? verifyConnection(context)
        : Scaffold(
            backgroundColor: reserveColors.withe,
            resizeToAvoidBottomInset: false,
            body: Container(
              child: Stack(
                children: [
                  SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      //crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: EdgeInsets.fromLTRB(20, 10, 0, 0),
                          child: SectionHeading(
                            title1: "Noticias ",
                            hasTitle2: false,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.fromLTRB(10, 10, 10, 0),
                          child: Container(
                            width: double.infinity,
                            height: 85,
                            decoration: BoxDecoration(
                              color: reserveColors.fontGray,
                            ),
                            child: Consumer<NewProvider>(
                              builder: (context, snapshot, child) {
                                if (snapshot.listNew == null) {
                                  return loadData
                                      ? Center(
                                          child: Container(
                                            padding: EdgeInsets.only(top: 25),
                                            width: 200,
                                            height: 100,
                                            child: Column(
                                              children: [
                                                CircularProgressIndicator(
                                                  valueColor:
                                                      AlwaysStoppedAnimation<
                                                              Color>(
                                                          Colors.lightBlue),
                                                ),
                                              ],
                                            ),
                                          ),
                                        )
                                      : Container(
                                          width: 300,
                                          height: 65,
                                          child: Column(
                                            children: [
                                              Text("No se encuentran noticias"),
                                            ],
                                          ),
                                        );
                                } else {
                                  return ListView.builder(
                                    shrinkWrap: true,
                                    itemCount: listNew?.length ?? 0,
                                    //snapshot.listNew.length,
                                    padding: EdgeInsets.zero,
                                    scrollDirection: Axis.horizontal,
                                    itemBuilder: (context, index) {
                                      return InkWell(
                                        onTap: () {
                                          showDialog(
                                            context: context,
                                            builder: (_) => SimpleDialog(
                                              elevation: 10,
                                              backgroundColor:
                                                  reserveColors.fontGray,
                                              title: const Text(
                                                  'Descripcion de la noticia'),
                                              children: <Widget>[
                                                SimpleDialogOption(
                                                  child: Text(
                                                    snapshot.listNew![index]
                                                        .nameNew!,
                                                  ),
                                                ),
                                                SimpleDialogOption(
                                                  child: Text(
                                                    snapshot.listNew![index]
                                                        .description!,
                                                  ),
                                                ),
                                                SimpleDialogOption(
                                                  child: Text("Del servicio " +
                                                      snapshot.listNew![index]
                                                          .nameService!),
                                                ),
                                                SimpleDialogOption(
                                                  child: Text(
                                                    " Prestado por " +
                                                        snapshot.listNew![index]
                                                            .namePerson!,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                        child: Container(
                                          width: 100,
                                          height: MediaQuery.of(context)
                                                  .size
                                                  .height *
                                              0.03,
                                          constraints: BoxConstraints(
                                            maxHeight: 30,
                                          ),
                                          child: Card(
                                            clipBehavior:
                                                Clip.antiAliasWithSaveLayer,
                                            color: reserveColors.historias,
                                            elevation: 2,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                            ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            40),
                                                    color: reserveColors.withe,
                                                    boxShadow: [
                                                      BoxShadow(
                                                          color:
                                                              Colors.cyan[50]!,
                                                          spreadRadius: 3),
                                                    ],
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      snapshot.listNew![index]
                                                          .nameTypeNews!,
                                                      style: TextStyle(
                                                        fontFamily: 'Roboto',
                                                        color: reserveColors
                                                            .darkTextBlue,
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsets.fromLTRB(
                                                      5, 10, 0, 5),
                                                  child: ClipRRect(
                                                    child: Text(
                                                      snapshot.listNew![index]
                                                          .nameNew!,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyle(
                                                        fontFamily: 'Roboto',
                                                        color: reserveColors
                                                            .darkTextBlue,
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsets.fromLTRB(
                                                      5, 10, 0, 0),
                                                  child: Text(
                                                    snapshot.listNew![index]
                                                        .namePerson!,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: TextStyle(
                                                      fontFamily: 'Roboto',
                                                      color: reserveColors
                                                          .darkTextBlue,
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                }
                              },
                            ),
                          ),
                        ),
                        SpaceH12(),
                        Padding(
                          padding: EdgeInsets.fromLTRB(20, 0, 10, 0),
                          child: SectionHeading(
                            title1: "Selecciona una categoría",
                            hasTitle2: false,
                          ),
                        ),
                        SpaceH12(),
                        Consumer<CategoryServiceProvider>(
                          builder: (context, snapshot, child) {
                            if (snapshot.listCategoryService == null) {
                              return loadData
                                  ? Center(
                                      child: Container(
                                        width: 200,
                                        height: 100,
                                        child: Column(children: [
                                          CircularProgressIndicator(
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                                    Colors.lightBlue),
                                          ),
                                        ]),
                                      ),
                                    )
                                  : Container(
                                      width: 300,
                                      height: 65,
                                      child: Column(children: [
                                        Text("No se encuentran Categorias"),
                                      ]),
                                    );
                            } else {
                              return ListView.builder(
                                primary: false,
                                physics: NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemCount: snapshot.listCategoryService == null
                                    ? 0
                                    : snapshot.listCategoryService!.length,
                                itemBuilder: (BuildContext context, int index) {
                                  return new Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Tooltip(
                                        message: snapshot
                                            .listCategoryService![index].name,
                                        preferBelow: false,
                                        child: new CardInit(
                                          snapshot.listCategoryService![index]
                                              .name!,
                                          snapshot.listCategoryService![index]
                                              .imagen!,
                                          () {
                                            Navigator.of(context).push(
                                              new MaterialPageRoute(
                                                builder: (context) =>
                                                    new HomeScreen(snapshot
                                                        .listCategoryService![
                                                            index]
                                                        .id!),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
  }
}
