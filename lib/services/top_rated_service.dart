import 'dart:convert';

import 'package:http/http.dart';
import 'package:project/model/top_rated_mode.dart';

class TopRatedApi {
  Future<List<TopRatedResults>> fetchApi() async {
    try {
      Response response = await get(
        Uri.parse(
          "https://api.themoviedb.org/3/movie/top_rated?api_key=07ebd38ef999829bf287fccb3145a6e5",
        ),
      );

      if (response.statusCode == 200){
        TopRated result = TopRated.fromJson(jsonDecode(response.body));

        return result.results?.whereType<TopRatedResults>().toList() ?? [];
      }
      else{
        print("statusCode : ${response.statusCode}");
        return [];
      }
    } catch (ex) {
      print(ex);
      return [];
    }
  }
}
