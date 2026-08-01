import 'dart:convert';

import 'package:http/http.dart';
import 'package:project/model/search_model.dart';

class SearchApi {
  Future<List<SearchResults>> fetchApi(String? query) async {
    try {
      Response response = await get(
        Uri.parse(
          "https://api.themoviedb.org/3/search/movie?api_key=07ebd38ef999829bf287fccb3145a6e5&query=${query}",
        ),
      );

      if (response.statusCode == 200){
        Search result = Search.fromJson(jsonDecode(response.body));

        return result.results?.whereType<SearchResults>().toList() ?? [];
      }else{
        print("Status Code is ${response.statusCode}");
        return [];
      }
    } catch (ex) {
      print(ex);
      return [];
    }
  }
}
