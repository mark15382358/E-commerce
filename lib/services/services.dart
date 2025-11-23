import 'dart:convert';

import 'package:http/http.dart' as http;

class EcommerceServices {
  final String base_url = "https://fakestoreapi.com";
  Future<List<dynamic>> fetchProducts() async {
    try {
      final response = await http.get(Uri.parse("${base_url}/products"));
      if (response.statusCode == 200) {
        return jsonDecode(response.body) as List<dynamic>;
      } else {
        throw Exception("failed to load");
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
