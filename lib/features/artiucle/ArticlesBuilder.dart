import 'package:flutter/material.dart';
import 'package:newsapp/data/api_service/apiservise.dart';
import 'package:newsapp/data/models/articleresponse/Article.dart';
import 'package:newsapp/data/models/sourcesresponse/source.dart';
import 'package:newsapp/features/artiucle/Article_item.dart';

class Articlesbuilder extends StatelessWidget {
  const Articlesbuilder({super.key,required this.Source,});
  final Source;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Article>?>
      (
        future: ApiService.getArticles(Source),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return  Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return  Center(child: Text("Something went wrong"));
          }
          List<Article>articleslist =snapshot.data?? [];
        return Expanded(
            child: ListView.builder(itemBuilder: (context,index)=>ArticleItem(article: articleslist[index],),
              itemCount: articleslist.length,
            ),
        );
        }
          );
  }
}
