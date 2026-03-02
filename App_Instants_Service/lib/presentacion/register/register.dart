import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:instant_service/presentacion/login/login.dart';
import 'package:instant_service/presentacion/register/validation.dart';
import 'package:instant_service/presentacion/register/widgets/textformfield.dart';
import 'package:instant_service/presentacion/register/widgets/user_image.dart';
import 'package:instant_service/presentacion/themes/theme.dart';
import 'package:instant_service/src/api/resgiter.dart';
import 'package:instant_service/src/models/countryModel.dart';
import 'package:instant_service/src/models/genderModel.dart';
import 'package:instant_service/src/models/stateModel.dart';
import 'package:instant_service/src/models/typeDocumentModel.dart';
import 'package:instant_service/src/services/citiesServicer.dart';
import 'package:instant_service/src/services/genderService.dart';
import 'package:instant_service/src/services/stateProvider.dart';
import 'package:instant_service/src/services/typeDocumentService.dart';
import 'package:instant_service/src/services/ubitacionProvider.dart';
import 'package:instant_service/src/utilities/constant.dart';
import 'package:instant_service/util/calendarUtil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../src/models/cityModel.dart';
import '../../src/models/userTypeModel.dart';
import '../../src/services/typeUserService.dart';

class Register extends StatefulWidget {
  @override
  _Register createState() => _Register();
}

class _Register extends State<Register> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<User>(
      create: (context) => User(),
      child: Regis(),
    );
  }
}

class Regis extends StatefulWidget {
  @override
  _Regist createState() => _Regist();
}

class _Regist extends State<Regis> {
  bool load = false;
  // DateTime _selectedDate = DateTime.now();
  String textError = "";

  DateTime _selectedDate =
      DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);

  final TextEditingController _nombrecontroller = TextEditingController();
  final TextEditingController _birthayController = TextEditingController();
  final TextEditingController _numerodocumentocontroller =
      TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _adressController = TextEditingController();
  String fechaNacimiento = "Fecha de Nacimiento";

  bool showSpinner = false;
  String? email;
  String? password;
  int? idGenero;
  final listarGeneroprovider = ListarGeneroProvider();
  final listarGenero = GenderModel();
  List<GenderModel> data = <GenderModel>[];
  //genero
  int? seleccion;
  //tipo de documento
  int? seleccion2;
  //tipo de usuario
  int? seleccionType;
  int? idPais;
  int? idCity;
  int? idState;
  String? namePais;
  String? nameCities;
  String? nameStates;

  final listarDocumentoprovider = ListarDocumentoProvider();
  final listarTypeUserProvider = TypeUserService();

  final listarPais = UbicationProvider();
  final listarDepartamento = StateProvider();

  final listarCiudades = CitiesProvider();

  final _formKey = GlobalKey<FormState>();
//  final listarDocumento = TypeDocument();
  List<TypeDocument> date = <TypeDocument>[];
  List<TypeUser> types = <TypeUser>[];
//lista que guarda los paises
  List<CountryModel> paises = <CountryModel>[];
  List<StateModel> _departamentos = <StateModel>[];
  CountryModel? pais;
  bool visibilityDepart = false;
  bool visibilityCitys = false;
  String imageUrl = '';
  //Metodo para hacer visible el container de departamente y ciudad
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
    super.initState();
    //Llenar las listas
    listarGeneroprovider.getGenero().then((value) {
      setState(() {
        data.addAll(value!);
      });
    });
    listarDocumentoprovider.getDocumento().then((values) {
      setState(() {
        date.addAll(values!);
      });
    });
    listarTypeUserProvider.getTypeUser().then((valuees) {
      setState(() {
        types.addAll(valuees!);
      });
    });

    listarPais.getUbication().then((valuess) {
      setState(() {
        paises.addAll(valuess!);
      });
    });
    // listarDepartamento.getState(idPais!).then((valuessss) {
    //   setState(() {
    //     _departamentos.addAll(valuessss!);
    //   });
    // });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 2,
        child: SafeArea(
          child: (Scaffold(
            body: Center(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 30, 10, 10),
                        child: Text(
                          'Registrate y mejora la administración de tus servicios, de paso hazte publicidad!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: reserveColors.darkTextBlue,
                              fontWeight: FontWeight.w600,
                              fontSize: 20),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(40, 10, 40, 40),
                        child: Text(
                          'Su usuario será el número de telefono que registre',
                          style: TextStyle(
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w400,
                              fontSize: 14),
                        ),
                      ),
                      texformfieldWidget(
                        email ?? "",
                        TextInputType.name,
                        _nombrecontroller,
                        'Nombre',
                        50,
                      ),
                      Container(
                        padding: EdgeInsets.fromLTRB(0, 0, 0, 15),
                        margin: EdgeInsets.symmetric(
                          vertical: 0,
                          horizontal: 25,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            FutureBuilder<List<TypeDocument>?>(
                              future: ListarDocumentoProvider().getDocumento(),
                              builder: (context, snapshot) {
                                return DropdownButtonFormField(
                                  decoration: buildInputDecoration(
                                    "Tipo de documento ",
                                  ),
                                  validator: (value) {
                                    if (value == null) {
                                      return 'Por favor seleccine el tipo de documento';
                                    }
                                    return null;
                                  },
                                  value: seleccion2,
                                  onChanged: (int? newValue) {
                                    setState(
                                      () {
                                        seleccion2 = newValue;
                                      },
                                    );
                                  },
                                  items: date.map(
                                    (i) {
                                      return DropdownMenuItem(
                                        child: new Text(i.name!),
                                        value: i.id,
                                      );
                                    },
                                  ).toList(),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      texformfieldWidget(
                          email ?? "",
                          TextInputType.number,
                          _numerodocumentocontroller,
                          'Número de documento ',
                          15),
                      Container(
                        padding: EdgeInsets.fromLTRB(0, 0, 0, 15),
                        margin:
                            EdgeInsets.symmetric(vertical: 0, horizontal: 25),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            FutureBuilder<List<GenderModel>?>(
                              future: ListarGeneroProvider().getGenero(),
                              builder: (context, snapshot) {
                                return DropdownButtonFormField(
                                  decoration: buildInputDecoration('Genero'),
                                  validator: (value) {
                                    if (value == null) {
                                      return 'Por favor seleccione su género';
                                    }
                                    return null;
                                  },
                                  value: seleccion,
                                  onChanged: (int? newValue) {
                                    setState(
                                      () {
                                        seleccion = newValue;
                                      },
                                    );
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
                          ],
                        ),
                      ),
                      texformfieldWidget(
                        email ?? "",
                        TextInputType.phone,
                        _phoneController,
                        'Teléfono ',
                        10,
                      ),
                      Container(
                        padding: EdgeInsets.fromLTRB(0, 0, 0, 30),
                        margin:
                            EdgeInsets.symmetric(vertical: 0, horizontal: 25),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            FutureBuilder<List<CountryModel>?>(
                              future: UbicationProvider().getUbication(),
                              builder: (context, snapshot) {
                                if (snapshot.data == null) {
                                  return Container(
                                    alignment: Alignment.topCenter,
                                    margin: EdgeInsets.all(20),
                                    child: LinearProgressIndicator(
                                        value: 0.7,
                                        backgroundColor:
                                            reserveColors.grayborder,
                                        color: reserveColors.darkTextBlue),
                                  );
                                }
                                return DropdownButtonFormField(
                                  decoration: buildInputDecoration(
                                      'Seleccione el País'),
                                  validator: (value) {
                                    if (value == null) {
                                      return 'Por favor seleccine el País';
                                    }
                                    return null;
                                  },
                                  onChanged: (String? newValue) async {
                                    visibilityDepart
                                        // ignore: unnecessary_statements
                                        ? null
                                        : _changed(true, "depar");

                                    setState(
                                      () {
                                        //Metodo para extraer el id y el nombre que capturo en el value

                                        String auxString = newValue!;
                                        String aux = newValue.replaceAll(
                                            new RegExp(r'[^0-9]'), '');

                                        int aInt = int.parse(aux);
                                        idPais = aInt;

                                        String newString = auxString.replaceAll(
                                            RegExp(r'[0-9]'), '');

                                        namePais = newString;
                                      },
                                    );
                                  },
                                  items: paises.map(
                                    (i) {
                                      return DropdownMenuItem(
                                        child: new Text(i.nameCountry),
                                        value: '${i.nameCountry}${i.idPais}',
                                      );
                                    },
                                  ).toList(),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      visibilityDepart
                          ? Container(
                              padding: EdgeInsets.fromLTRB(
                                0,
                                0,
                                0,
                                30,
                              ),
                              margin: EdgeInsets.symmetric(
                                vertical: 0,
                                horizontal: 25,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  FutureBuilder<List<StateModel>?>(
                                    future: StateProvider().getState(idPais!),
                                    builder: (context, snapshot) {
                                      if (snapshot.data == null) {
                                        return Container(
                                          alignment: Alignment.topCenter,
                                          //margin: EdgeInsets.all(20),
                                          child: LinearProgressIndicator(
                                            value: 0.7,
                                            backgroundColor:
                                                reserveColors.grayborder,
                                            color: reserveColors.darkTextBlue,
                                          ),
                                        );
                                      }
                                      return DropdownButtonFormField(
                                        decoration: buildInputDecoration(
                                          'Seleccione el Departamento',
                                        ),
                                        validator: (value) {
                                          if (value == null) {
                                            return 'Por favor seleccine el Departamento';
                                          }
                                          return null;
                                        },
                                        onChanged: (String? newValue) async {
                                          //llama al metodo que da visibilidad a los otros dos containers
                                          visibilityCitys
                                              // ignore: unnecessary_statements
                                              ? null
                                              : _changed(true, "city");
                                          setState(
                                            () {
                                              //Metodo para extraer el id y el nombre que capturo en el value
                                              String auxString = newValue!;
                                              String aux = newValue.replaceAll(
                                                new RegExp(r'[^0-9]'),
                                                '',
                                              );
                                              int aInt = int.parse(aux);
                                              String newString =
                                                  auxString.replaceAll(
                                                RegExp(r'[0-9]'),
                                                '',
                                              );

                                              nameStates = newString;
                                              idState = aInt;
                                            },
                                          );
                                        },
                                        items: snapshot.data!.map(
                                          (i) {
                                            return DropdownMenuItem(
                                              child: new Text(i.nameState),
                                              value: '${i.nameState}${i.id}',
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
                              padding: EdgeInsets.fromLTRB(0, 0, 0, 10),
                              margin: EdgeInsets.symmetric(
                                  vertical: 0, horizontal: 25),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  FutureBuilder<List<CityModel>?>(
                                    future:
                                        CitiesProvider().getCities(idState!),
                                    builder: (context, snapshot) {
                                      if (snapshot.data == null) {
                                        return Container(
                                          alignment: Alignment.topCenter,
                                          margin: EdgeInsets.all(10),
                                          child: LinearProgressIndicator(
                                              value: 0.7,
                                              backgroundColor:
                                                  reserveColors.grayborder,
                                              color:
                                                  reserveColors.darkTextBlue),
                                        );
                                      }
                                      return DropdownButtonFormField(
                                        decoration: buildInputDecoration(
                                          'Seleccione la ciudad',
                                        ),
                                        validator: (value) {
                                          if (value == null) {
                                            return 'Por favor seleccine la ciudad ';
                                          }
                                          return null;
                                        },
                                        onChanged: (String? newValue) {
                                          setState(
                                            () {
                                              String auxString = newValue!;
                                              String aux = newValue.replaceAll(
                                                  new RegExp(r'[^0-9]'), '');

                                              int aInt = int.parse(aux);

                                              String newString =
                                                  auxString.replaceAll(
                                                      RegExp(r'[0-9]'), '');

                                              nameCities = newString;
                                              idCity = aInt;
                                            },
                                          );
                                        },
                                        items: snapshot.data!.map(
                                          (i) {
                                            return DropdownMenuItem(
                                              child: new Text(i.nameCity),
                                              value: '${i.nameCity}${i.idCity}',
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
                      texformfieldWidget(
                        email ?? "",
                        TextInputType.streetAddress,
                        _adressController,
                        'Direccion ',
                        50,
                      ),
                      Container(
                        padding: EdgeInsets.fromLTRB(0, 0, 0, 30),
                        margin:
                            EdgeInsets.symmetric(vertical: 0, horizontal: 25),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            FutureBuilder<List<TypeUser>?>(
                              future: TypeUserService().getTypeUser(),
                              builder: (context, snapshot) {
                                return DropdownButtonFormField(
                                  decoration: buildInputDecoration(
                                      'Asesor de registro'),
                                  validator: (value) {
                                    if (value == null) {
                                      return 'Por favor seleccione el tipo de usuario';
                                    }
                                    return null;
                                  },
                                  value: seleccionType,
                                  onChanged: (int? newValue) {
                                    setState(
                                      () {
                                        seleccionType = newValue;
                                      },
                                    );
                                  },
                                  items: types.map(
                                    (i) {
                                      return DropdownMenuItem(
                                        child: new Text(i.name!),
                                        value: i.id,
                                      );
                                    },
                                  ).toList(),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      Container(
                        height: 80,
                        //padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
                        margin:
                            EdgeInsets.symmetric(vertical: 0, horizontal: 25),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            TextFormField(
                              textAlign: TextAlign.left,
                              style: (TextStyle(
                                  color: reserveColors.grayleter,
                                  fontWeight: FontWeight.w500)),
                              // keyboardType: TextInputType.datetime,
                              showCursor: false,
                              readOnly: true,

                              controller: _birthayController,

                              decoration: InputDecoration(
                                prefixIcon: IconButton(
                                  icon: Icon(
                                    Icons.calendar_today,
                                    size: 45,
                                    color: reserveColors.darkTextBlue,
                                  ),
                                  onPressed: () => Utils.showSheet(
                                    context,
                                    child: buildDatePicker(),
                                    onClicked: () {
                                      fechaNacimiento = DateFormat('yyyy/MM/dd')
                                          .format(_selectedDate);
                                      Utils.showSnackBar(context,
                                          'Seleccionaste "$fechaNacimiento"');
                                      Navigator.pop(context);
                                    },
                                  ),
                                ),

                                contentPadding:
                                    const EdgeInsets.symmetric(vertical: 10.0),
                                hintText: fechaNacimiento,
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: reserveColors.darkTextBlue,
                                      width: 1.0),
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(20.0),
                                  ),
                                ),

                                fillColor: reserveColors.fontGray,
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
                              onChanged: (value) {
                                value = fechaNacimiento;
                              },
                              validator: (value) {
                                if (value == null) {
                                  return 'Por favor ingrese su fecha de nacimiento';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.fromLTRB(140, 20, 130, 0),
                        child: (UserImage(
                          "",
                          onFileChanged: (imageUrl) {
                            setState(
                              () {
                                this.imageUrl = imageUrl;
                              },
                            );
                          },
                        )),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 20,
                          left: 60,
                          right: 60,
                          bottom: 5,
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          child: SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: reserveColors.darkTextBlue,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              child: load == false
                                  ? const Text(
                                      'Registrarse',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                      ),
                                    )
                                  : Center(
                                      child: CircularProgressIndicator(),
                                    ),
                              onPressed: () async {
                                if (_formKey.currentState!.validate()) {
                                  if (imageUrl != '') {
                                    setState(
                                      () {
                                        load = true;
                                      },
                                    );
                                    await Provider.of<User>(context,
                                            listen: false)
                                        .register(
                                      _nombrecontroller.text,
                                      _numerodocumentocontroller.text,
                                      _phoneController.text,
                                      _adressController.text,
                                      imageUrl,
                                      fechaNacimiento,
                                      seleccion!,
                                      seleccion2!,
                                      namePais!,
                                      nameStates!,
                                      nameCities!,
                                      seleccionType!,
                                    )
                                        .then(
                                      (response) {
                                        setState(
                                          () {
                                            load = false;
                                          },
                                        );
                                        if (response == false) {
                                          textError =
                                              "Número de telefono ya esta registrado";
                                          Utilities.showAlertToast(
                                              context, reserveColors.red, 1);
                                        } else {
                                          Navigator.of(context).push(
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  ValidacionScreen(
                                                _phoneController.text,
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                    );
                                  } else {
                                    textError = "Seleccione una foto";
                                    Utilities.showAlertToast(
                                        context, reserveColors.red, 1);
                                  }
                                }
                              },
                            ),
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Ya tienes cuenta ?',
                            style: TextStyle(
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w400),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Login(),
                                ),
                              );
                            },
                            child: Text(
                              'Iniciar Sesión',
                              style: TextStyle(
                                color: Color(0xff14DAE2),
                              ),
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )),
        ),
      ),
    );
  }

  Widget buildDatePicker() => SizedBox(
        height: 300,
        child: CupertinoDatePicker(
          minimumYear: 1900,
          // locale: DATETIME_PICKER_LOCALE_DEFAULT,

          maximumYear: DateTime.now().year,
          initialDateTime: _selectedDate,
          mode: CupertinoDatePickerMode.date,
          onDateTimeChanged: (dateTime) {
            _selectedDate = dateTime;
            setState(() => this._selectedDate = dateTime);
            fechaNacimiento = DateFormat("yyyy-MM-dd").format(_selectedDate);
          },
        ),
      );

  InputDecoration buildInputDecoration(String intex) => InputDecoration(
        hintText: intex,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: reserveColors.darkTextBlue, width: 1.0),
          borderRadius: BorderRadius.all(
            Radius.circular(20.0),
          ),
        ),

        fillColor: reserveColors.fontGray,
        filled: true,
        //   prefixIcon: Image.asset('images/icon_email.png'),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xff114B5F), width: 1.0),
          borderRadius: BorderRadius.all(
            Radius.circular(20.0),
          ),
        ),
      );
}
