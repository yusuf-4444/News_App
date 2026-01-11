import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/utils/theme/app_colors.dart';
import 'package:news_app/features/favorites/favorite_cubit.dart/favorite_cubit.dart';
import 'package:news_app/features/home/models/top_headlines_response_model.dart';

class RecommendationsListViewItem extends StatelessWidget {
  const RecommendationsListViewItem({
    required this.articles,
    required this.index,
    super.key,
  });

  final List<Articles> articles;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: CachedNetworkImage(
                  imageUrl:
                      articles[index].urlToImage ??
                      'https://developers.elementor.com/docs/assets/img/elementor-placeholder-image.png',
                  height: 160.h,
                  width: 140.w,
                  fit: BoxFit.cover,
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
              ),
              PositionedDirectional(
                top: 10,
                end: 5,
                child: BlocBuilder<FavoriteCubit, FavoriteState>(
                  bloc: BlocProvider.of<FavoriteCubit>(context),
                  buildWhen: (previous, current) =>
                      current is FavoriteSuccess ||
                      current is FavoriteLoading ||
                      current is FavoriteError,
                  builder: (context, state) {
                    if (state is FavoriteLoading) {
                      return const CircularProgressIndicator.adaptive();
                    } else if (state is FavoriteError) {
                      return InkWell(
                        onTap: () => {
                          BlocProvider.of<FavoriteCubit>(
                            context,
                          ).toggleFavorite(articles[index]),
                        },
                        child: Container(
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                          child: const Padding(
                            padding: EdgeInsets.all(4.0),
                            child: Icon(
                              Icons.favorite_outline,
                              color: AppColors.primaryColor,
                              size: 20,
                            ),
                          ),
                        ),
                      );
                    } else if (state is FavoriteSuccess) {
                      if (state.articles.contains(articles[index])) {
                        return InkWell(
                          onTap: () => {
                            BlocProvider.of<FavoriteCubit>(
                              context,
                            ).toggleFavorite(articles[index]),
                          },
                          child: Container(
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                            ),
                            child: const Padding(
                              padding: EdgeInsets.all(4.0),
                              child: Icon(
                                Icons.favorite,
                                color: AppColors.red,
                                size: 20,
                              ),
                            ),
                          ),
                        );
                      } else {
                        return InkWell(
                          onTap: () => {
                            BlocProvider.of<FavoriteCubit>(
                              context,
                            ).toggleFavorite(articles[index]),
                          },
                          child: Container(
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                            ),
                            child: const Padding(
                              padding: EdgeInsets.all(4.0),
                              child: Icon(
                                Icons.favorite_outline,
                                color: AppColors.primaryColor,
                                size: 20,
                              ),
                            ),
                          ),
                        );
                      }
                    }
                    return InkWell(
                      onTap: () => {
                        BlocProvider.of<FavoriteCubit>(
                          context,
                        ).toggleFavorite(articles[index]),
                      },
                      child: Container(
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        child: const Padding(
                          padding: EdgeInsets.all(4.0),
                          child: Icon(
                            Icons.favorite_outline,
                            color: AppColors.primaryColor,
                            size: 20,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  articles[index].publishedAt!.substring(0, 10),
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall!.copyWith(color: Colors.grey),
                ),
                SizedBox(height: 10.h),
                Text(
                  articles[index].title ?? '',
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall!.copyWith(fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 15.h),
                Text(
                  articles[index].source?.name ?? '',
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
