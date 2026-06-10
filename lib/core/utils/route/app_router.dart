import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/utils/route/app_routes.dart';
import 'package:news_app/features/favorite/views/pages/favorite_page.dart';
import 'package:news_app/features/home/views/pages/article_details_page.dart';
import 'package:news_app/features/home/views/pages/home_page.dart';
import 'package:news_app/features/search/views/pages/search_page.dart';
import 'package:news_app/features/splash/views/splash_screen.dart';

import '../../models/article_model.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return PageRouteBuilder(
          settings: settings,
          transitionDuration: Duration.zero,
          pageBuilder: (_, _, _) => const SplashScreen(),
        );
      case AppRoutes.home:
        return CupertinoPageRoute(
          builder: (_) => const HomePage(),
          settings: settings,
        );
      case AppRoutes.articleDetails:
        final article = settings.arguments as Article;
        return CupertinoPageRoute(
          builder: (_) => ArticleDetailsPage(article: article),
          settings: settings,
        );
      case AppRoutes.search:
        return CupertinoPageRoute(
          builder: (_) => SearchPage(),
          settings: settings,
        );
      case AppRoutes.favoritePage:
        return CupertinoPageRoute(
          builder: (_) => FavoritePage(),
          settings: settings,
        );
      default:
        return CupertinoPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text("No page has been found")),
          ),
          settings: settings,
        );
    }
  }
}
