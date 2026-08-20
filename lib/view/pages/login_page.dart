import 'dart:math';

import 'package:flutter/material.dart';
import 'package:project/view%20model/providers/home_provider.dart';
import 'package:project/view/pages/navigation_page.dart';
import 'package:project/view/theme/buttons.dart';
import 'package:project/view/theme/custom_colors.dart';
import 'package:project/view/theme/custom_text_field.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late HomeProvider homeProvider;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  Future<void> _getData() async {
    await homeProvider.getPopular();
  }

  @override
  void initState() {
    super.initState();
    homeProvider = Provider.of<HomeProvider>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      await _getData();
    });
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;
    final _formkey = GlobalKey<FormState>();
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    final passwordRegex = RegExp(r'^.{8,}$');

    return Scaffold(
      body: Stack(
        children: [
          Consumer<HomeProvider>(
            builder: (context, provider, _) {
              final int random = Random().nextInt(provider.popularList.length);
              return Container(
                height: height / 2,
                width: width,
                child: Image.network(
                  "https://image.tmdb.org/t/p/w500${provider.popularList[random].backdropPath}",
                  fit: BoxFit.cover,
                ),
              );
            },
          ),
          Container(
            height: height / 2,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  CustomColors.backgroundColor.withValues(alpha: 0.3),
                  CustomColors.backgroundColor.withValues(alpha: 0.7),
                  CustomColors.backgroundColor,
                ],
                stops: const [0.1, 0.3, 0.7, 1.0],
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 20,
              children: [
                Text(
                  "Login to Your \nAccount",
                  style: TextStyle(
                    color: CustomColors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 22,
                  ),
                  textAlign: TextAlign.center,
                ),
                Form(
                  key: _formkey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    spacing: 3,
                    children: [
                      SizedBox(
                        height: height / 9,
                        width: width / 1.16,
                        child: CustomTextField(
                          text: "Enter your email",
                          icon: Icons.email_outlined,
                          obscure: false,
                          controller: emailController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter your email";
                            }
                            if (!emailRegex.hasMatch(value)) {
                              return "Please enter valid email";
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(
                        height: height / 9,
                        width: width / 1.16,
                        child: CustomTextField(
                          text: "Enter your password",
                          icon: Icons.key,
                          obscure: true,
                          controller: passwordController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter your password";
                            }
                            if (!passwordRegex.hasMatch(value)) {
                              return "Please enter valid password";
                            }
                            return null;
                          },
                          isPassword: true,
                        ),
                      ),
                      SizedBox(
                        width: width / 1.16,
                        height: height / 12,
                        child: Buttons(
                          color: CustomColors.red,
                          text: "Login",
                          icon: Icons.login,
                          functionality: () {
                            if (_formkey.currentState!.validate()) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => NavigationPage(),
                                ),
                              );
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
