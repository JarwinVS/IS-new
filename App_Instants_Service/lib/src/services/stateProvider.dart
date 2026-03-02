import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

import 'package:instant_service/src/models/stateModel.dart';

class StateProvider extends ChangeNotifier {
  /*
this method will return the states of a 
specific country and consumes an external service to that of instant, recivies as a parameter the name country and  return 
list objet type state model with name states 
   */

  // ignore: missing_return
  Future<List<StateModel>?> getState(int id) async {
    final response = await http.get(
      Uri.parse('https://countries.onplay.com.co/countries/states/$id'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    print(id);
    print(response.body);
    print(response.statusCode);

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);

      var itemsList =
          List<StateModel>.from(data.map((i) => StateModel.fromJson(i)));

      return itemsList;
    } else {
      print(
          "Request failed with status: NO SIRVE states ${response.statusCode}.");
      return null;
    }
  }
}
