import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:newsapp/data/models/sourcesresponse/SourcesResponse.dart%20.dart';
import 'package:newsapp/data/models/sourcesresponse/source.dart';
import 'package:newsapp/features/Home/category/catagory_model.dart';

class ApiService {
  static const  String Baseurl="newsapi.org";
  static const  String Enpoint="/v2/top-headlines";
  Future<List<Source>?>getSources(CatagoryModel catagory)async
  {
    try{
      Uri url=Uri.https(
        Baseurl,
        Enpoint,
        {
          "category": catagory.name,
          "apiKey": "b22c7ddc9750423fb10c90125c2cd85d",
        },
      );
      http.Response Response = await http.get(url);
      var json=jsonDecode(Response.body);
      SourcesResponse response=SourcesResponse.fromJson(json);
      return response.sources;
    } catch (e){
      throw Exception("Exception occurred: $e");
    }
  }

}