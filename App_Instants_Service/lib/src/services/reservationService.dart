import 'package:instant_service/src/models/ScheduleModel.dart';
import 'package:instant_service/src/models/reservaUser.dart';
import 'package:instant_service/src/models/reserveModel.dart';
import 'package:instant_service/src/models/responseApi.dart';
import 'package:instant_service/src/utilities/constant.dart';

import 'package:dio/dio.dart';
import 'package:instant_service/src/models/sessionModel.dart';

class ReserveService {
  ReserveService._internal();
  static ReserveService _instance = ReserveService._internal();
  static ReserveService get instance => _instance;
  Session session = new Session();
  final Dio _dio = Dio(
    BaseOptions(baseUrl: Utilities.urlApi),
  );
  Future<ResponseApi> postReserva(
      ReservaModel reserva, String token, int idPerson) async {
    ResponseApi responseApi = new ResponseApi();

    try {
      final response = await this._dio.post("/reservation/postReservation",
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json; charset=UTF-8',
            },
          ),
          data: {
            'ReservationDate': reserva.dateReservaton,
            'ReservationHour': reserva.hourReservation,
            'ReservationRegisterDate': reserva.regitrarionDateReservation,
            'idService': reserva.idServie,
            'Person_IdPerson': idPerson,
            'ReservationReasonCancellation': reserva.cancelationReservation,
            'reservationName': reserva.nameReservation,
            "reservationHome": reserva.domicileReservation,
            "timeHome": reserva.timeReservation,
            "phone": reserva.phone,
          });
      print(response.statusCode);
      print(reserva.dateReservaton);
      print(reserva.hourReservation);
      print(reserva.idServie);
      print(reserva.nameReservation);
      print(reserva.domicileReservation);
      print(reserva.timeReservation);
      print(reserva.phone);
      if (response.statusCode == 200) {
        responseApi.state = true;
      } else {
        responseApi.state = false;
        // responseApi.message = ResponseApi.fromJson( response.data.data);
      }
    } catch (e) {
      print("--------------");
      print(e);
    }
    return responseApi;
  }

  Future<List<SchuleModel>> getSchuleService(
      String token, int idService) async {
    print(idService);
    final response = await this._dio.get(
          "/reservation/getServiceHours/$idService",
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
          ),
        );

    // ServiceModel x = new ServiceModel();

    print("......................");
    print(response.data);
    print(response.statusCode);

    SchuleModel x = new SchuleModel();
    if (response.statusCode == 200) {
      List<SchuleModel> aux = [];
      // List data = jsonDecode(response.data);

      for (var i = 0; i < response.data.length; i++) {
        SchuleModel stData = new SchuleModel();
        stData = x.fromJson(response.data[i]);
        aux.add(stData);
      }
      return aux;
    } else {
      throw Exception('Failed to load hour dispose');
    }
  }

  Future<List<dynamic>?> getHoursDisposeService(
      String token, int idService, String fecha) async {
    final response = await this._dio.get(
          "/reservation/getServiceHourAviable/$idService/$fecha",
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
          ),
        );
    print(response.data);
    // ServiceModel x = new ServiceModel();
    if (response.statusCode == 200) {
      List<dynamic> aux = [];

      for (var i = 0; i < response.data.length; i++) {
        dynamic stData;
        stData = response.data[i];
        aux.add(stData);
      }
      return aux;
    } else if (response.statusCode == 500) {
      return null;
    } else {
      throw Exception('Failed to load hour dispose');
    }
  }

  Future<List<ReservaUserModel>> getListReservaUser(
      String token, int idUser, String fecha) async {
    final response = await this._dio.get(
          "/reservation/getReservationUser/$idUser/$fecha",
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
          ),
        );

    ReservaUserModel x = new ReservaUserModel();
    if (response.statusCode == 200) {
      List<ReservaUserModel> aux = [];
      // List data = jsonDecode(response.data);

      for (var i = 0; i < response.data.length; i++) {
        ReservaUserModel stData = new ReservaUserModel();
        stData = x.fromJson(response.data[i]);
        aux.add(stData);
      }

      return aux;
    } else {
      throw Exception('Failed to load hour dispose');
    }
  }

  Future<List<ReservaUserModel>> getListReservaUser2(
      String token, int idUser, String fecha) async {
    final response = await this._dio.get(
          "/reservation/getReservationUser2/$idUser/$fecha",
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
          ),
        );

    ReservaUserModel x = new ReservaUserModel();

    print(response.data);
    print(idUser);
    print(fecha);

    if (response.statusCode == 200) {
      List<ReservaUserModel> aux = [];
      // List data = jsonDecode(response.data);

      for (var i = 0; i < response.data.length; i++) {
        ReservaUserModel stData = new ReservaUserModel();
        stData = x.fromJson(response.data[i]);
        aux.add(stData);
      }
      print(aux);
      return aux;
    } else {
      throw Exception('Failed to load hour dispose');
    }
  }

  Future<List<ReservaModel>> getListInfoReserva(
      String token, int idReserva) async {
    final response = await this._dio.get(
          "/reservation/getReservation/$idReserva",
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
          ),
        );
    print("---------------------------");
    // ServiceModel x = new ServiceModel();
    print(response.data);
    print(response.statusCode);

    ReservaModel x = new ReservaModel();
    if (response.statusCode == 200) {
      List<ReservaModel> aux = [];
      // List data = jsonDecode(response.data);

      for (var i = 0; i < response.data.length; i++) {
        ReservaModel stData = new ReservaModel();
        stData = x.fromJson(response.data[i]);
        aux.add(stData);
      }
      print(aux);

      return aux;
    } else {
      throw Exception('Failed to load hour dispose');
    }
  }

  Future<bool> deleteReserve(String token, int idReserve) async {
    // ignore: await_only_futures

    final response = await this._dio.delete(
          "/reservation/deleteReservation/$idReserve",
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
          ),
        );

    if (response.statusCode == 200) {
      return true;
    } else
      return false;
  }

  Future<ResponseApi> confirmAssistanceReserve(
      String token, int idReserve) async {
    // ignore: await_only_futures

    final response = await this._dio.put(
          '/reservation/AssistedConfirmedReservation/$idReserve',
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
          ),
        );

    print(response.statusCode);
    print(response.data);
    ResponseApi mensaje = new ResponseApi();

    if (response.statusCode == 200) {
      mensaje.state = true;
      mensaje.message = response.data;
    } else
      mensaje.state = false;

    return mensaje;
  }

  Future<ResponseApi> absenceReserve(String token, int idReserve) async {
    // ignore: await_only_futures

    final response = await this._dio.put(
          "/reservation/UnassistedConfirmedReservation/$idReserve",
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
          ),
        );

    ResponseApi mensaje = new ResponseApi();

    if (response.statusCode == 200) {
      mensaje.state = true;
      mensaje.message = response.data;
    } else
      mensaje.state = false;

    return mensaje;
  }
}
