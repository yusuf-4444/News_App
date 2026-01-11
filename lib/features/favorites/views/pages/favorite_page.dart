import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utils/route/app_routes.dart' show AppRoutes;
import 'package:news_app/features/favorites/favorite_cubit.dart/favorite_cubit.dart';
import 'package:news_app/features/home/views/widgets/recommendations_list_view_item.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites'), centerTitle: true),
      body: BlocBuilder<FavoriteCubit, FavoriteState>(
        bloc: BlocProvider.of<FavoriteCubit>(context),
        buildWhen: (previous, current) =>
            current is FavoriteSuccess ||
            current is FavoriteLoading ||
            current is FavoriteError ||
            current is FavoriteEmpty,
        builder: (context, state) {
          if (state is FavoriteLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is FavoriteError) {
            return Center(child: Text(state.message));
          }
          if (state is FavoriteEmpty) {
            return const Center(child: Text('No Favorites'));
          } else if (state is FavoriteSuccess) {
            return Padding(
              padding: const EdgeInsets.all(20.0),
              child: ListView.separated(
                itemCount: state.articles.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.details,
                        arguments: state.articles[index],
                      );
                    },
                    child: RecommendationsListViewItem(
                      articles: state.articles,
                      index: index,
                    ),
                  );
                },
                separatorBuilder: (context, index) => const Divider(),
              ),
            );
          }
          return Container();
        },
      ),
    );
  }
}
