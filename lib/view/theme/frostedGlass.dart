import 'dart:ui';

import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Frostedglass extends StatelessWidget {
  double theWidth;
  double theHeight;
  Widget theChild;

  Frostedglass({
    required this.theWidth,
    required this.theHeight,
    required this.theChild,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.vertical(bottom: Radius.circular(0)),
      child: Container(
        width: theWidth,
        height: theHeight,
        color: Colors.transparent,
        child: Stack(
          children: [
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.black.withValues(alpha: 0.30), Colors.black.withValues(alpha: 0.20)],
                ),
              ),
            ),
            Center(child: theChild)
          ],
        ),
      ),
    );
  }
}
