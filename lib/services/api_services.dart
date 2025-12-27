import 'dart:convert';

import 'package:http/http.dart' as http;

abstract class ApiServices {
  static dynamic? getData(String url) async {
    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        // Resultat est au format json (string) : response.body
        // print(response.body);
        final data = jsonDecode(response.body);
        return data;
      } else {
        throw Exception(
          "Erreur : Code : ${response.statusCode}  - Raison : ${response.reasonPhrase}  ",
        );
      }
    } catch (e, stackTrace) {
      print("$e, $stackTrace");
    }

    return null;
  }
}
