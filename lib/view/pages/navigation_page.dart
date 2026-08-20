import 'package:flutter/material.dart';
import 'package:project/view/pages/home_page.dart';
import 'package:project/view/pages/profile_page.dart';
import 'package:project/view/pages/search_page.dart';
import 'package:project/view/theme/custom_colors.dart';

import 'favorites_page.dart';

class NavigationPage extends StatefulWidget {
  const NavigationPage({super.key});

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  int _btmNavIndex = 0;

  List<Map> btmNavItems = [
    {'notSelectedIcon': Icons.home_outlined, 'SelectedIcon': Icons.home , 'label': "home", 'page': HomePage()},
    {'notSelectedIcon': Icons.search, 'SelectedIcon': Icons.search, 'label': "search"},
    {'notSelectedIcon': Icons.favorite_border,'SelectedIcon': Icons.favorite, 'label': "favorite"},
    {'notSelectedIcon': Icons.person_outline, 'SelectedIcon': Icons.person, 'label': "profile"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.shifting,
        backgroundColor: Color(0xff272828),
        showUnselectedLabels: false,
        showSelectedLabels: false,
        selectedItemColor: CustomColors.red,
        onTap: (value) => setState(() {
          _btmNavIndex = value;
         // if(value == 1){
           // showSearch(context: context, delegate: SearchPage());
           // _btmNavIndex = 0;
          //}
        }),
        currentIndex: _btmNavIndex,
        items: [
          ...List.generate(btmNavItems.length, (index) {
            return BottomNavigationBarItem(
              icon: _btmNavIndex == index ? Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(400),
                  boxShadow: [
                    BoxShadow(color: CustomColors.red, blurRadius: 25, spreadRadius: 0)
                  ],
                ),
                child: Icon(btmNavItems[index]['SelectedIcon']),
              ):Icon(btmNavItems[index]['notSelectedIcon']),
              label: btmNavItems[index]['label'],
            );
          }),
        ],
      ),
      body: _btmNavIndex == 0 ? HomePage(): _btmNavIndex == 1 ? MyPage(): _btmNavIndex == 2 ? FavoritesPage() : ProfilePage() ,
    );
  }
}
