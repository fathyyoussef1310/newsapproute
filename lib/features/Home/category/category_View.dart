import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:newsapp/features/Home/category/catagory_item.dart';
import 'package:newsapp/features/Home/category/catagory_model.dart';
import '../../../core/colorsMang.dart';
class CategoryView extends StatelessWidget {
  final ValueChanged<CatagoryModel> onCatagoryClicked;
  const CategoryView({super.key, required this.onCatagoryClicked});
  @override
  Widget build(BuildContext context) {
    final categories = CatagoryModel.categories;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Good Morning \nHere is Some News For You", style: Theme.of(context).textTheme.titleMedium,),
        SizedBox(height: 8.h),
        Expanded(
          child: ListView.separated(
            itemCount: categories.length,
            separatorBuilder: (context, index) => SizedBox(height: 8.h),
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  onCatagoryClicked(categories[index]);
                },
                child: CatagoryItem(catagoryl: categories[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}
