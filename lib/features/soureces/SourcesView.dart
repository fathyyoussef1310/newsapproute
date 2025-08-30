import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newsapp/features/Home/category/catagory_model.dart';
import 'package:newsapp/features/artiucle/ArticlesBuilder.dart';
import 'package:newsapp/features/soureces/SourcesBuilder.dart';
import 'package:newsapp/providers/sourcesProviders.dart';
import 'package:provider/provider.dart';
import '../../core/colorsMang.dart';
import '../../data/api_service/apiservise.dart';
import '../../data/models/sourcesresponse/source.dart';
import '../../providers/ArticleProvider.dart';
import '../artiucle/article.dart';
import '../artiucle/article_item.dart';
class SourcesView extends StatelessWidget {
  final CatagoryModel category;
  const SourcesView({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => sourcesProvider()..fetchSources(category),
        ),
        ChangeNotifierProvider(
          create: (_) => ArticleProvider(),
        ),
      ],
      child: Column(
        children: [
          Consumer<sourcesProvider>(
            builder: (context, sourceProvider, _) {
              if (sourceProvider!.isLoading) {
                return Center(child: CircularProgressIndicator());
              }
              if (sourceProvider.sources.isEmpty) {
                return Center(child: Text("No Sources Found"));
              }
              return DefaultTabController(
                length: sourceProvider.sources.length,
                child: TabBar(
                  onTap: (index) {
                    context.read<ArticleProvider>().fetchArticles(sourceProvider.sources[index]);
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
                  tabs: sourceProvider.sources
                      .map((s) => Tab(text: s.name))
                      .toList(),
                ),
              );
            },
          ),
          Consumer<ArticleProvider>(
            builder: (context, articleProvider, child) {
              if (articleProvider.isLoading) {
                return  Expanded(
                    child: Center(child: CircularProgressIndicator()));
              }
              if (articleProvider.articles.isEmpty) {
                return  Expanded(
                    child: Center(child: Text("No Articles Found",style: TextStyle(color:ColorsManager.blue00),)));
              }
              return Expanded(
                child: ListView.builder(
                  itemCount: articleProvider.articles.length,
                  itemBuilder: (context, index) =>
                      ArticleItem(article: articleProvider.articles[index]),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
