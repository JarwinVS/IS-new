import 'package:flutter/cupertino.dart';
import 'package:instant_service/src/models/paymentsModel.dart';
import 'package:instant_service/src/models/sessionModel.dart';
import 'package:instant_service/src/services/paymentService.dart';

class PaymentProvider extends ChangeNotifier {
  List<PaymentModel>? historyPaymentService;
  Session session = new Session();
//function that receives as a parameter the token saved in the user session and returns
// the list of services by category, which is stored in a list "listCategoryService"
  Future getListCategory() async {
    // ignore: await_only_futures
    await session.getSession();
    historyPaymentService =
        await HistoryPrymentsServicio.instance.getHistoyPayment(
      session.tokens,
      session.idUser!,
    );
    notifyListeners();
  }
}
