import 'package:flutter/cupertino.dart';
import 'package:instant_service/src/models/categoriaServicioModel.dart';
import 'package:instant_service/src/models/sessionModel.dart';
import 'package:instant_service/src/services/categoryService.dart';

class CategoryServiceProvider extends ChangeNotifier {
  List<CategoriaServicioModel>? listCategoryService;
  Session session = new Session();
//function that receives as a parameter the token saved in the user session and returns
// the list of services by category, which is stored in a list "listCategoryService"
  Future getListCategory() async {
    // ignore: await_only_futures
    await session.getSession();
    listCategoryService = await ListarCategoriaServicio.instance
        .getCategoriaServicioModel(session.tokens);
    notifyListeners();
  }
}
