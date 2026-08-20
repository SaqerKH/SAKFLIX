import 'package:flutter/material.dart';
import 'package:project/view%20model/providers/search_provider.dart';
import 'package:project/view/theme/custom_colors.dart';
import 'package:provider/provider.dart';
import '../theme/poster_card.dart';

class SeeAllPage extends StatelessWidget {
  String? title;
  List movies;

  SeeAllPage({super.key, required this.title, required this.movies});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;

    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0.0,
        backgroundColor: CustomColors.backgroundColor,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new, color: CustomColors.white,),
        ),
        title: Text("$title", style: TextStyle(color: CustomColors.white)),
      ),
      body: Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(padding: const EdgeInsets.all(8.0)),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 0.77,
                ),
                padding: EdgeInsets.all(0),
                itemCount: movies.length,
                itemBuilder: (context, index) {
                  final result = movies[index];
                  return PosterCard(
                    movie: result,
                    height: height,
                    width: width,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}