import 'package:flutter/cupertino.dart';
import 'package:instant_service/src/models/newModel.dart';
import 'package:instant_service/src/models/sessionModel.dart';
import 'package:instant_service/src/models/responseApi.dart';
import 'package:instant_service/src/services/newService.dart';

class NewProvider extends ChangeNotifier {
  List<NewModel>? listNew;
  List<NewModel>? listNewUser;
  Session session = new Session();
  ResponseApi? responseApi;
  bool? respuesta;
//function that receives as a parameter the token and city saved in the user session and returns
// the list of services by category, which is stored in a list "listNew"
  Future getListNew() async {
    // ignore: await_only_futures
    await session.getSession();
    listNew =
        await NewService.instance.getNewsCities(session.tokens, session.city!);
    notifyListeners();
  }

  //function that receives as a parameter the token and a objet tupe news and returns
// true o false, true if you insert and false if the transaction was not made.

  postNew(NewModel news) async {
    // ignore: await_only_futures
    await session.getSession();
    responseApi = await NewService.instance.postNew(news, session.tokens);
    notifyListeners();
  }

//function that receives as a parameter the token and idUSer saved in the user session and returns
// the list of news of user, which is stored in a list "listNewUser"

  Future getListNewUser() async {
    // ignore: await_only_futures
    await session.getSession();
    listNewUser =
        await NewService.instance.getNewUser(session.tokens, session.idUser!);
    notifyListeners();
  }

  //function that receives as a parameter the token and a objet tupe news and returns
// true o false, true if you insert and false if the transaction was not made.

  putNew(NewModel news, int idNew) async {
    // ignore: await_only_futures
    await session.getSession();
    // print(session.tokens + "tokens y luego city en provider" + session.city);
    responseApi = await NewService.instance.putNew(news, session.tokens, idNew);
    notifyListeners();
  }

  //function that receives as a parameter the token and a int with idService a delete tupe news and returns
// true o false, true if you insert and false if the transaction was not made.
  deleteNew(int idNew) async {
    // ignore: await_only_futures
    await session.getSession();

    // ignore: await_only_futures
    respuesta = await NewService.instance.deleteNew(idNew, session.tokens);
    notifyListeners();
  }
}
