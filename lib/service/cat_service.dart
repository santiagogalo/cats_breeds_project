import 'dart:convert';
import 'dart:io';

import 'package:cats_breeds_project/model/cat_breed.dart';

class CatApiService {
  static const String _apiUrl = 'https://api.thecatapi.com/v1/breeds';
  static const String _apiKey =
      'live_99Qe4Ppj34NdplyLW67xCV7Ds0oSLKGgcWWYnSzMJY9C0QOu0HUR4azYxWkyW2nr';

  Future<List<CatBreed>> fetchBreeds() async {
    final httpClient = HttpClient();
    final request = await httpClient.getUrl(Uri.parse(_apiUrl));

    request.headers.add('x-api-key', _apiKey);

    final response = await request.close();

    if (response.statusCode == HttpStatus.ok) {
      final responseBody = await response.transform(utf8.decoder).join();
      final List<dynamic> jsonList = jsonDecode(responseBody);

      return jsonList.map((json) => CatBreed.fromJson(json)).toList();
    } else {
      throw Exception('Error HTTP: ${response.statusCode}');
    }
  }
}
