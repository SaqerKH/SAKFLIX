import 'package:flutter/material.dart';
import 'package:project/view/pages/details_page.dart';

class PosterCard extends StatelessWidget {
  
  final movie;
  double height; 
  double width;
  
  PosterCard({super.key, required this.movie, required this.height, required this.width});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsPage()));
      },
      child: Card(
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
    );
  }
}