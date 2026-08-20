import 'package:flutter/material.dart';
import 'package:project/view%20model/providers/details_provider.dart';
import 'package:project/view%20model/providers/home_provider.dart';
import 'package:project/view%20model/providers/search_provider.dart';
import 'package:project/view/pages/login_page.dart';
import 'package:project/view/pages/navigation_page.dart';
import 'package:project/view/theme/custom_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<HomeProvider>(
          create: (context) => HomeProvider(),
        ),
        ChangeNotifierProvider<SearchProvider>(
          create: (context) => SearchProvider(),
        ),
        ChangeNotifierProvider<DetailsProvider>(
          create: (context) => DetailsProvider(),
        ),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginPage(),
      theme: ThemeData(
        canvasColor:  CustomColors.backgroundColor,
        scaffoldBackgroundColor: CustomColors.backgroundColor,
        textTheme: GoogleFonts.poppinsTextTheme(TextTheme()),
      ),
    );
  }
}
