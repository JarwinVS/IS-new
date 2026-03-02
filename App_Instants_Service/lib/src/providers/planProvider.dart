import 'package:flutter/cupertino.dart';
import 'package:instant_service/src/models/planModel.dart';
import 'package:instant_service/src/models/sessionModel.dart';
import 'package:instant_service/src/services/planService.dart';

class PlanProvider extends ChangeNotifier {
  List<PlanModel>? listPlan;
  Session session = new Session();
//function that receives as a parameter the tokensaved in the user session and returns
// the list of plans, which is stored in a list of objets "listPlan"
  Future getListPlan() async {
    print("entro al provier");
    // ignore: await_only_futures
    await session.getSession();
    listPlan = await ListarPlanService.instance.getPlan(session.tokens);
    notifyListeners();
  }
}
