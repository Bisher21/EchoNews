import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utils/route/app_routes.dart';
import 'package:news_app/core/views/widgets/app_bar_button.dart';
import 'package:news_app/core/views/widgets/app_drawer.dart';
import 'package:news_app/features/home/home_cubit/home_cubit.dart';
import '../widgets/my_carousel_slider.dart';
import '../widgets/my_recommended_news_widget.dart';
import '../widgets/title_headline_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = HomeCubit();
        cubit.getTopHeadlines();
        cubit.getRecommendedNews();
        return cubit;
      },
      child: Scaffold(
        key: _scaffoldKey,
        drawer: AppDrawer(),

        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,

          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: AppBarButton(
              onTap: () {
                _scaffoldKey.currentState!.openDrawer();
              },
              icon: Icons.menu,
            ),
          ),
          actions: [
            AppBarButton(
              onTap: () {
                Navigator.of(context).pushNamed(AppRoutes.search);
              },
              icon: Icons.search,

            ),
            const SizedBox(width: 10.0),
            AppBarButton(
              onTap: () {},
              icon: Icons.notifications_outlined,

            ),
            const SizedBox(width: 12.0),
          ],
        ),
        body: Builder(
          builder: (context) {
            final homeCubit = BlocProvider.of<HomeCubit>(context);
            return SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    TitleHeadlineWidget(title: "Breaking News", onTap: () {}),
                    SizedBox(
                      height: 280,
                      child: BlocBuilder<HomeCubit, HomeState>(
                        bloc: homeCubit,
                        buildWhen: (previous, current) =>
                            current is TopHeadlineLoading ||
                            current is TopHeadlineLoaded ||
                            current is TopHeadlineError,
                        builder: (context, state) {
                          if (state is TopHeadlineLoading) {
                            return Center(
                              child: CircularProgressIndicator.adaptive(),
                            );
                          }
                          if (state is TopHeadlineError) {
                            return Center(child: Text(state.message));
                          }
                          if (state is TopHeadlineLoaded) {
                            return MyCarouselSlider(
                              articles: state.articles ?? [],
                            );
                          } else {
                            return const SizedBox.shrink();
                          }
                        },
                      ),
                    ),
                    TitleHeadlineWidget(title: "Recommendation", onTap: () {}),
                    BlocBuilder<HomeCubit, HomeState>(
                      bloc: homeCubit,
                      buildWhen: (previous, current) =>
                          current is RecommendedNewsLoading ||
                          current is RecommendedNewsLoaded ||
                          current is RecommendedNewsError,
                      builder: (context, state) {
                        if (state is RecommendedNewsLoading) {
                          return Center(
                            child: CircularProgressIndicator.adaptive(),
                          );
                        }
                        if (state is RecommendedNewsError) {
                          return Center(child: Text(state.message));
                        }
                        if (state is RecommendedNewsLoaded) {
                          return MyRecommendedNewsWidget(
                            articles: state.articles ?? [],
                          );
                        } else {
                          return const SizedBox.shrink();
                        }
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
