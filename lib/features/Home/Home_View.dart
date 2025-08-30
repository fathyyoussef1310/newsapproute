import 'package:flutter/material.dart';
import 'package:newsapp/features/Home/Home_Drawer.dart';
import 'package:newsapp/features/Home/category/catagory_model.dart';
import 'package:newsapp/features/Home/category/category_View.dart';
import 'package:newsapp/features/soureces/SourcesView.dart';
class HomeView extends StatefulWidget {
  const HomeView({super.key});
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late Widget homeScreen;
  @override
  void initState() {
    super.initState();
    homeScreen = CategoryView(onCatagoryClicked: onCatagoryClicked);
  }
  void onCatagoryClicked(CatagoryModel selectedCategory)
  {
    setState(() {
      homeScreen = SourcesView(category: selectedCategory,);
    });
  }
  void onClickedHome() {
    setState  ( ()
    {
      homeScreen = CategoryView(onCatagoryClicked: onCatagoryClicked);
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: Text("Home")),
      drawer: HomeDrawer(onClicked: onClickedHome),
      body: homeScreen,
    );
  }
}
