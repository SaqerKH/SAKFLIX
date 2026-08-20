import 'package:flutter/material.dart';
import 'custom_colors.dart';

class DetailsInfoBox extends StatelessWidget{

  String text;

  DetailsInfoBox({required this.text});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: CustomColors.red),
          borderRadius: BorderRadius.circular(3)
      ),
      padding: EdgeInsets.symmetric(horizontal: 5),
      child: Text(
        "${text}",
        style: TextStyle(
          color: CustomColors.white,
          fontSize: 12
        ),
      ),
    );
  }
}