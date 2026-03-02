import 'package:flutter/cupertino.dart';
import 'package:instant_service/src/models/ScheduleModel.dart';
import 'package:instant_service/src/models/reservaUser.dart';
import 'package:instant_service/src/models/reserveModel.dart';
import 'package:instant_service/src/models/responseApi.dart';
import 'package:instant_service/src/models/sessionModel.dart';
import 'package:instant_service/src/services/reservationService.dart';

class ReservaProvider extends ChangeNotifier {
  Session _session = new Session();
  ResponseApi? responseApi;
  List<SchuleModel>? listSchule;
  List<dynamic>? listHourDispose;
  List<ReservaUserModel>? listReservas;
  List<ReservaUserModel>? listReservas2;
  List<ReservaModel>? infoReserva;
  bool? respuesta;
  ResponseApi? assist;

  //function that receives as a parameter the token, and idUser saved in session varibales
  // and a objet type "ReservaModel" and returns
// true o false, true if you insert and false if the transaction was not made.
  postReserva(ReservaModel reserva) async {
    // ignore: await_only_futures
    await _session.getSession();
    responseApi = await ReserveService.instance
        .postReserva(reserva, _session.tokens, _session.idUser!);
    notifyListeners();
  }

//function that receives as a parameter the token saved in the user session, and idService and returns
// the list of objets "SchuleModel" of service.
  Future getListSchedule(int idService) async {
    // ignore: await_only_futures
    await _session.getSession();
    listSchule = await ReserveService.instance
        .getSchuleService(_session.tokens, idService);
    notifyListeners();
  }

//function that receives as a parameter the token saved in the user session, date and idService and returns
// the list of dynamic "listHourDispose" of service in specific
  Future getListHourDispose(int idService, String fecha) async {
    // ignore: await_only_futures
    await _session.getSession();
    listHourDispose = await ReserveService.instance
        .getHoursDisposeService(_session.tokens, idService, fecha);
    notifyListeners();
  }

  //function that receives as a parameter the token and idUSer saved in the user session, date and returns
// the list of objets type "ReservaUserModel" of date in specific
  Future getListReserva(String fecha) async {
    // ignore: await_only_futures
    await _session.getSession();
    listReservas = await ReserveService.instance
        .getListReservaUser(_session.tokens, _session.idUser!, fecha);
    notifyListeners();
  }

  //function that receives as a parameter the token and idUSer saved in the user session, date and call service returns
// the list of objets type "ReservaUserModel" of date in specific

  Future getListReservaUser(String fecha) async {
    // ignore: await_only_futures
    await _session.getSession();
    listReservas2 = await ReserveService.instance
        .getListReservaUser2(_session.tokens, _session.idUser!, fecha);
    notifyListeners();
  }

  //function that receives as a parameter the token and idUSer saved in the user session, date and call service returns
// the list of objets type "ReservaUserModel" of date in specific

  Future getListReservaModel(int idReserva) async {
    // ignore: await_only_futures
    await _session.getSession();
    infoReserva = await ReserveService.instance
        .getListInfoReserva(_session.tokens, idReserva);
    notifyListeners();
  }

  //function that receives as a parameter the token and a int with idReserva, call service a delete and returns
// true o false, true if you insert and false if the transaction was not made.
  deleteService(int idReserva) async {
    // ignore: await_only_futures
    await _session.getSession();

    respuesta =
        await ReserveService.instance.deleteReserve(_session.tokens, idReserva);
    notifyListeners();
  }

  confirmatedReserve(int idReserva) async {
    // ignore: await_only_futures
    await _session.getSession();

    respuesta =
        await ReserveService.instance.deleteReserve(_session.tokens, idReserva);
    notifyListeners();
  }

  assitsReserve(int idReserva) async {
    // ignore: await_only_futures
    await _session.getSession();

    assist = await ReserveService.instance
        .confirmAssistanceReserve(_session.tokens, idReserva);
    notifyListeners();
  }

  notAssitsReserve(int idReserva) async {
    // ignore: await_only_futures
    await _session.getSession();

    assist = await ReserveService.instance
        .absenceReserve(_session.tokens, idReserva);
    notifyListeners();
  }
}
