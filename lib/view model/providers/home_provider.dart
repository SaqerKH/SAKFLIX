import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:project/model/now_playing_list_model.dart';
import 'package:project/model/popular_model.dart';
import 'package:project/model/top_rated_mode.dart';
import 'package:project/model/upcoming_model.dart';
import 'package:project/services/now_playing_service.dart';
import 'package:project/services/popular_service.dart';
import 'package:project/services/top_rated_service.dart';
import 'package:project/services/upcoming_service.dart';

class HomeProvider extends ChangeNotifier {
  bool isLoadingToGetData = false;
  NowPlayingApi nowPlayingApi = NowPlayingApi();
  Popularapi popularApi = Popularapi();
  TopRatedApi topRatedApi = TopRatedApi();
  UpcomingApi upcomingApi = UpcomingApi();
  List<NowPlayingModelResults> homeList = [];
  List<PopularResults> popularList = [];
  List<TopRatedResults> topRatedList = [];
  List<UpcomingResults> upcomingList = [];

  Future<void> getHomeData() async {
    isLoadingToGetData = true;
    notifyListeners();
    homeList = await nowPlayingApi.fetchApi();
    log(homeList.toString());
    isLoadingToGetData = false;
    notifyListeners();
  }

  Future<void> getPopular() async {
    isLoadingToGetData = true;
    notifyListeners();
    popularList = await popularApi.fetchApi();
    isLoadingToGetData = false;
    notifyListeners();
  }

  Future<void> getTopRated() async {
    isLoadingToGetData = true;
    notifyListeners();
    topRatedList = await topRatedApi.fetchApi();
    isLoadingToGetData = false;
    notifyListeners();
  }

    Future<void> getUpcoming() async {
    isLoadingToGetData = true;
    notifyListeners();
    upcomingList = await upcomingApi.fetchApi();
    isLoadingToGetData = false;
    notifyListeners();
  }
}