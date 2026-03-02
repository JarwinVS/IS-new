import 'package:flutter/cupertino.dart';
import 'package:instant_service/src/models/calificationModel.dart';
import 'package:instant_service/src/models/informatioRerveDaysModel.dart';
import 'package:instant_service/src/models/responseApi.dart';
import 'package:instant_service/src/models/serviceUserModel.dart';
import 'package:instant_service/src/models/serviceModel.dart';
import 'package:instant_service/src/models/sessionModel.dart';
import 'package:instant_service/src/services/serviceUser.dart';

class ServiceUserProvider extends ChangeNotifier {
  List<ServiceUserModel>? listService;
  List<ServiceUserModel>? listServiceDispose;
  List<CalificationServiceModel>? lisCalification;
  InfoReservedaysModel? infoReserveService;
  Session _session = new Session();
  bool? respuesta;
  ResponseApi? responseApi;

  Future getListService() async {
    // ignore: await_only_futures
    await _session.getSession();
    listService = await ServicesUserService.instance.getService();

    notifyListeners();
  }

  Future getListServiceDispose() async {
    // ignore: await_only_futures
    await _session.getSession();
    listServiceDispose = await ServicesUserService.instance.getServiceDispose();

    notifyListeners();
  }

  postService(ServiceModel updateFarm) async {
    // ignore: await_only_futures
    await _session.getSession();
    responseApi = await ServicesUserService.instance
        .postService(updateFarm, _session.tokens, _session.idUser!);
    notifyListeners();
  }

  deleteService(int idService) async {
    // ignore: await_only_futures
    respuesta = await ServicesUserService.instance.deleteService(idService);
    notifyListeners();
  }

  setUserUpdate(ServiceModel updatService, int idService) async {
    // ignore: await_only_futures
    await _session.getSession();
    responseApi = await ServicesUserService.instance
        .putService(updatService, idService, _session.tokens);
    notifyListeners();
  }

  postCalificationService(CalificationServiceModel calification) async {
    // ignore: await_only_futures
    await _session.getSession();
    responseApi = await ServicesUserService.instance.postCalificationService(
        calification, _session.tokens, _session.idUser!);
    notifyListeners();
  }

  Future getCalificationService(int idService) async {
    // ignore: await_only_futures
    await _session.getSession();
    lisCalification =
        await ServicesUserService.instance.getCaification(idService);

    notifyListeners();
  }

  Future getInforReserveService(int idService) async {
    // ignore: await_only_futures
    await _session.getSession();
    infoReserveService = await ServicesUserService.instance
        .getInforReserve(_session.tokens, idService);

    notifyListeners();
  }
}
