import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/features/favorite/favorite_cubit/favorite_cubit.dart';
import '../../../../core/utils/theme/app_colors.dart';
import '../widgets/favorite_article_widget.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => FavoriteCubit()..getFavoriteItems(),
        child: Builder(

          builder: (context) => PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, _) {
              if (didPop) return;
              final cubit = context.read<FavoriteCubit>();
              Navigator.of(context).pop(cubit.didRemoveAny);
            },
            child: Scaffold(
              backgroundColor: Colors.grey.shade50,
              appBar: AppBar(
                title: const Text(
                  'My Favorites',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                centerTitle: true,
                elevation: 0,
                backgroundColor: Colors.transparent,
              ),
              body: BlocListener<FavoriteCubit, FavoriteState>(
                listener: (context, state) {
                  if (state is FavoriteItemRemoved) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Article removed from favorites'),
                        backgroundColor: AppColors.redAccent,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                },
                child: BlocBuilder<FavoriteCubit, FavoriteState>(
                  builder: (context, state) {
                    if (state is FavoriteLoading || state is RemovingFavoriteItem) {
                      return const Center(child: CircularProgressIndicator.adaptive());
                    } else if (state is FavoriteError) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.error_outline, size: 60, color: Colors.redAccent),
                            const SizedBox(height: 16),
                            Text(state.message),
                          ],
                        ),
                      );
                    } else if (state is FavoriteLoaded) {
                      final articles = state.articles ?? [];
                      if (articles.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(30),
                                decoration: BoxDecoration(
                                  color: Colors.red.shade50,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.favorite_border_rounded,
                                  size: 80,
                                  color: Colors.red.shade200,
                                ),
                              ),
                              const SizedBox(height: 24),
                              Text(
                                'No favorites yet',
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.grey.shade800,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Your bookmarked articles will appear here',
                                style: TextStyle(color: AppColors.grey, fontSize: 16),
                              ),
                            ],
                          ),
                        );
                      }
                      return ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        itemCount: articles.length,
                        itemBuilder: (context, index) {
                          final article = articles[index];
                          return FavoriteArticleWidget(
                            article: article,
                            onDelete: () {
                              context.read<FavoriteCubit>().removeFavorite(article);
                            },
                          );
                        },
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ),
            ),
          ),
        ));
    }
}