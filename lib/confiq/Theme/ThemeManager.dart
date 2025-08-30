import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newsapp/core/colorsMang.dart';
abstract class ThemeManager {
  static final ThemeData light = ThemeData(
    scaffoldBackgroundColor: ColorsManager.white,
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: ColorsManager.white,
      titleTextStyle: GoogleFonts.inter(fontSize: 22.sp,color:ColorsManager.black,fontWeight: FontWeight.w400),
      iconTheme: IconThemeData(
        color: ColorsManager.black,
      )
    ),
      primaryColor: ColorsManager.white,
      primaryColorDark: ColorsManager.black,
      drawerTheme: DrawerThemeData(
        backgroundColor: ColorsManager.black,
      ),
      textTheme: TextTheme(
        headlineMedium: GoogleFonts.inter(fontSize: 24.sp,fontWeight: FontWeight.bold,),
        headlineSmall: GoogleFonts.inter(fontWeight: FontWeight.bold,fontSize: 20.sp,color: ColorsManager.black),
        titleMedium: GoogleFonts.inter(fontWeight: FontWeight.w500,fontSize: 24.sp,color: ColorsManager.black,)
  )
  );
  static final ThemeData dark = ThemeData(
    scaffoldBackgroundColor: ColorsManager.black,
    appBarTheme: AppBarTheme(
    backgroundColor: ColorsManager.black,
    foregroundColor: ColorsManager.white,
    iconTheme: IconThemeData(
      color: ColorsManager.white,
    ),
    titleTextStyle: GoogleFonts.roboto(fontSize: 22.sp,fontWeight: FontWeight.w400)
    ,centerTitle: true,
  ),
    iconTheme: IconThemeData(
      color: ColorsManager.white,
      size: 40.sp,
    ),
    drawerTheme: DrawerThemeData(
      backgroundColor: ColorsManager.black,

    ),
    textTheme: TextTheme(
      headlineMedium: GoogleFonts.inter(fontSize: 24.sp,fontWeight: FontWeight.bold),
      headlineSmall: GoogleFonts.inter(fontWeight: FontWeight.bold,fontSize: 20.sp,color: ColorsManager.white),
      titleMedium: GoogleFonts.inter(fontWeight: FontWeight.w500,fontSize: 24.sp,color: ColorsManager.white),
    )
  );
}
