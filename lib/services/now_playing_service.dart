import 'dart:convert';

import 'package:http/http.dart';
import 'package:project/model/now_playing_list_model.dart';

class NowPlayingApi {
  Future<List<NowPlayingModelResults>> fetchApi() async {
    try {
      Response response = await get(
        Uri.parse(
          "https://api.themoviedb.org/3/movie/now_playing?api_key=07ebd38ef999829bf287fccb3145a6e5",
        ),
      );

      if (response.statusCode == 200) {
        NowPlayingModel result = NowPlayingModel.fromJson(jsonDecode(response.body));

        return result.results?.whereType<NowPlayingModelResults>().toList() ?? [];
      } else {
        print("status code : ${response.statusCode}");
        return [];
      }
    } catch (ex) {
      print(ex);
      return [];
    }
  }
}