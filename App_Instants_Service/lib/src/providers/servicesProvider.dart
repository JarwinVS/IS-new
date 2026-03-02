import 'package:flutter/cupertino.dart';
import 'package:instant_service/src/models/serviceUserModel.dart';
import 'package:instant_service/src/models/serviceModel.dart';
import 'package:instant_service/src/models/sessionModel.dart';
import 'package:instant_service/src/models/typeService_model.dart';
import 'package:instant_service/src/services/serviceService.dart';
import 'package:instant_service/src/services/typeService.dart';

class ServiceProvider extends ChangeNotifier {
  List<ServiceModel>? listService;
  List<ServiceUserModel>? listServices;
  List<ServiceUserModel>? listServicesAux;
  List<ServiceUserModel>? service;
  List<TypeService>? listTypeService;

  //function that receives as a parameter the token saved in the user session, and returns
// the list of objets "ServiceModel" of service.
  Session session = new Session();
  Future getListService() async {
    // ignore: await_only_futures
    await session.getSession();
    listService = await ServicesService.instance
        .getService(session.tokens, session.idUser!);
    notifyListeners();
  }

  //function that receives as a parameter the token saved in the user session, the idCategory of service and returns
// the list of objets "ServiceUserModel" of service.

  Future getListServiceCategory(int idCategory) async {
    // ignore: await_only_futures
    await session.getSession();
    listServices = await ServicesService.instance
        .getServiceCategory(session.tokens, idCategory, session.idUser!);

    listServicesAux = listServices;
    print("-----------");
    print(listServices);
    print(listServicesAux);

    notifyListeners();
  }

  //function that receives as a parameter the token saved in the user session, the idService and returns
// the list of objets "ServiceUserModel" with information service.

  Future getInfoService(int idService) async {
    // ignore: await_only_futures
    await session.getSession();
    service = await ServicesService.instance
        .getInfoService(session.tokens, idService);

    notifyListeners();
  }

  //function that receives as a parameter the token saved in the user session, the idCategory of service and returns
// the list of objets "TypeService" with categ.

  Future getListTypeService(int idCategory) async {
    listTypeService =
        await ListarTipoServicioService.instance.getTipoServicio(idCategory);
    notifyListeners();
  }

  void searchLocal(String text) {
    print("Entrando search");

    print(listServices);
    if (text.length == 0) {
      print("Entrando search1");

      listServices = listServicesAux;
    } else {
      listServices = listServicesAux!.where((stage) {
        var stageTitle = stage.serviceName!.toLowerCase();
        print(stageTitle);

        return stageTitle.contains(text);
      }).toList();
    }
    notifyListeners();
  }
}
