import 'package:flutter/cupertino.dart';
import 'package:project/model/details_model.dart';
import 'package:project/services/details_service.dart';

class DetailsProvider extends ChangeNotifier{

  bool isLoadingScreen = false;
  DetailsApi details = DetailsApi();
  Details? movieDetails;

  Future<void> getDetails(int id) async {
    isLoadingScreen = true;
    notifyListeners();
    movieDetails = await details.fetchApi(id);
    isLoadingScreen = false;
    notifyListeners();
  }

}