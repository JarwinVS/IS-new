import 'package:http/http.dart' as http;
import 'dart:convert' as convert;

import '../models/cityModel.dart';

class CitiesProvider {
  /*
this method will return the cities of a 
specific country and consumes an external service to that of instant, recivies as a parameter the name country and name State for filter and  return 
list dynamic with name cities 
   */

  // ignore: missing_return
  Future<List<CityModel>?> getCities(int id) async {
    final response = await http.get(
      Uri.parse('https://countries.onplay.com.co/countries/cities/$id'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
    );
    print(id);
    print(response.body);
    if (response.statusCode == 200) {
      List<dynamic> data = convert.jsonDecode(response.body);

      var itemsList =
          List<CityModel>.from(data.map((i) => CityModel.fromJson(i)));
      return itemsList;
    } else {
      print(
          "Request failed with status: NO SIRVE cities ${response.statusCode}.");
      return null;
    }
  }
}
