import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:newsapp/data/models/articleresponse/Article.dart';
import 'package:newsapp/data/models/articleresponse/Articlesresponse.dart';
import 'package:newsapp/data/models/sourcesresponse/source.dart';
import 'package:newsapp/features/Home/category/catagory_model.dart';
import '../models/sourcesresponse/SourcesResponse.dart .dart';

class ApiService {
  static const String baseUrl = "newsapi.org";
  static const String sourcesEndpoint = "/v2/top-headlines/sources";
  static const String articlesEndpoint = "/v2/everything";
  static const String apiKey = "b22c7ddc9750423fb10c90125c2cd85d";
  static Future<List<Source>?> getSources(CatagoryModel category) async {
    Uri url = Uri.https(baseUrl, sourcesEndpoint, {
      "apiKey": apiKey,
      "category": category.id,
    });

    final response = await http.get(url);
    final json = jsonDecode(response.body);
    SourcesResponse sourcesResponse = SourcesResponse.fromJson(json);
    return sourcesResponse.sources;
  }
  static Future<List<Article>?> getArticles(Source source) async {
    Uri url = Uri.https(baseUrl, articlesEndpoint, {
      "apiKey": apiKey,
      "sources": source.id,
    });

    final response = await http.get(url);
    final json = jsonDecode(response.body);
    Articlesresponse articlesresponse = Articlesresponse.fromJson(json);

    return articlesresponse.articles;
  }
}
