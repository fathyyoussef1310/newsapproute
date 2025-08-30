import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:newsapp/core/ImagesManager.dart';
import 'package:newsapp/core/colorsMang.dart';
import 'package:newsapp/features/Home/category/catagory_model.dart';

class CatagoryItem extends StatelessWidget {
   CatagoryItem({super.key,required this.catagoryl});
  CatagoryModel catagoryl;
  @override
  Widget build(BuildContext context)
  {
    return ClipRRect(
        borderRadius: BorderRadius.circular(30.r),
        child: Image.asset(catagoryl.getImagePath(context),
        fit: BoxFit.cover,
        ),
    );
  }
}
