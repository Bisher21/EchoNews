import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/models/news_response.dart';
import 'package:news_app/core/utils/route/app_routes.dart';

import '../../../../core/models/article_model.dart';
import '../../../../core/utils/theme/app_colors.dart';

class FavoriteArticleWidget extends StatelessWidget {
  final Article article;
  final VoidCallback? onDelete;

  const FavoriteArticleWidget({
    super.key,
    required this.article,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.articleDetails,
          arguments: article,
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              Row(
                children: [
                  Hero(
                    tag: article.url ?? '',
                    child: CachedNetworkImage(
                      imageUrl: article.urlToImage ?? '',
                      width: 130,
                      height: 130,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(color: Colors.grey[200]),
                      errorWidget: (context, url, error) => Container(
                        width: 130,
                        height: 130,
                        color: Colors.grey[200],
                        child: const Icon(Icons.broken_image, color: Colors.grey),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            article.source?.name ?? 'Unknown',
                            style: TextStyle(
                              fontSize: 12,
                              color: Theme.of(context).primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            article.title ?? '',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              height: 1.3,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              const Icon(Icons.access_time, size: 14, color: AppColors.grey),
                              const SizedBox(width: 4),
                              Text(
                                article.publishedAt?.split('T')[0] ?? '',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              if (onDelete != null)
                Positioned(
                  top: 5,
                  right: 5,
                  child: IconButton(
                    onPressed: onDelete,
                    icon: const Icon(Icons.favorite, color: AppColors.red),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
