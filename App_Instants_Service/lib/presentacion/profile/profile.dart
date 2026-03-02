import 'dart:async';

import 'package:connectivity/connectivity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:instant_service/presentacion/register/widgets/user_image.dart';
import 'package:instant_service/presentacion/themes/theme.dart';
import 'package:instant_service/presentacion/widgets/appbar.dart';
import 'package:instant_service/presentacion/widgets/button_edit.dart';
import 'package:instant_service/presentacion/widgets/spaces.dart';
import 'package:instant_service/presentacion/widgets/textfield_withe.dart';
import 'package:instant_service/presentacion/widgets/verifyConnection.dart';
import 'package:instant_service/src/models/cityModel.dart';
import 'package:instant_service/src/models/countryModel.dart';
import 'package:instant_service/src/models/genderModel.dart';
import 'package:instant_service/src/models/profileUser.dart';
import 'package:instant_service/src/models/stateModel.dart';
import 'package:instant_service/src/models/typeDocumentModel.dart';
import 'package:instant_service/src/models/usserModel.dart';
import 'package:instant_service/src/providers/profileProvider.dart';
import 'package:instant_service/src/services/citiesServicer.dart';
import 'package:instant_service/src/services/genderService.dart';
import 'package:instant_service/src/services/stateProvider.dart';
import 'package:instant_service/src/services/typeDocumentService.dart';
import 'package:instant_service/src/services/ubitacionProvider.dart';
import 'package:instant_service/src/utilities/constant.dart';
import 'package:instant_service/util/calendarUtil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreen createState() => _ProfileScreen();
}

const double kSidePadding = 24;
// const double kButtonWidth = 56;

// ignore: must_be_immutable
class _ProfileScreen extends State<ProfileScreen> {
  List<TextEditingController> _controllers = List.generate(
    7,
    (index) => TextEditingController(),
  );

  /*
   * selectores
   */
  String? selectedGenero;
  String? selectedState;
  String? selectedLevelEducation;
  String? selectedMilk;
  String? fechaNacimiento;
  String? imagen;
  final listarGenero = GenderModel();

  List<CountryModel> paises = <CountryModel>[];
  List<TypeDocument> date = <TypeDocument>[];
  List<StateModel> _departamentos = <StateModel>[];
  final listarPais = UbicationProvider();
  final listarDocumentoprovider = ListarDocumentoProvider();
  final listarDepartamento = StateProvider();
  final listarGeneroprovider = ListarGeneroProvider();

  final listarCiudades = CitiesProvider();
  bool visible2 = false;
  String? namePais;
  String? nameCities;
  String? nameStates;
  int? idPais;
  int? idCity;
  int? idState;
  bool load = false;
  List<GenderModel> data = <GenderModel>[];
  int? seleccion;
  int edad = 0;
  int idGenero = 0;
  int gender = 0;
  String? genero;
  String? photo;
  String? seleccion1, seleccion2, seleccion3;

  bool visibilityDepart = false;
  bool visibilityCitys = false;
  String imageUrl = '';
  List<ProfileModel>? listDatePerson;

  String? nameCity, nameCountry, nameDepartment;
  DateTime _selectedDate =
      DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<ConnectivityResult> _connectivitySubscription;
  bool isOffline = false;

  void _changed(bool visibility, String field) {
    setState(() {
      if (field == "depar") {
        visibilityDepart = visibility;
      }
      if (field == "city") {
        visibilityCitys = visibility;
      }
    });
  }

  @override
  void initState() {
    initConnectivity();
    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);

    // setUserUpdate();
    super.initState();
  }

  Future<void> initConnectivity() async {
    ConnectivityResult result = ConnectivityResult.none;
    // Platform messages may fail, so we use a try/catch PlatformException.
    try {
      result = await _connectivity.checkConnectivity();
    } on PlatformException catch (e) {
      print(
        e.toString(),
      );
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
        loadDatePerson();
        listarDocumentoprovider.getDocumento().then((values) {
          setState(() {
            date.addAll(values!);
          });
        });
        listarGeneroprovider.getGenero().then((value) {
          setState(() {
            data.addAll(value!);
          });
        });
        listarPais.getUbication().then((valuess) {
          setState(() {
            paises.addAll(valuess!);
          });
        });
        listarDepartamento.getState(idPais!).then((valuessss) {
          setState(() {
            _departamentos.addAll(valuessss!);
          });
        });
        break;
      case ConnectivityResult.mobile:
        isOffline = false;
        loadDatePerson();
        listarDocumentoprovider.getDocumento().then((values) {
          setState(() {
            date.addAll(values!);
          });
        });
        listarGeneroprovider.getGenero().then((value) {
          setState(() {
            data.addAll(value!);
          });
        });
        listarPais.getUbication().then((valuess) {
          setState(() {
            paises.addAll(valuess!);
          });
        });
        listarDepartamento.getState(idPais!).then((valuessss) {
          setState(() {
            _departamentos.addAll(valuessss!);
          });
        });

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

  Future loadDatePerson() async {
    await Provider.of<ProfileProvider>(context, listen: false).getDataPerson();
    listDatePerson =
        Provider.of<ProfileProvider>(context, listen: false).personModel;

    if (listDatePerson != null) {
      visible2 = true;
      _controllers[0].text = listDatePerson![0].userName!;
      _controllers[1].text = listDatePerson![0].identifcation!;
      _controllers[2].text = listDatePerson![0].addres!;
      _controllers[3].text = listDatePerson![0].cell!;
      _controllers[4].text = listDatePerson![0].birdthay!;
      _controllers[5].text = listDatePerson![0].phone!;
      seleccion = listDatePerson![0].gender;

      setState(
        () {
          // idState

          //       = listCategoryService[0].city;
          //   idCity
          //       = listCategoryService[0].state;
          // idPais
          //       = listCategoryService[0].country;
          //  selectedLevelEducation = providerProfile.personModel.educationLevel;
          // selectedState = providerProfile.personModel.civilStatus;
          // selectedMilk = providerProfile.personModel.milkType;
          // edad = providerProfile.personModel.personAge;
        },
      );
    }
  }

  void setUserUpdate(
      name, gen, iden, add, photo, bir, countr, city, state) async {
    UsuarioModel userProfile = new UsuarioModel(
      // idUser: idUser,
      userName: name,
      gender: gen,
      identifcation: iden,
      addres: add,
      photo: photo,
      birdthay: bir,
      country: countr,
      city: city,
      state: state,
    );

    await Provider.of<ProfileProvider>(context, listen: false)
        .setUserUpdate(userProfile);
    var providerProfile = Provider.of<ProfileProvider>(context, listen: false);

    if (providerProfile.responseApi!.state == true) {
      setState(() {
        load = false;
      });
      loadDatePerson();
      Utilities.showAlertToastMsj(
          context, reserveColors.green, "Se actualizaron los datos");
      // MyNavigator.goToProfile(context);
    } else {
      setState(() {
        load = false;
      });
      Utilities.showAlertToastMsj(
          context, reserveColors.red, "No se puedo actualizar");
    }
  }

  @override
  void dispose() {
    _connectivitySubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return isOffline
        ? verifyConnection(context)
        : Stack(
            fit: StackFit.expand,
            children: [
              Scaffold(
                appBar: MyCustomAppBar(
                  height: 80,
                  appBar: AppBar(
                    backgroundColor: reserveColors.blackSlidebar,
                    title: Text(
                      "Instant Services",
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
                backgroundColor: reserveColors.withe,
                body: ListView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 15,
                  ),
                  children: [
                    Consumer<ProfileProvider>(
                      builder: (context, snapshot, child) {
                        if (snapshot.personModel!.isEmpty) {
                          return Center(
                            child: Container(
                              width: 300,
                              height: 100,
                              child: Column(
                                children: [
                                  CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.lightBlue),
                                  ),
                                ],
                              ),
                            ),
                          );
                        } else {
                          nameCountry = snapshot.personModel![0].country;
                          nameCity = snapshot.personModel![0].city;
                          nameDepartment = snapshot.personModel![0].state;
                          genero = snapshot.personModel![0].nameGender;
                          idGenero = snapshot.personModel![0].gender!;
                          fechaNacimiento = _controllers[4].text;

                          return Column(
                            children: [
                              Container(
                                height: height * 0.2,
                                child: LayoutBuilder(
                                  builder: (context, constraints) {
                                    double innerHeight = 300;
                                    double innerWidth = constraints.maxWidth;
                                    return Stack(
                                      // fit: StackFit.expand,
                                      children: [
                                        Positioned(
                                          bottom: 110,
                                          left: 10,
                                          right: 60,
                                          child: Container(
                                            height: innerHeight * 0.4,
                                            width: innerWidth * 0.2,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(30),
                                              color: Colors.white,
                                            ),
                                            child: Center(
                                              child: Text(
                                                snapshot
                                                    .personModel![0].userName!,
                                                style: TextStyle(
                                                  color: reserveColors
                                                      .darkTextBlue,
                                                  fontFamily: 'Nunito',
                                                  fontSize: 18,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                          top: 0,
                                          left: 0,
                                          right: 0,
                                          child: Center(
                                            child: Container(
                                              margin: EdgeInsets.fromLTRB(
                                                100,
                                                20,
                                                130,
                                                0,
                                              ),
                                              child: (UserImage(
                                                snapshot.personModel![0].photo,
                                                onFileChanged: (imageUrl) {
                                                  setState(() {
                                                    this.imageUrl = imageUrl;
                                                  });
                                                },
                                              )),
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ),
                              Container(
                                height: height * 0.9,
                                width: width,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 10, horizontal: 20),
                                  child: Column(
                                    children: [
                                      Center(
                                        child: Text(
                                          'Nombre ',
                                          style: TextStyle(
                                              color: reserveColors.leterPurple,
                                              fontWeight: FontWeight.w100,
                                              fontSize: 14),
                                        ),
                                      ),
                                      TextfieldWithe(
                                          controler: _controllers[0],
                                          tipo: TextInputType.text,
                                          initial: snapshot
                                              .personModel![0].userName!,
                                          editable: false,
                                          validation: true),
                                      SpaceH20(),
                                      Center(
                                        child: Text(
                                          'Identificación',
                                          style: TextStyle(
                                            color: reserveColors.leterPurple,
                                            fontWeight: FontWeight.w100,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                      TextfieldWithe(
                                          controler: _controllers[1],
                                          tipo: TextInputType.number,
                                          editable: true,
                                          validation: true),
                                      SpaceH20(),
                                      Center(
                                        child: Text(
                                          'Telefono',
                                          style: TextStyle(
                                            color: reserveColors.leterPurple,
                                            fontWeight: FontWeight.w100,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                      TextfieldWithe(
                                        controler: _controllers[5],
                                        tipo: TextInputType.number,
                                        editable: true,
                                        validation: true,
                                      ),
                                      SpaceH20(),
                                      Center(
                                        child: Text(
                                          'Dirección',
                                          style: TextStyle(
                                            color: reserveColors.leterPurple,
                                            fontWeight: FontWeight.w100,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                      TextfieldWithe(
                                        controler: _controllers[2],
                                        editable: false,
                                        validation: true,
                                      ),
                                      SpaceH20(),
                                      Center(
                                        child: Text(
                                          'Genero',
                                          style: TextStyle(
                                            color: reserveColors.leterPurple,
                                            fontWeight: FontWeight.w100,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        child:
                                            FutureBuilder<List<GenderModel>?>(
                                          future: ListarGeneroProvider()
                                              .getGenero(),
                                          builder: (context, snapshot) {
                                            return DropdownButtonFormField(
                                              hint: Align(
                                                  alignment: Alignment.center),
                                              decoration:
                                                  buildInputDecoration(genero!),
                                              validator: (value) {
                                                if (value == null) {
                                                  return 'Por favor seleccion su genero';
                                                }

                                                return null;
                                              },
                                              value: seleccion,
                                              onChanged: (int? newValue) {
                                                setState(() {
                                                  seleccion = newValue!;
                                                  idGenero = seleccion!;
                                                });
                                              },
                                              items: data.map(
                                                (e) {
                                                  return DropdownMenuItem(
                                                    child: new Text(e.name!),
                                                    value: e.id,
                                                  );
                                                },
                                              ).toList(),
                                            );
                                          },
                                        ),
                                      ),
                                      SpaceH20(),
                                      Center(
                                        child: Text(
                                          'País',
                                          style: TextStyle(
                                            color: reserveColors.leterPurple,
                                            fontWeight: FontWeight.w100,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        child:
                                            FutureBuilder<List<CountryModel>?>(
                                          future: UbicationProvider()
                                              .getUbication(),
                                          builder: (context, snapshot) {
                                            return DropdownButtonFormField(
                                              decoration: buildInputDecoration(
                                                  nameCountry!),
                                              onChanged:
                                                  (String? newValue) async {
                                                visibilityDepart
                                                    // ignore: unnecessary_statements
                                                    ? null
                                                    : _changed(true, "depar");

                                                setState(
                                                  () {
                                                    String auxString =
                                                        newValue!;
                                                    String aux =
                                                        newValue.replaceAll(
                                                      new RegExp(r'[^0-9]'),
                                                      '',
                                                    );

                                                    int aInt = int.parse(aux);
                                                    idPais = aInt;

                                                    String newString =
                                                        auxString.replaceAll(
                                                      RegExp(r'[0-9]'),
                                                      '',
                                                    );

                                                    namePais = newString;
                                                  },
                                                );
                                              },
                                              items: paises.map(
                                                (i) {
                                                  return DropdownMenuItem(
                                                    child:
                                                        new Text(i.nameCountry),
                                                    value:
                                                        '${i.nameCountry}${i.idPais}',
                                                  );
                                                },
                                              ).toList(),
                                            );
                                          },
                                        ),
                                      ),
                                      visibilityDepart
                                          ? Container(
                                              margin: EdgeInsets.symmetric(
                                                  vertical: 3, horizontal: 25),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: <Widget>[
                                                  FutureBuilder<
                                                      List<StateModel>?>(
                                                    future: StateProvider()
                                                        .getState(idPais!),
                                                    builder:
                                                        (context, snapshot) {
                                                      print(snapshot.data);
                                                      if (snapshot.data ==
                                                          null) {
                                                        return Container(
                                                          alignment: Alignment
                                                              .topCenter,
                                                          margin:
                                                              EdgeInsets.all(
                                                                  20),
                                                          child:
                                                              LinearProgressIndicator(
                                                            value: 0.7,
                                                            backgroundColor:
                                                                reserveColors
                                                                    .grayborder,
                                                            color: reserveColors
                                                                .darkTextBlue,
                                                          ),
                                                        );
                                                      }
                                                      return DropdownButtonFormField(
                                                        decoration:
                                                            buildInputDecoration(
                                                                "Departamento"),
                                                        validator: (value) {
                                                          if (value == null) {
                                                            return 'Por favor seleccine el Departamento';
                                                          }
                                                          return null;
                                                        },
                                                        onChanged: (String?
                                                            newValue) async {
                                                          visibilityCitys
                                                              // ignore: unnecessary_statements
                                                              ? null
                                                              : _changed(
                                                                  true, "city");
                                                          setState(
                                                            () {
                                                              String auxString =
                                                                  newValue!;
                                                              String aux = newValue
                                                                  .replaceAll(
                                                                      new RegExp(
                                                                          r'[^0-9]'),
                                                                      '');

                                                              int aInt =
                                                                  int.parse(
                                                                      aux);

                                                              String newString =
                                                                  auxString.replaceAll(
                                                                      RegExp(
                                                                          r'[0-9]'),
                                                                      '');

                                                              nameStates =
                                                                  newString;
                                                              idState = aInt;
                                                            },
                                                          );
                                                        },
                                                        items:
                                                            snapshot.data!.map(
                                                          (i) {
                                                            return DropdownMenuItem(
                                                              child: new Text(
                                                                  i.nameState),
                                                              value:
                                                                  '${i.nameState}${i.id}',
                                                            );
                                                          },
                                                        ).toList(),
                                                      );
                                                    },
                                                  ),
                                                ],
                                              ),
                                            )
                                          : new Container(),
                                      visibilityCitys
                                          ? Container(
                                              margin: EdgeInsets.symmetric(
                                                  vertical: 3, horizontal: 25),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: <Widget>[
                                                  FutureBuilder<
                                                      List<CityModel>?>(
                                                    future: CitiesProvider()
                                                        .getCities(idPais!),
                                                    builder:
                                                        (context, snapshot) {
                                                      if (snapshot.data ==
                                                          null) {
                                                        return Container(
                                                          alignment: Alignment
                                                              .topCenter,
                                                          margin:
                                                              EdgeInsets.all(
                                                                  20),
                                                          child:
                                                              LinearProgressIndicator(
                                                            value: 0.7,
                                                            backgroundColor:
                                                                reserveColors
                                                                    .grayborder,
                                                            color: reserveColors
                                                                .darkTextBlue,
                                                          ),
                                                        );
                                                      }
                                                      return DropdownButtonFormField(
                                                        hint: Align(
                                                            alignment: Alignment
                                                                .center),
                                                        decoration:
                                                            buildInputDecoration(
                                                                "ciudad"),
                                                        validator: (value) {
                                                          if (value == null) {
                                                            return 'Por favor seleccine la ciudad ';
                                                          }
                                                          return null;
                                                        },
                                                        onChanged:
                                                            (String? newValue) {
                                                          setState(
                                                            () {
                                                              String auxString =
                                                                  newValue!;
                                                              String aux =
                                                                  newValue
                                                                      .replaceAll(
                                                                new RegExp(
                                                                    r'[^0-9]'),
                                                                '',
                                                              );

                                                              int aInt =
                                                                  int.parse(
                                                                      aux);

                                                              String newString =
                                                                  auxString
                                                                      .replaceAll(
                                                                RegExp(
                                                                    r'[0-9]'),
                                                                '',
                                                              );

                                                              nameCities =
                                                                  newString;
                                                              idCity = aInt;
                                                            },
                                                          );
                                                        },
                                                        items:
                                                            snapshot.data!.map(
                                                          (i) {
                                                            return DropdownMenuItem(
                                                              child: new Text(
                                                                  i.nameCity),
                                                              value:
                                                                  '${i.nameCity}${i.idCity}',
                                                            );
                                                          },
                                                        ).toList(),
                                                      );
                                                    },
                                                  ),
                                                ],
                                              ),
                                            )
                                          : new Container(),
                                      SpaceH20(),
                                      Center(
                                        child: Text(
                                          'Cumpleaños',
                                          style: TextStyle(
                                              color: reserveColors.leterPurple,
                                              fontWeight: FontWeight.w100,
                                              fontSize: 14),
                                        ),
                                      ),
                                      Container(
                                        child: TextFormField(
                                          textAlign: TextAlign.center,
                                          style: (TextStyle(
                                            color: reserveColors.grayleter,
                                            fontWeight: FontWeight.w400,
                                          )),
                                          // keyboardType: TextInputType.datetime,
                                          showCursor: false,
                                          readOnly: true,

                                          controller: _controllers[4],

                                          decoration: InputDecoration(
                                            prefixIcon: IconButton(
                                              icon: Icon(
                                                Icons.calendar_today,
                                                color:
                                                    reserveColors.darkTextBlue,
                                              ),
                                              onPressed: () => Utils.showSheet(
                                                context,
                                                child: buildDatePicker(),
                                                onClicked: () {
                                                  fechaNacimiento = DateFormat(
                                                          'yyyy/MM/dd')
                                                      .format(_selectedDate);
                                                  Utils.showSnackBar(context,
                                                      'Seleccionaste "$fechaNacimiento"');
                                                  Navigator.pop(context);
                                                },
                                              ),
                                            ),

                                            contentPadding: EdgeInsets.fromLTRB(
                                              20.0,
                                              10.0,
                                              0,
                                              10.0,
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(15.0),
                                              borderSide: BorderSide(
                                                color: reserveColors.fontGray,
                                                width: 3.0,
                                              ),
                                            ),

                                            fillColor: reserveColors.fontGray,
                                            //   prefixIcon: Image.asset('images/icon_email.png'),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(15.0),
                                              borderSide: BorderSide(
                                                color: reserveColors.fontGray,
                                                width: 3.0,
                                              ),
                                            ),
                                          ),
                                          onChanged: (value) {
                                            value = fechaNacimiento!;
                                            _controllers[4].text =
                                                fechaNacimiento!;
                                          },
                                          validator: (value) {
                                            if (value == null) {
                                              return 'Por favor ingrese su fecha de nacimiento';
                                            }

                                            return null;
                                          },
                                        ),
                                      ),
                                      SpaceH20(),
                                      Center(
                                        child: load
                                            ? CircularProgressIndicator(
                                                color: reserveColors
                                                    .buttonBlueOscure,
                                              )
                                            : EditButton(
                                                btnText: load == false
                                                    ? const Text(
                                                        'Actualizar',
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: TextStyle(
                                                          color: Colors.black,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 18,
                                                          fontFamily: 'Roboto',
                                                        ),
                                                      )
                                                    : Center(
                                                        child:
                                                            CircularProgressIndicator(),
                                                      ),
                                                onPressed: () {
                                                  setState(
                                                    () {
                                                      load = true;
                                                    },
                                                  );
                                                  print(
                                                      "'''''''''''''''''''''''");
                                                  print(imageUrl);
                                                  //                                    if ( idPais
                                                  // == null) {
                                                  //                                     idPais
                                                  // = nameCountry;
                                                  //                                      idCity
                                                  // = nameDepartment;
                                                  //                                    idState

                                                  // = nameCity;
                                                  //                                   }

                                                  setUserUpdate(
                                                    _controllers[0].text,
                                                    seleccion,
                                                    _controllers[1].text,
                                                    _controllers[2].text,
                                                    imageUrl,
                                                    fechaNacimiento,
                                                    namePais,
                                                    nameCities,
                                                    nameStates,
                                                  );
                                                },
                                              ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            ],
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          );
  }

  InputDecoration buildInputDecoration(String intex) => InputDecoration(
        hintText: intex,
        filled: true,
        contentPadding: EdgeInsets.fromLTRB(20.0, 10.0, 0, 10.0),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide(
            color: reserveColors.fontGray,
            width: 3.0,
          ),
        ),

        fillColor: reserveColors.fontGray,
        //   prefixIcon: Image.asset('images/icon_email.png'),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide(
            color: reserveColors.fontGray,
            width: 3.0,
          ),
        ),
      );
  Widget buildDatePicker() => SizedBox(
        height: 180,
        child: CupertinoDatePicker(
          minimumYear: 1900,
          // locale: DATETIME_PICKER_LOCALE_DEFAULT,

          maximumYear: DateTime.now().year,
          initialDateTime: _selectedDate,
          mode: CupertinoDatePickerMode.date,
          onDateTimeChanged: (dateTime) {
            _selectedDate = dateTime;
            setState(() => this._selectedDate = dateTime);
            fechaNacimiento =
                DateFormat("yyyy-MM-dd hh:mm:ss").format(_selectedDate);
          },
        ),
      );
}
