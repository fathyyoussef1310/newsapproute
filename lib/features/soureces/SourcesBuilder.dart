import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newsapp/features/Home/category/catagory_model.dart';
import '../../core/colorsMang.dart';
import '../../data/api_service/apiservise.dart';
import '../../data/models/sourcesresponse/source.dart';
class Sourcesbuilder extends StatelessWidget {
   Sourcesbuilder({super.key,required this.catagory,required this.onSourceclick});
  CatagoryModel catagory;
   final  void Function(Source,List<Source>)onSourceclick;
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Source>?>(
      future: ApiService.getSources(catagory),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          debugPrint("FutureBuilder Error: ${snapshot.error}");
          return Center(child: Text("Something went wrong"));
        }
        final List<Source> sourcesList = snapshot.data ?? [];
        if (sourcesList.isEmpty) {
          return  Center(child: Text("No sources available"));
        }
        return DefaultTabController(
          length: sourcesList.length,
          child: Column(
            children: [
              TabBar(
                onTap: (index){
                onSourceclick(sourcesList[index],sourcesList);
                },
                isScrollable: true,
                indicatorColor: ColorsManager.white,
                labelColor: ColorsManager.blue00,
                unselectedLabelStyle: GoogleFonts.inter(
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                  color: ColorsManager.white,
                ),
                labelStyle: GoogleFonts.inter(
                  fontWeight: FontWeight.bold,
                  fontSize: 16.sp,
                ),
                tabs: sourcesList.map((s) => Tab(text: s.name)).toList(),
              ),

            ],
          ),
        );
      },
    );;
  }
}
