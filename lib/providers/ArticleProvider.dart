import 'package:flutter/material.dart';
import 'package:newsapp/data/api_service/apiservise.dart';
import 'package:newsapp/data/models/articleresponse/Article.dart';
import 'package:newsapp/features/Home/category/catagory_model.dart';

import '../data/models/sourcesresponse/source.dart';

class ArticleProvider extends ChangeNotifier {
  List<Article> articles = [];
  bool isLoading = false;

  Future<void> fetchArticles(Source source) async {
    isLoading = true;
    notifyListeners();

    articles = (await ApiService.getArticles(source))!;

    isLoading = false;
    notifyListeners();
  }
}
