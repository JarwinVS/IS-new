import 'package:instant_service/src/utilities/constant.dart';

import 'package:dio/dio.dart';
import 'package:instant_service/src/models/notificationsModel.dart';

class ListarNotificationsServicio {
  ListarNotificationsServicio._internal();
  static ListarNotificationsServicio _instance =
      ListarNotificationsServicio._internal();
  static ListarNotificationsServicio get instance => _instance;
  final Dio _dio = Dio(
    BaseOptions(baseUrl: Utilities.urlApi),
  );
  /*
   This is an asynchronous type method that receives as a parameter the token, 
   and through a get method, it communicates with the API, and it returns a list of objects,
   these objects are categories list of services
    */

  Future<List<NotificationModel>> getNotificationsServicio(
      String token, int idUSer) async {
    var response = await this._dio.get(
          "/notification/historyNotification/$idUSer",
          options: Options(
            followRedirects: false,
            // will not throw errors
            validateStatus: (status) => true,
            headers: <String, String>{
              'Content-Type': 'application/json; charset=UTF-8',
              'Authorization': 'Bearer $token',
            },
          ),
        );
    print(response.data);
    print(idUSer);
    NotificationModel x = new NotificationModel();
    if (response.statusCode == 200) {
      List<NotificationModel> aux = [];
      // List data = jsonDecode(response.data);

      for (var i = 0; i < response.data.length; i++) {
        NotificationModel stData = new NotificationModel();
        stData = x.fromJson(response.data[i]);
        aux.add(stData);
      }
      return aux;
    } else {
      throw Exception('Failed to load notificationss');
    }
  }
}
