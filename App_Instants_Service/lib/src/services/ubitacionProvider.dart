import 'dart:convert' as convert;

import 'package:http/http.dart' as http;
import 'package:instant_service/src/models/countryModel.dart';

class UbicationProvider {
  /*
this method will return the country, consumes an external service to that of instant, 
 and  return 
list objets with name country 
   */
  // ignore: missing_return
  Future<List<CountryModel>?> getUbication() async {
    try {
      final response = await http
          .get(Uri.parse('https://countries.onplay.com.co/countries'));

      print(response.statusCode);
      if (response.statusCode == 200) {
        List<dynamic> data = convert.jsonDecode(response.body);
        print('Aqui vamos');

        var itemsList =
            List<CountryModel>.from(data.map((i) => CountryModel.fromJson(i)));

        return itemsList;
      } else {
        print(
            "Request failed with status: NO SIRVE ESTA MONDA ${response.statusCode}.");
        return null;
      }
    } catch (e) {
      print(e);
      print('Pailas');
      return null;
    }
  }
}
