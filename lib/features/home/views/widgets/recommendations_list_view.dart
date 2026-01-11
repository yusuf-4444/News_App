import 'package:flutter/material.dart';
import 'package:news_app/core/utils/route/app_routes.dart';
import 'package:news_app/features/home/models/top_headlines_response_model.dart';
import 'package:news_app/features/home/views/widgets/recommendations_list_view_item.dart';

class RecommendationsListView extends StatelessWidget {
  const RecommendationsListView({required this.articles, super.key});

  final List<Articles> articles;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: articles.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            Navigator.pushNamed(
              context,
              AppRoutes.details,
              arguments: articles[index],
            );
          },
          child: RecommendationsListViewItem(articles: articles, index: index),
        );
      },
    );
  }
}
