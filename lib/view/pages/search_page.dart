import 'package:flutter/material.dart';
import 'package:project/view%20model/providers/search_provider.dart';
import 'package:project/view/theme/custom_colors.dart';
import 'package:project/view/theme/poster_card.dart';

class MyPage extends StatefulWidget {
  const MyPage({super.key});

  @override
  State<MyPage> createState() => _MyPageState();
}

class _MyPageState extends State<MyPage> {
  SearchProvider searchProvider = SearchProvider();
  bool isTapped = false;
  TextEditingController searchController = TextEditingController();
  String? currentSearch;

  Future<void> _getData(String? query) async {
    await searchProvider.getResults(query);
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;
    List results = searchProvider.searchResultList;

    return Container(
      padding: EdgeInsets.fromLTRB(10, 30, 10, 10),
      child: Column(
        children: [
          Container(
            alignment: Alignment.center,
            height: 80,
            width: width - 20,
            child: TextField(
              controller: searchController,
              onTap: () {
                isTapped = true;
                setState(() {});
              },
              onEditingComplete: () {
                isTapped = false;
                FocusScope.of(context).unfocus();
                setState(() {});
              },
              style: TextStyle(color: CustomColors.white),
              cursorColor: CustomColors.red,
              onChanged: (value) {
                setState(() {});
                _getData(value);
              },
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: CustomColors.searchBar),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: CustomColors.red),
                ),
                prefixIcon: isTapped
                    ? IconButton(
                        onPressed: () {
                          isTapped = false;
                          FocusScope.of(context).unfocus();
                          setState(() {});
                        },
                        icon: Icon(Icons.arrow_back),
                      )
                    : Icon(Icons.search),
                suffixIcon: isTapped
                    ? IconButton(
                        onPressed: () {
                          searchController.text = "";
                          setState(() {});
                        },
                        icon: Icon(Icons.clear),
                      )
                    : null,
                hintText: "Search for Movies, Tv Shows, Sieres ... ",
                hintStyle: TextStyle(fontSize: width / 30),
              ),
            ),
          ),
          Expanded(
            child: searchController.text.isEmpty
                ? Center(
                    child: Text(
                      "Search For a Movie ...",
                      style: TextStyle(color: CustomColors.white),
                    ),
                  )
                : GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                    ),
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      final result = results[index];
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
    );
  }
}
