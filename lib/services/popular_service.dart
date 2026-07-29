import 'dart:convert';

import 'package:http/http.dart';
import 'package:project/model/popular_model.dart';

class Popularapi {
  Future<List<PopularResults>> fetchApi() async {
    try {
      Response response = await get(
        Uri.parse(
          "https://api.themoviedb.org/3/movie/popular?api_key=07ebd38ef999829bf287fccb3145a6e5",
        ),
      );

        if (response.statusCode == 200){
          Popular result = Popular.fromJson(jsonDecode(response.body));

          return result.results?.whereType<PopularResults>().toList() ?? [];
        }else {
          print("status code : ${response.statusCode}");
          return [];
        }
    } catch (ex) {
      print(ex);
      return [];
    }
  }
}
