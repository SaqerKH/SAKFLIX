import 'package:flutter/material.dart';
import 'package:project/view%20model/providers/details_provider.dart';
import 'package:project/view/theme/buttons.dart';
import 'package:project/view/theme/custom_colors.dart';
import 'package:provider/provider.dart';
import '../theme/details_info_box.dart';

class DetailsPage extends StatefulWidget {
  final int id;

  const DetailsPage({super.key, required this.id});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  late DetailsProvider detailsProvider;

  Future<void> _getData() async {
    await detailsProvider.getDetails(widget.id);
  }

  String minutesToHours(int? mins) {
    if (mins == null) {
      return "--";
    }
    var h = Duration(minutes: mins!.toInt());
    List<String> time = h.toString().split(':');
    return "${time[0]}h:${time[1].padLeft(2, '0')}m";
  }

  @override
  void initState() {
    super.initState();
    detailsProvider = Provider.of<DetailsProvider>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await _getData();
    });
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;

    return Scaffold(
      body: Consumer<DetailsProvider>(
        builder: (context, provider, child) {
          return Visibility(
            visible:
                (!provider.isLoadingScreen) &&
                ((provider.movieDetails) != null),
            replacement: Center(
              child: CircularProgressIndicator(color: CustomColors.red),
            ),
            child: Container(
              color: CustomColors.backgroundColor,
              child: Stack(
                children: [
                  ListView(
                    children: [
                      SizedBox(
                        height: height / 2,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image(
                              image:
                                  ((provider.movieDetails?.posterPath)) != null
                                  ? NetworkImage(
                                      "https://image.tmdb.org/t/p/w500${provider.movieDetails?.backdropPath}",
                                    )
                                  : AssetImage("images/placeholder.jpg"),
                              fit: BoxFit.cover,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.black.withValues(alpha: 0.8),
                                    Colors.black.withValues(alpha: 0.0),
                                  ],
                                  stops: [0.0, 0.8],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.all(10),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: width / 2,
                                  child: Text(
                                    "${provider.movieDetails?.title}",
                                    style: TextStyle(
                                      color: CustomColors.white,
                                      fontWeight: FontWeight.w900,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 3,
                                  ),
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  spacing: 0,
                                  children: [
                                    IconButton(
                                      onPressed: () {},
                                      icon: Icon(
                                        Icons.favorite_outline,
                                        color: CustomColors.white,
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () {},
                                      icon: Icon(
                                        Icons.share,
                                        color: CustomColors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: width / 3,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.star_half_outlined,
                                        color: CustomColors.red,
                                        size: 22,
                                      ),
                                      Text(
                                        "${provider.movieDetails?.voteAverage?.toStringAsFixed(1)}",
                                        style: TextStyle(
                                          color: CustomColors.red,
                                          fontSize: 12,
                                        ),
                                      ),
                                      Icon(
                                        Icons.arrow_forward_ios,
                                        color: CustomColors.red,
                                        size: 15,
                                      ),
                                      Text(
                                        "${provider.movieDetails?.releaseDate?.split("-")[0]}",
                                        style: TextStyle(
                                          color: CustomColors.white,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: width / 2.5,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      DetailsInfoBox(
                                        text:
                                            "${provider.movieDetails?.originalLanguage?.toUpperCase()}",
                                      ),
                                      DetailsInfoBox(
                                        text: minutesToHours(
                                          provider.movieDetails?.runtime,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              height: height / 10,
                              margin: EdgeInsets.only(top: 15),
                              child: Row(
                                spacing: 10,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Buttons(
                                    color: CustomColors.red,
                                    text: "Play",
                                    icon: Icons.play_circle,
                                    functionality: () {
                                      print("Play");
                                    },
                                  ),
                                  Buttons(
                                    color: CustomColors.backgroundColor,
                                    text: "Download",
                                    icon: Icons.download,
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                ...?provider.movieDetails?.genres?.map(
                                  (e) => Container(
                                    padding: EdgeInsets.only(right: 10),
                                    margin: EdgeInsets.only(top: 15),
                                    child: Text(
                                      "${e?.name}",
                                      style: TextStyle(
                                        color: CustomColors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      maxLines: 2,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              padding: EdgeInsets.all(5),
                              child: Text(
                                "${provider.movieDetails?.overview}",
                                style: TextStyle(color: Colors.white54),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Container(
                        width: width,
                        margin: EdgeInsets.only(top: 30),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              icon: Icon(
                                Icons.arrow_back,
                                color: CustomColors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
