import 'package:flutter/material.dart';
import 'package:project/view/pages/login_page.dart';

import '../theme/buttons.dart';
import '../theme/custom_colors.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Buttons(
      color: CustomColors.red,
      text: "Logout",
      icon: Icons.logout,
      functionality: () => Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => LoginPage(),
        ),
        (route) => false,
      ),
    ),);
  }
}
