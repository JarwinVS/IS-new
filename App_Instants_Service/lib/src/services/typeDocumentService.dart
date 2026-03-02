import 'package:instant_service/src/utilities/constant.dart';

import 'package:dio/dio.dart';
import 'package:instant_service/src/models/typeDocumentModel.dart';

class ListarDocumentoProvider {
  final Dio _dio = Dio(
    BaseOptions(baseUrl: Utilities.urlApi),
  );
  /*
   This is an asynchronous type method  
   and through a get method, it communicates with the API, and it returns a list of objects,
   these objects are type documents 
    */

  // ignore: missing_return
  Future<List<TypeDocument>?> getDocumento() async {
    var response = await this._dio.get("/user/getTypeDocument");

    if (response.statusCode == 200) {
      var datos = response.data as List;
      var registros = <TypeDocument>[];
      for (var dato in datos) {
        registros.add(TypeDocument.fromJson(dato));
      }
      return registros;
    } else {
      print(
          "Request failed with status: NO SIRVE ESTA MONDA ${response.statusCode}.");
      return null;
    }
  }
}
