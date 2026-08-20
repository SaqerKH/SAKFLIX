import 'package:flutter/material.dart';
import 'package:project/model/search_model.dart';
import 'package:project/services/search_service.dart';

class SearchProvider extends ChangeNotifier{
  bool isLoadingToGetData = false;
  SearchApi searchApi = SearchApi();
  List<SearchResults> searchResultList = [];

  Future<void> getResults(String? query) async{
    notifyListeners();
    print(query);
    searchResultList = await searchApi.fetchApi(query);
    print(searchResultList);
    notifyListeners();
  }
}