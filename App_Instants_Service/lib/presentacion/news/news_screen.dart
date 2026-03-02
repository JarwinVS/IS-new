import 'dart:async';

import 'package:connectivity/connectivity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:instant_service/presentacion/home/main_screen.dart';
import 'package:instant_service/presentacion/themes/theme.dart';
import 'package:instant_service/presentacion/widgets/adaptive.dart';
import 'package:instant_service/presentacion/widgets/appbar.dart';
import 'package:instant_service/presentacion/widgets/dialogWidget.dart';
import 'package:instant_service/presentacion/widgets/noticeCard.dart';
import 'package:instant_service/presentacion/widgets/search_bar.dart'
    as SearchBar;
import 'package:instant_service/presentacion/widgets/section_heading.dart';
import 'package:instant_service/presentacion/widgets/spaces.dart';
import 'package:instant_service/presentacion/widgets/textfield_gray.dart';
import 'package:instant_service/presentacion/widgets/verifyConnection.dart';
import 'package:instant_service/src/models/newModel.dart';
import 'package:instant_service/src/models/serviceUserModel.dart';
import 'package:instant_service/src/models/typeNewModel.dart';
import 'package:instant_service/src/providers/newProvider.dart';
import 'package:instant_service/src/providers/servicesUserProvider.dart';
import 'package:instant_service/src/services/newService.dart';
import 'package:instant_service/src/services/serviceUser.dart';
import 'package:instant_service/src/utilities/constant.dart';
import 'package:instant_service/util/values.dart';
import 'package:provider/provider.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

const double kSidePadding = Sizes.PADDING_32;

class NewsScreen extends StatefulWidget {
  @override
  _NewsScreenState createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> with TickerProviderStateMixin {
  List<TypeNewModel>? data;
  List<NewModel>? listNew;
  List<ServiceUserModel>? listService;
  List<TextEditingController> _controllers =
      List.generate(5, (index) => TextEditingController());
  int? idService;
  int? idCategoryNes;
  bool? load;
  late AnimationController controller;
  bool loadData = true;
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<ConnectivityResult> _connectivitySubscription;
  bool isOffline = false;

  final now = new DateTime.now();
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
        loadNew();

        loadService();

        break;
      case ConnectivityResult.mobile:
        isOffline = false;
        loadNew();

        loadService();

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
    controller.dispose();
    _connectivitySubscription.cancel();

    super.dispose();
  }

  Future loadNew() async {
    await Provider.of<NewProvider>(context, listen: false).getListNewUser();
    listNew = Provider.of<NewProvider>(context, listen: false).listNewUser;
    if (listNew == null) {
      loadData = false;
    }
  }

  Future loadService() async {
    await Provider.of<ServiceUserProvider>(context, listen: false)
        .getListServiceDispose();
    listService = Provider.of<ServiceUserProvider>(context, listen: false)
        .listServiceDispose;

    if (listService == null) {
      loadData = false;
    }
  }

  void postNew() async {
    NewModel news = new NewModel(
        fechaNews: "$now",
        idService: idService!,
        nameNew: _controllers[0].text,
        description: _controllers[1].text,
        fktypeNews: idCategoryNes!);

    await Provider.of<NewProvider>(context, listen: false).postNew(news);
    var providerFarm = Provider.of<NewProvider>(context, listen: false);

    if (providerFarm.responseApi!.state!) {
      setState(() {
        load = false;
      });
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => NewsScreen()));
      Utilities.showAlertToastMsj(
          context, reserveColors.green, "Noticia registrada");
      //  MyNavigator.goToFarm(context);
    } else {
      setState(() {
        load = false;
      });
      Utilities.showAlertToastMsj(
          context, reserveColors.red, "Error al registrar noticias");
    }
  }

  void setNewUpdate(String name, String description, int idNew) async {
    NewModel news = new NewModel(
      fechaNews: "$now",
      description: description,
      nameNew: name,
    );

    await Provider.of<NewProvider>(context, listen: false).putNew(news, idNew);

    var providerProfile =
        Provider.of<NewProvider>(context, listen: false).responseApi;

    if (providerProfile!.state == true) {
      setState(() {
        load = false;
      });

      Utilities.showAlertToastMsj(
          context, reserveColors.green, "Transaccion exitosa");
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => NewsScreen()));
    } else {
      setState(() {
        load = false;
      });
      Utilities.showAlertToastMsj(
          context, reserveColors.red, "Error al editar la noticia");
    }
  }

  void deleteNew(int idNew) async {
    await Provider.of<NewProvider>(context, listen: false).deleteNew(idNew);
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return isOffline
        ? verifyConnection(context)
        : PopScope(
            // ignore: missing_return
            onPopInvoked: (_) async {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => MainScreen()));
            },
            child: Scaffold(
              appBar: MyCustomAppBar(
                height: 80,
                appBar: AppBar(
                  backgroundColor: reserveColors.blackSlidebar,
                  title: Text("Instant Services",
                      style: TextStyle(
                        fontSize: 18,
                      )),
                  leading: new IconButton(
                    icon: new Icon(Icons.arrow_back),
                    onPressed: () => Navigator.push(context,
                        MaterialPageRoute(builder: (context) => MainScreen())),
                  ),
                ),
              ),
              backgroundColor: reserveColors.fontGray,
              floatingActionButton: FloatingActionButton.extended(
                backgroundColor: reserveColors.buttonBlueClare,
                onPressed: () {
                  if (listService!.length == 0) {
                    showDialog<String>(
                      context: context,
                      builder: (BuildContext context) => AlertDialog(
                        title: const Text('Alerta'),
                        content:
                            const Text('Debe ingresar primero un servicio'),
                        actions: <Widget>[
                          TextButton(
                            onPressed: () => Navigator.pop(context, 'OK'),
                            child: const Text('OK'),
                          ),
                        ],
                      ),
                    );
                  } else {
                    _openPopup(context);
                  }
                },
                label: Text(
                  "Nuevo",
                  style: theme.textTheme.titleMedium!.copyWith(
                    color: reserveColors.withe,
                  ),
                ),
                icon: Icon(
                  Icons.add,
                  color: reserveColors.withe,
                ),
              ),
              body: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: kSidePadding,
                  vertical: Sizes.PADDING_12,
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 15, 60, 0),
                    child: SearchBar.SearchBar(),
                  ),
                  SpaceH20(),
                  SectionHeading(
                    title1: "Mis noticias",
                    hasTitle2: false,
                  ),
                  SpaceH20(),
                  Consumer<NewProvider>(
                    builder: (context, snapshot, child) {
                      if (snapshot.listNewUser == null) {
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
                                  Text(
                                      "Las noticias se cargaran unicamente a servicios activos"),
                                ]));
                      } else {
                        return Container(
                          height:
                              assignHeight(context: context, fraction: 0.68),
                          child: ListView.separated(
                            scrollDirection: Axis.vertical,
                            itemCount: snapshot.listNewUser!.length,
                            //padding: const EdgeInsets.symmetric(
                            //  horizontal: Sizes.PADDING_10, vertical: Sizes.PADDING_8),

                            padding: const EdgeInsets.fromLTRB(Sizes.PADDING_10,
                                0, Sizes.PADDING_20, Sizes.PADDING_8),

                            itemBuilder: (BuildContext context, int index) {
                              return NoticeCard(
                                title: snapshot.listNewUser![index].nameNew!,
                                content:
                                    snapshot.listNewUser![index].description!,
                                ontap1: () {
                                  _openPopup2(
                                    context,
                                    snapshot.listNewUser![index].nameNew!,
                                    snapshot.listNewUser![index].description!,
                                    snapshot.listNewUser![index].idNews!,
                                  );
                                },
                                ontap2: () => showGeneralDialog(
                                  barrierDismissible: false,
                                  context: context,
                                  barrierColor:
                                      Colors.black54, // space around dialog
                                  transitionDuration:
                                      Duration(milliseconds: 800),
                                  transitionBuilder: (context, a1, a2, child) {
                                    return ScaleTransition(
                                      scale: CurvedAnimation(
                                          parent: a1,
                                          curve: Curves.elasticOut,
                                          reverseCurve: Curves.easeOutCubic),
                                      child: CustomDialog(
                                        // our custom dialog
                                        title:
                                            "Seguro que desea eliminar la noticia ?",
                                        content: "",
                                        positiveBtnText: "Guardar",
                                        negativeBtnText: "Cancelar",
                                        positiveBtnPressed: () {
                                          deleteNew(snapshot
                                              .listNewUser![index].idNews!);
                                          // Do something here
                                          Navigator.of(context).pop();

                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      NewsScreen()));
                                        },
                                      ),
                                    );
                                  },
                                  pageBuilder: (BuildContext context,
                                      Animation animation,
                                      Animation secondaryAnimation) {
                                    return Container();
                                  },
                                ),
                              );
                            },

                            separatorBuilder:
                                (BuildContext context, int index) {
                              return SpaceW30();
                            },
                          ),
                        );
                      }
                    },
                  )
                ],
              ),
            ),
          );
  }

  _openPopup(context) {
    final _formKey = GlobalKey<FormState>();

    Alert(
      context: context,
      title: "Agregar Noticia",
      content: Form(
        key: _formKey,
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                'Tipo de noticia',
                style: TextStyle(
                  color: reserveColors.darkTextBlue,
                  fontWeight: FontWeight.w100,
                  fontSize: 14,
                ),
              ),
            ),
            Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  FutureBuilder<List<TypeNewModel>>(
                    future: NewService.instance.getTypeNews(),
                    builder: (context, snapshot) {
                      if (snapshot.data == null) {
                        return Container(
                          alignment: Alignment.topCenter,
                          margin: EdgeInsets.all(20),
                          child: LinearProgressIndicator(
                            value: 0.7,
                            backgroundColor: reserveColors.grayborder,
                            color: reserveColors.darkTextBlue,
                          ),
                        );
                      }
                      return DropdownButtonFormField(
                        decoration: InputDecoration(
                          filled: true,
                          contentPadding:
                              EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 10.0),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10.0),
                              borderSide: BorderSide(
                                  color: reserveColors.grayborder, width: 1.0)),
                          fillColor: reserveColors.fontGray,
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10.0),
                              borderSide: BorderSide(
                                  color: reserveColors.grayborder, width: 3.0)),
                        ),
                        validator: (value) {
                          if (value == null) {
                            return 'Por favor seleccine el tipo de noticia';
                          }
                          return null;
                        },
                        value: idCategoryNes,
                        onChanged: (int? newValue) {
                          setState(() {
                            idCategoryNes = newValue;
                          });
                        },
                        items: snapshot.data!.map((i) {
                          return DropdownMenuItem(
                            child: new Text(i.nameTypeNew!),
                            value: i.idTypeNew,
                          );
                        }).toList(),
                      );
                    },
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                'Nombre de la noticia',
                style: TextStyle(
                  color: reserveColors.darkTextBlue,
                  fontWeight: FontWeight.w100,
                  fontSize: 14,
                ),
              ),
            ),
            TextfieldGray(controler: _controllers[0]),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                'Descripcion',
                style: TextStyle(
                  color: reserveColors.darkTextBlue,
                  fontWeight: FontWeight.w100,
                  fontSize: 14,
                ),
              ),
            ),
            TextfieldGray(controler: _controllers[1]),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                'Selecciona el servicio de la noticia',
                style: TextStyle(
                  color: reserveColors.darkTextBlue,
                  fontWeight: FontWeight.w100,
                  fontSize: 14,
                ),
              ),
            ),
            Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  FutureBuilder<List<ServiceUserModel>?>(
                    future: ServicesUserService.instance.getServiceDispose(),
                    builder: (context, snapshot) {
                      if (snapshot.data == null) {
                        return Container(
                          alignment: Alignment.topCenter,
                          margin: EdgeInsets.all(20),
                          child: LinearProgressIndicator(
                            value: 0.7,
                            backgroundColor: reserveColors.grayborder,
                            color: reserveColors.darkTextBlue,
                          ),
                        );
                      }
                      return DropdownButtonFormField(
                        decoration: InputDecoration(
                          filled: true,
                          contentPadding:
                              EdgeInsets.fromLTRB(20.0, 10.0, 20.0, 10.0),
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
                        validator: (value) {
                          if (value == null) {
                            return 'Por favor seleccine el servicio';
                          }
                          return null;
                        },
                        value: idService,
                        onChanged: (int? newValue) {
                          setState(() {
                            idService = newValue;
                          });
                        },
                        items: snapshot.data!.map((i) {
                          return DropdownMenuItem(
                            child: new Text(i.serviceName!),
                            value: i.idService,
                          );
                        }).toList(),
                      );
                    },
                  ),
                ],
              ),
            )
          ],
        ),
      ),
      buttons: [
        DialogButton(
          color: reserveColors.buttonBlueMedium,
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              setState(() {
                load = true;
              });

              postNew();
              Navigator.pop(context);
            } else {
              Utilities.showAlertToast(context, reserveColors.red, 5);
            }
          },
          child: Text(
            "Agregar",
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        )
      ],
    ).show();
  }

  _openPopup2(context, String name, String description, int idNew) {
    TextEditingController _controllerName = TextEditingController();
    TextEditingController _controllerDescription = TextEditingController();
    _controllerName.text = name;
    _controllerDescription.text = description;

    Alert(
      context: context,
      title: "Editar Noticia",
      content: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(10),
            child: Text(
              'Nombre',
              style: TextStyle(
                  color: reserveColors.darkTextBlue,
                  fontWeight: FontWeight.w100,
                  fontSize: 14),
            ),
          ),
          TextfieldGray(
            controler: _controllerName,
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Text(
              'Descripcion',
              style: TextStyle(
                color: reserveColors.darkTextBlue,
                fontWeight: FontWeight.w100,
                fontSize: 14,
              ),
            ),
          ),
          TextfieldGray(
            controler: _controllerDescription,
            maxLine: 2,
          ),
        ],
      ),
      buttons: [
        DialogButton(
          color: reserveColors.buttonBlueMedium,
          onPressed: () {
            setNewUpdate(
                _controllerName.text, _controllerDescription.text, idNew);
          },
          child: Text(
            "Guardar",
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        )
      ],
    ).show();
  }
}
