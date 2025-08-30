import 'package:flutter/material.dart';
import 'package:newsapp/core/ImagesManager.dart';

class CatagoryModel {
  String name;
  String imagePath;
  String darkImagePath;
  String id;
  CatagoryModel({required this.name, required this.imagePath, required this.darkImagePath, required this.id,});
  String getImagePath(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    return isLight ? imagePath : darkImagePath;
  }

  static List<CatagoryModel> categories = [
    CatagoryModel(
      name: "General",
      imagePath: Imagesmanager.General,
      darkImagePath: Imagesmanager.GeneralW,
      id: "general",
    ),
    CatagoryModel(
      name: "Business",
      imagePath: Imagesmanager.Business,
      darkImagePath: Imagesmanager.Bussinessw,
      id: "business",
    ),
    CatagoryModel(
      name: "Sports",
      imagePath: Imagesmanager.sportsphoto,
      darkImagePath: Imagesmanager.Sportphotow,
      id: "sports",
    ),
    CatagoryModel(
      name: "Health",
      imagePath: Imagesmanager.Health,
      darkImagePath: Imagesmanager.Healthw,
      id: "health",
    ),
    CatagoryModel(
      name: "Entertainment",
      imagePath: Imagesmanager.entertainment,
      darkImagePath: Imagesmanager.entertainmentw,
      id: "entertainment",
    ),
    CatagoryModel(
      name: "Tech",
      imagePath: Imagesmanager.tecphoto,
      darkImagePath: Imagesmanager.tecphotow,
      id: "technology",
    ),
    CatagoryModel(
      name: "Science",
      imagePath: Imagesmanager.Science,
      darkImagePath: Imagesmanager.Sciencew,
      id: "science",
    ),
  ];
}
