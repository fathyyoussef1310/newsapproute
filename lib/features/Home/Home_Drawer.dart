import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:newsapp/core/colorsMang.dart';
import 'package:newsapp/core/routes_Manager.dart';
class HomeDrawer extends StatelessWidget {
  final VoidCallback onClicked;
  const HomeDrawer({super.key, required this.onClicked});
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SingleChildScrollView(
        child: Padding(
          padding: REdgeInsets.all(8.0),
          child: Column(
            children: [
              Container(
                color: ColorsManager.white,
                width: double.infinity,
                height: 166.sp,
                child: Center(
                  child: Text("News App", style: Theme.of(context).textTheme.headlineMedium,),
                ),
              ),
              SizedBox(height: 18.h),
              InkWell(
                onTap: onClicked,
                child: Row(
                  children: [
                    Icon(Icons.home_outlined, color: ColorsManager.white),
                    SizedBox(width: 3.w),
                    Text("Go To Home", style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: ColorsManager.white,),),
                  ],
                ),
              ),
              SizedBox(height: 18.h),
              Divider(height: 3, thickness: 3, color: ColorsManager.white),
              SizedBox(height: 18.h),
              Row(
                children: [
                  Text(
                    "Dark",
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: ColorsManager.white,
                    ),
                  ),
                  const Spacer(),
                  Switch(
                    value: true,
                    onChanged: (isDark) {},
                  ),
                ],
              ),
              Divider(height: 3, thickness: 3, color: ColorsManager.white),
              SizedBox(height: 18.h),
              Row(
                children: [
                  Text(
                    "English",
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: ColorsManager.white,
                    ),
                  ),
                  const Spacer(),
                  Switch(
                    value: true,
                    onChanged: (isEnglish) {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
