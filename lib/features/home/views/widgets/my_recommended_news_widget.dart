import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utils/route/app_routes.dart';
import 'package:news_app/core/utils/theme/app_colors.dart';
import 'package:news_app/core/models/news_response.dart';
import 'package:news_app/features/home/home_cubit/home_cubit.dart';
import 'package:news_app/features/home/views/widgets/recommended_news_item.dart';

import '../../../../core/models/article_model.dart';

class MyRecommendedNewsWidget extends StatelessWidget {
  final List<Article> articles;

  const MyRecommendedNewsWidget({super.key, required this.articles});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      itemCount: articles.length,
      itemBuilder: (context, index) {
        final article = articles[index];
        return RecommendedNewsItem(article: article);
      },
    );
  }
}


