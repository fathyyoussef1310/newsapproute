import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:newsapp/confiq/Theme/ThemeManager.dart';
import 'package:newsapp/core/routes_Manager.dart';
import 'package:newsapp/features/Home/Home_View.dart';

void main() {
  runApp( Newsapp());
}
class Newsapp extends StatelessWidget {
   Newsapp({super.key});

  @override
  Widget build(BuildContext context) {
    return  ScreenUtilInit(
      designSize: Size(393,852),
      splitScreenMode: true,
      minTextAdapt: true,
      builder: (context,child)
      {
        return MaterialApp(
         debugShowCheckedModeBanner: false,
         theme: ThemeManager.light,
         darkTheme: ThemeManager.dark,
          themeMode: ThemeMode.dark,
          onGenerateRoute: RoutesManager.getRoute,
          initialRoute: RoutesManager.HomeScreen,
        );
      }
    );
  }
}
