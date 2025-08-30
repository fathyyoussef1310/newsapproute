import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:newsapp/features/Home/category/catagory_model.dart';
import 'package:newsapp/features/soureces/sources.dart';
import '../../core/colorsMang.dart';
import '../artiucle/Article.dart';
import '../artiucle/Article_item.dart';
class SourcesView extends StatelessWidget {
  final CatagoryModel category;
  SourcesView({super.key, required this.category});
  final List<Source> sources = [
    Source(id: "1", name: "BBC", description: "UK news", url: "https://bbc.com", category: "General", language: "En", country: "GB"),
    Source(id: "2", name: "CNN", description: "US news", url: "https://cnn.com", category: "General", language: "En", country: "US"),
    Source(id: "3", name: "Al Jazeera", description: "Middle East news", url: "https://aljazeera.com", category: "General", language: "Ar", country: "QA"),
  ];
  final List<Article> articles =
  [
    Article(source: Source(id: "1", name: "BBC", description: "UK news", url: "https://bbc.com", category: "General", language: "En", country: "GB"), author: "BBC Reporter", title: "Breaking News from BBC", description: "BBC world news headline", url: "https://bbc.com/article1", urlToImage: "https://picsum.photos/200/300", publishedAt: "2025-08-30", content: "BBC article content here"),
    Article(source: Source(id: "2", name: "CNN", description: "US news", url: "https://cnn.com", category: "General", language: "En", country: "US"), author: "CNN Reporter", title: "Top Story on CNN", description: "CNN news headline", url: "https://cnn.com/article1", urlToImage: "https://picsum.photos/200/300", publishedAt: "2025-08-29", content: "CNN article content here"),
    Article(source: Source(id: "3", name: "Al Jazeera", description: "Middle East news", url: "https://aljazeera.com", category: "General", language: "Ar", country: "QA"), author: "AJ Reporter", title: "Al Jazeera Top News", description: "Al Jazeera headline", url: "https://aljazeera.com/article1", urlToImage: "https://picsum.photos/200/300", publishedAt: "2025-08-28", content: "Al Jazeera article content here"),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: sources.length,
      child: Column(
        children: [
          TabBar(
            isScrollable: true,
            indicatorColor: ColorsManager.white,
            unselectedLabelStyle: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 14,),
            labelStyle: GoogleFonts.inter(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
            tabs: sources.map((source) => Tab(text: source.name)).toList(),
          ),
          Expanded(
            child: TabBarView(
              children: sources.map((source) {
                final sourceArticles = articles.where((a) => a.source.id == source.id).toList();
                return ListView.separated(
                  padding: EdgeInsets.all(8.w),
                  separatorBuilder: (context, index) => SizedBox(height: 10.h),
                  itemBuilder: (context, index) => ArticleItem(article: sourceArticles[index]),
                  itemCount: sourceArticles.length,
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
