import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/utils/route/app_routes.dart';
import 'package:news_app/core/utils/theme/app_colors.dart';
import 'package:news_app/features/home/models/top_headlines_response_model.dart';
import 'package:news_app/features/home/views/widgets/recommendations_list_view_item.dart';
import 'package:news_app/features/search/sarch_cubit/search_cubit.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  List<Articles> dummySearchResults = [];

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: Row(
                children: [
                  // زر الرجوع
                  IconButton(
                    icon: const Icon(Icons.arrow_back_rounded),
                    onPressed: () => Navigator.pop(context),
                  ),
                  SizedBox(width: 4.w),

                  // الحقل + الزر مع بعض في container واحد
                  Expanded(
                    child: Container(
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: AppColors.grey2,
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _searchController,
                              textInputAction: TextInputAction.search,
                              decoration: InputDecoration(
                                hintText: 'Search by title',
                                hintStyle: TextStyle(
                                  color: Colors.grey.shade600,
                                ),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                ),
                              ),
                              onFieldSubmitted: (value) =>
                                  _performSearch(value.trim()),
                            ),
                          ),
                          // الزر داخل نفس الحاوية
                          Padding(
                            padding: EdgeInsets.only(right: 8.w),
                            child: BlocBuilder<SearchCubit, SearchState>(
                              bloc: BlocProvider.of<SearchCubit>(context),
                              buildWhen: (previous, current) =>
                                  current is SearchLoading ||
                                  current is SearchError ||
                                  current is SearchSuccess,
                              builder: (context, searchState) {
                                if (searchState is SearchLoading) {
                                  return const IconButton(
                                    icon: Icon(
                                      Icons.search_rounded,
                                      color: AppColors.grey,
                                    ),
                                    onPressed: null,
                                  );
                                }
                                return IconButton(
                                  icon: Icon(
                                    Icons.search_rounded,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  onPressed: () => _performSearch(
                                    _searchController.text.trim(),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            BlocBuilder<SearchCubit, SearchState>(
              bloc: BlocProvider.of<SearchCubit>(context),
              buildWhen: (previous, current) =>
                  current is SearchSuccess ||
                  current is SearchError ||
                  current is SearchLoading,
              builder: (context, state) {
                if (state is SearchLoading) {
                  return const Expanded(
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                if (state is SearchError) {
                  return Expanded(child: Center(child: Text(state.message)));
                }

                if (state is SearchSuccess) {
                  dummySearchResults = state.articles;
                }

                return Expanded(child: _buildSearchResultArea());
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchResultArea() {
    if (dummySearchResults.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 80.w,
              color: Colors.grey.shade400,
            ),
            SizedBox(height: 16.h),
            Text(
              'Start typing to search',
              style: TextStyle(
                fontSize: 16.sp,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Find articles, topics, authors...',
              style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade500),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      itemCount: dummySearchResults.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            Navigator.pushNamed(
              context,
              AppRoutes.details,
              arguments: dummySearchResults[index],
            );
          },
          child: RecommendationsListViewItem(
            articles: dummySearchResults,
            index: index,
          ),
        );
      },
    );
  }

  void _performSearch(String query) {
    if (query.isEmpty) {
      setState(() => dummySearchResults.clear());
      return;
    }

    BlocProvider.of<SearchCubit>(context).search(query);
  }
}
