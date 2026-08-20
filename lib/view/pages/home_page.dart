import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:project/view%20model/providers/home_provider.dart';
import 'package:project/view/pages/see_all_page.dart';
import 'package:project/view/theme/custom_colors.dart';
import 'package:project/view/theme/frostedGlass.dart';
import 'package:project/view/theme/poster_card.dart';
import 'package:provider/provider.dart';

import 'details_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late HomeProvider homeProvider;

  @override
  void initState() {
    super.initState();
    homeProvider = Provider.of<HomeProvider>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await _loadData();
      await _popularData();
      await _topRatedData();
      await _upcomingData();
    });
  }

  Future<void> _loadData() async {
    await homeProvider.getHomeData();
  }

  Future<void> _popularData() async {
    await homeProvider.getPopular();
  }

  Future<void> _topRatedData() async {
    await homeProvider.getTopRated();
  }

  Future<void> _upcomingData() async {
    await homeProvider.getUpcoming();
  }

  Widget moviesSection(List<dynamic> movies, double height, double width) {
    return Container(
      height: height / 4,
      margin: EdgeInsets.symmetric(horizontal: 10),
      child: ListView.builder(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PosterCard(movie: movie, height: height, width: width),
              Container(
                margin: EdgeInsets.only(left: 10),
                width: width / 4,
                child: Text(
                  movie.title ?? "",
                  style: TextStyle(color: Colors.white, fontSize: 10),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget mySeperator(String name, List movies) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("$name", style: TextStyle(color: CustomColors.red)),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                PageRouteBuilder(
                  pageBuilder: (_, animation, secondaryAnimation) =>
                      SeeAllPage(title: name, movies: movies),
                  transitionsBuilder: (_, animation, secondaryAnimation, child) {
                    return FadeTransition(opacity: animation, child: child);
                  },
                ),
              );
            },
            child: Text("See All", style: TextStyle(color: CustomColors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.sizeOf(context).height;
    double width = MediaQuery.sizeOf(context).width;

    return Stack(
      alignment: AlignmentDirectional.topCenter,
      children: [
        Visibility(
          visible: !homeProvider.isLoadingToGetData,
          replacement: Center(
            child: CircularProgressIndicator(color: CustomColors.red),
          ),
          child: Consumer<HomeProvider>(
            builder: (context, provider, _) {
              return ListView(
                padding: EdgeInsets.only(top: height / 9),
                children: [
                  Container(
                    padding: EdgeInsets.all(15),
                    child: CarouselSlider.builder(
                      itemCount: homeProvider.homeList.length,
                      itemBuilder: (context, index, _) {
                        final movie = homeProvider.homeList[index];
                        return Card(
                          child: Stack(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: movie.posterPath != null
                                        ? NetworkImage(
                                            "https://image.tmdb.org/t/p/w500${movie.posterPath}",
                                          )
                                        : AssetImage("images/placeholder.jpg"),
                                    fit: BoxFit.cover,
                                  ),
                                  borderRadius:
                                      BorderRadiusDirectional.circular(10),
                                  boxShadow: [
                                    BoxShadow(blurRadius: 10, spreadRadius: -5),
                                  ],
                                  color: Colors.black,
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      CustomColors.black.withValues(alpha: 0.0),
                                      CustomColors.black.withValues(alpha: 0.7),
                                    ],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Container(
                                    margin: EdgeInsets.all(9),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: 150,
                                          child: Text(
                                            movie.title ?? "",
                                            style: TextStyle(
                                              color: CustomColors.white,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 2,
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.star,
                                              color: CustomColors.white,
                                              size: 12,
                                            ),
                                            Text(
                                              " ${movie.voteAverage?.toStringAsFixed(1) ?? '-'} | ${movie.releaseDate?.split('-').first ?? '-'}",
                                              style: TextStyle(
                                                color: CustomColors.white,
                                                fontSize: 9,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        PageRouteBuilder(
                                          pageBuilder:
                                              (
                                                _,
                                                animation,
                                                secondaryAnimation,
                                              ) => DetailsPage(id: movie.id!),
                                          transitionsBuilder:
                                              (
                                                _,
                                                animation,
                                                secondaryAnimation,
                                                child,
                                              ) {
                                                return FadeTransition(
                                                  opacity: animation,
                                                  child: child,
                                                );
                                              },
                                        ),
                                      );
                                    },
                                    icon: Icon(
                                      Icons.play_circle_outline_rounded,
                                      size: 30,
                                      color: CustomColors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                      options: CarouselOptions(
                        autoPlay: true,
                        aspectRatio: 16 / 9,
                        autoPlayAnimationDuration: Duration(seconds: 2),
                        enlargeCenterPage: true,
                        height: height / 3.5,
                        enlargeStrategy: CenterPageEnlargeStrategy.zoom,
                        animateToClosest: true,
                      ),
                    ),
                  ),
                  mySeperator("Trending Now", homeProvider.popularList),
                  moviesSection(homeProvider.popularList, height, width),
                  mySeperator("Top Rated", homeProvider.topRatedList),
                  moviesSection(homeProvider.topRatedList, height, width),
                  mySeperator("Up Coming", homeProvider.upcomingList),
                  moviesSection(homeProvider.upcomingList, height, width),
                ],
              );
            },
          ),
        ),
        Frostedglass(
          theWidth: width,
          theHeight: height / 8,
          theChild: Container(
            margin: EdgeInsets.only(top: 0),
            padding: EdgeInsets.fromLTRB(15, 35, 15, 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "SAKFLIX",
                  style: TextStyle(
                    fontFamily: "googleSans",
                    fontSize: width / 15,
                    color: CustomColors.red,
                    fontWeight: FontWeight.w700,
                    shadows: [Shadow(color: CustomColors.red, blurRadius: 10)],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.notifications_outlined,
                    color: CustomColors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
