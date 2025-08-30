import 'package:flutter/material.dart';
import 'package:newsapp/data/api_service/apiservise.dart';
import 'package:newsapp/features/Home/category/catagory_model.dart';

import '../data/models/articleresponse/Article.dart';
import '../data/models/sourcesresponse/source.dart';
class sourcesProvider extends ChangeNotifier {
  List<Source> sources = [];
  bool isLoading = false;

  Future<void> fetchSources(CatagoryModel category) async {
    isLoading = true;
    notifyListeners();
    sources = (await ApiService.getSources(category))!;
    isLoading = false;
    notifyListeners();
  }
}
