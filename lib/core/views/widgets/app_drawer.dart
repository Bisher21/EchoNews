import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utils/route/app_routes.dart';
import 'package:news_app/features/home/home_cubit/home_cubit.dart';

import '../../utils/theme/app_colors.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
              image: const DecorationImage(
                image: CachedNetworkImageProvider(
                  'https://images.unsplash.com/photo-1495020689067-958852a7765e?q=80&w=2070&auto=format&fit=crop',
                ),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(AppColors.black4, BlendMode.darken),
              ),
            ),
            currentAccountPicture: CircleAvatar(
              backgroundColor: AppColors.white,
              child: Icon(Icons.person, size: 40, color: Theme.of(context).primaryColor),
            ),
            accountName: const Text(
              "News App User",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            accountEmail: const Text("user@newsapp.com"),
          ),
          ListTile(
            leading: Icon(Icons.home_rounded, color:Theme.of(context).primaryColor),
            title: const Text(
              "Home",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.favorite_rounded, color: AppColors.redAccent),
            title: const Text(
              "Favorites",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            onTap: () async {
              // Close the drawer first, then navigate to favorites.
              Navigator.pop(context);

              // Capture HomeCubit before the async gap.
              final homeCubit = context.read<HomeCubit>();

              // Await the result: FavoritePage pops with `true` when at least
              // one item was removed so we know to refresh the home feed.
              final didRemove = await Navigator.pushNamed(
                context,
                AppRoutes.favoritePage,
              );

              if (didRemove == true) {
                // Re-fetch recommended news so isFavorite flags are up to date.
                homeCubit.getRecommendedNews();
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.person_rounded, color: AppColors.orange),
            title: const Text(
              "Profile",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            onTap: () {
              // Placeholder for profile
              Navigator.pop(context);
            },
          ),
          const Spacer(),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "v1.0.0",
              style: TextStyle(color: AppColors.grey, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}