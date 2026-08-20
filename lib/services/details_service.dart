import 'dart:convert';
import 'package:http/http.dart';
import 'package:project/model/details_model.dart';

class DetailsApi {
  Future<Details?> fetchApi(int id) async {
    try {
      Response response = await get(
        Uri.parse(
            "https://api.themoviedb.org/3/movie/$id?api_key=07ebd38ef999829bf287fccb3145a6e5",
        ),
      );
      if (response.statusCode == 200) {
        Details details = Details.fromJson(jsonDecode(response.body));
        return details;
      }else {
        print("status code : ${response.statusCode}");
        return null;
      }
    } catch (ex) {
      print(ex);
      return null;
    }
  }
}
