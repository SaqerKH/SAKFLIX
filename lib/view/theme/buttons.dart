import 'package:flutter/material.dart';

import 'custom_colors.dart';

class Buttons extends StatelessWidget {
  String text;
  IconData icon;
  Color color;
  VoidCallback? functionality;

  Buttons({
    super.key,
    required this.text,
    required this.icon,
    required this.color,
    this.functionality,
  });

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Expanded(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(5),
            side: BorderSide(width: 1, color: CustomColors.red),
          ),
          padding: EdgeInsets.symmetric(vertical: 17),
          backgroundColor: color,
        ),
        onPressed: functionality,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 3,
          children: [
            Icon(icon, color: CustomColors.white),
            Text("${text}", style: TextStyle(color: CustomColors.white)),
          ],
        ),
      ),
    );
  }
}
