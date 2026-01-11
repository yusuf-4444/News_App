import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/utils/route/app_routes.dart';
import 'package:news_app/core/utils/theme/app_colors.dart';
import 'package:news_app/features/home/home_cubit/home_cubit.dart';
import 'package:news_app/features/home/views/widgets/custom_carousel_slider.dart';
import 'package:news_app/features/home/views/widgets/headlines.dart';
import 'package:news_app/features/home/views/widgets/recommendations_list_view.dart';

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
      create: (context) => HomeCubit()
        ..fetchTopHeadlines()
        ..fetchRecommendations(),
      child: SafeArea(
        child: Scaffold(
          key: _scaffoldKey,
          appBar: AppBar(
            scrolledUnderElevation: 0,
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: Padding(
              padding: const EdgeInsets.only(left: 8),
              child: CustomAppBarWidget(
                onTap: () {
                  _scaffoldKey.currentState!.openDrawer();
                },
                icon: Icons.menu,
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: CustomAppBarWidget(
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.search);
                  },
                  icon: Icons.search,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: CustomAppBarWidget(
                  onTap: () {},
                  icon: Icons.notifications,
                ),
              ),
            ],
          ),
          drawer: Drawer(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: DrawerHeader(
                    decoration: const BoxDecoration(
                      color: AppColors.primaryColor,
                    ),
                    child: Text(
                      'News App',
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.home),
                  title: Text(
                    'Home',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                Divider(color: Colors.grey.shade400),
                ListTile(
                  leading: const Icon(Icons.favorite),
                  title: Text(
                    'Favorites',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, AppRoutes.favorites);
                  },
                ),
                Divider(color: Colors.grey.shade400),
              ],
            ),
          ),
          body: Builder(
            builder: (context) {
              final cubit = BlocProvider.of<HomeCubit>(context);
              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      const HeadLines(
                        title: 'Breaking News',
                        description: 'See All',
                      ),
                      SizedBox(height: 16.h),
                      SizedBox(
                        height: 280.h,
                        child: BlocBuilder<HomeCubit, HomeState>(
                          bloc: cubit,
                          buildWhen: (previous, current) =>
                              current is TopHeadlinesSuccess ||
                              current is TopHeadlinesError ||
                              current is TopHeadlinesLoading,
                          builder: (context, state) {
                            if (state is TopHeadlinesLoading) {
                              return const Center(
                                child: CircularProgressIndicator.adaptive(),
                              );
                            }
                            if (state is TopHeadlinesError) {
                              return Center(child: Text(state.errorMessage));
                            }
                            if (state is TopHeadlinesSuccess) {
                              return CustomCarouselSlider(
                                articles: state.articles,
                              );
                            }
                            return const SizedBox.shrink();
                          },
                        ),
                      ),
                      SizedBox(height: 16.h),
                      const HeadLines(
                        title: 'Recommendation',
                        description: 'See All',
                      ),
                      SizedBox(height: 16.h),

                      BlocBuilder<HomeCubit, HomeState>(
                        bloc: cubit,
                        buildWhen: (previous, current) =>
                            current is RecommendationsSuccess ||
                            current is RecommendationsError ||
                            current is RecommendationsLoading,
                        builder: (context, state) {
                          if (state is RecommendationsLoading) {
                            return const Center(
                              child: CircularProgressIndicator.adaptive(),
                            );
                          }
                          if (state is RecommendationsError) {
                            return Center(child: Text(state.errorMessage));
                          }
                          if (state is RecommendationsSuccess) {
                            return RecommendationsListView(
                              articles: state.articles,
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class CustomAppBarWidget extends StatelessWidget {
  const CustomAppBarWidget({
    required this.onTap,
    required this.icon,
    super.key,
  });

  final VoidCallback onTap;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.grey2),
      child: IconButton(onPressed: onTap, icon: Icon(icon)),
    );
  }
}
