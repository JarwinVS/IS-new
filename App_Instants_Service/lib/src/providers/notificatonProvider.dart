import 'package:flutter/cupertino.dart';
import 'package:instant_service/src/models/notificationsModel.dart';
import 'package:instant_service/src/models/sessionModel.dart';
import 'package:instant_service/src/services/notificationsService.dart';

class NotificationProvider extends ChangeNotifier {
  List<NotificationModel>? listNotications;
  Session session = new Session();
//function that receives as a parameter the token saved in the user session and returns
// the list of services by category, which is stored in a list "listCategoryService"
  Future getListCategory() async {
    // ignore: await_only_futures
    await session.getSession();
    listNotications = await ListarNotificationsServicio.instance
        .getNotificationsServicio(session.tokens, session.idUser!);
    notifyListeners();
  }
}
