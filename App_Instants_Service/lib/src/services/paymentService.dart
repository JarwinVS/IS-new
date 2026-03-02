import 'package:instant_service/src/utilities/constant.dart';

import 'package:dio/dio.dart';
import 'package:instant_service/src/models/paymentsModel.dart';

class HistoryPrymentsServicio {
  HistoryPrymentsServicio._internal();
  static HistoryPrymentsServicio _instance =
      HistoryPrymentsServicio._internal();
  static HistoryPrymentsServicio get instance => _instance;
  final Dio _dio = Dio(
    BaseOptions(baseUrl: Utilities.urlApi),
  );
  /*
   This is an asynchronous type method that receives as a parameter the token, 
   and through a get method, it communicates with the API, and it returns a list of objects,
   these objects are categories list of services
    */

  Future<List<PaymentModel>?> getHistoyPayment(String token, int idUser) async {
    var response = await this._dio.get(
          "/Payment/getPayments/$idUser",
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

    PaymentModel x = new PaymentModel();
    if (response.statusCode == 200) {
      if (response.data == "no hay datos para mostrar") {
        return null;
      } else {
        List<PaymentModel> aux = [];
        // List data = jsonDecode(response.data);

        for (var i = 0; i < response.data.length; i++) {
          PaymentModel stData = new PaymentModel();
          stData = x.fromJson(response.data[i]);
          aux.add(stData);
        }
        print(aux);
        return aux;
      }
    } else {
      throw Exception('Failed to load categoria');
    }
  }
}
