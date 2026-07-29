import 'dart:convert';

import 'package:http/http.dart';
import 'package:project/model/upcoming_model.dart';

class UpcomingApi {
  Future<List<UpcomingResults>> fetchApi() async {
    try {
      Response response = await get(
        Uri.parse(
          "https://api.themoviedb.org/3/movie/upcoming?api_key=07ebd38ef999829bf287fccb3145a6e5",
        ),
      );

      if (response.statusCode == 200){
        Upcoming result = Upcoming.fromJson(jsonDecode(response.body));

        return result.results?.whereType<UpcomingResults>().toList() ?? [];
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