import 'package:flutter/cupertino.dart';
import 'package:newsapp/features/Home/Home_View.dart';

class RoutesManager {
  static const String HomeScreen = "\Home";

  static Route? getRoute(RouteSettings settings) {
    switch (settings.name) {
      case HomeScreen:
        {
          return CupertinoPageRoute(builder: (context) => HomeView(),);
        }
    }
  }
}