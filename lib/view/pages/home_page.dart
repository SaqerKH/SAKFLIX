import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:project/view%20model/providers/home_provider.dart';
import 'package:project/view/theme/custom_colors.dart';
import 'package:project/view/theme/frostedGlass.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomeProvider homeProvider = HomeProvider();

  @override
  void initState() {
    super.initState();
    _loadData();
    _popularData();
    _topRatedData();
    _upcomingData();
  }

  Future<void> _loadData() async {
    await homeProvider.getHomeData();
    setState(() {
    });
  }

  Future<void> _popularData() async {
    await homeProvider.getPopular();
    setState(() {
    });
  }

  Future<void> _topRatedData() async {
    await homeProvider.getTopRated();
    setState(() {
    });  
  }

  Future<void> _upcomingData() async {
    await homeProvider.getUpcoming();
    setState(() {
    });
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
              Card(
                child: Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: movie.posterPath != null
                          ? NetworkImage(
                              "https://image.tmdb.org/t/p/w500${movie.posterPath}",
                            )
                          : AssetImage("images/placeholder.png"),
                      fit: BoxFit.cover,
                    ),
                    borderRadius: BorderRadiusDirectional.circular(10),
                    boxShadow: [BoxShadow(blurRadius: 10, spreadRadius: -5)],
                    color: Colors.black,
                  ),
                  width: width / 3,
                  height: height / 5,
                ),
              ),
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

  Widget mySeperator(String name) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("$name", style: TextStyle(color: CustomColors.red)),
          TextButton(
            onPressed: () {},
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

    if (homeProvider.isLoadingToGetData) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xffFF2F2F)),
      );
    }

    final movies = homeProvider.homeList;
    final popular = homeProvider.popularList;
    final topRated = homeProvider.topRatedList;
    final upcoming = homeProvider.upcomingList;

    if (movies.isEmpty &&
        popular.isEmpty &&
        topRated.isEmpty &&
        upcoming.isEmpty) {
      return const Center(
        child: Text("No movies found", style: TextStyle(color: Colors.white)),
      );
    }

    return Stack(
      alignment: AlignmentDirectional.topCenter,
      children: [ 
        ListView(
          padding: EdgeInsets.only(top: height/9),
          children: [
            Container(
              padding: EdgeInsets.all(15),
              child: CarouselSlider.builder(
                itemCount: movies.length,
                itemBuilder: (context, index, _) {
                  final movie = movies[index];
                  return Card(
                    child: Container(
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: movie.posterPath != null
                              ? NetworkImage(
                                  "https://image.tmdb.org/t/p/w500${movie.posterPath}",
                                )
                              : AssetImage("images/placeholder.jpg"),
                          fit: BoxFit.cover,
                        ),
                        borderRadius: BorderRadiusDirectional.circular(10),
                        boxShadow: [
                          BoxShadow(blurRadius: 10, spreadRadius: -5),
                        ],
                        color: Colors.black,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            margin: EdgeInsets.all(9),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 150,
                                  child: Text(
                                    movie.title ?? "",
                                    style: TextStyle(color: CustomColors.white),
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
                            onPressed: () {},
                            icon: Icon(
                              Icons.play_circle_outline_rounded,
                              size: 30,
                              color: CustomColors.white,
                            ),
                          ),
                        ],
                      ),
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
            mySeperator("Trending Now"),
            moviesSection(popular, height, width),
            mySeperator("Top Rated"),
            moviesSection(topRated, height, width),
            mySeperator("Up Coming"),
            moviesSection(upcoming, height, width),
          ],
        ),
        Frostedglass(theWidth: width, theHeight: height/8, theChild:
        Container(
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
                        shadows: [
                          Shadow(color: CustomColors.red, blurRadius: 10),
                        ],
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
           )


      ],
    );
  }
}
