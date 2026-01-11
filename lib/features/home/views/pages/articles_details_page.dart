import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/utils/theme/app_colors.dart';
import 'package:news_app/features/home/models/top_headlines_response_model.dart';
import 'package:news_app/features/home/views/pages/home_page.dart';

class ArticlesDetailsPage extends StatelessWidget {
  const ArticlesDetailsPage({required this.articles, super.key});

  final Articles articles;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: CustomAppBarWidget(
            onTap: () => Navigator.pop(context),
            icon: Icons.arrow_back,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: CustomAppBarWidget(
              onTap: () {},
              icon: Icons.bookmark_border,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: CustomAppBarWidget(onTap: () {}, icon: Icons.share),
          ),
        ],
      ),
      body: Stack(
        children: [
          // الخلفية - الصورة
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 0.50.sh, // ≈ 45% من الشاشة - يمكنك تعديلها (0.4 - 0.5)
            child: Image.network(
              articles.urlToImage ?? '',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                color: Colors.grey[300],
                child: const Icon(
                  Icons.broken_image,
                  size: 80,
                  color: Colors.grey,
                ),
              ),
            ),
          ),

          // تدرج لتغميق الجزء السفلي من الصورة
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 0.50.sh,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.65)],
                  stops: const [0.4, 1.0],
                ),
              ),
            ),
          ),

          // المحتوى الرئيسي
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 90.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.blue,
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: Text(
                          'General',
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall?.copyWith(color: Colors.white),
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        articles.title ?? 'No Title Available',
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                            ),
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        "${articles.source?.name ?? 'Unknown'} • ${articles.publishedAt?.substring(0, 10) ?? ''}",
                        style: Theme.of(
                          context,
                        ).textTheme.bodySmall?.copyWith(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 28.h),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24.r),
                        topRight: Radius.circular(24.r),
                      ),
                    ),
                    child: SingleChildScrollView(
                      padding: EdgeInsets.all(20.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 22.r,
                                backgroundImage: NetworkImage(
                                  articles.urlToImage ??
                                      'https://via.placeholder.com/150',
                                ),
                                onBackgroundImageError: (_, __) {},
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: Text(
                                  articles.source?.name ?? 'Unknown Source',
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 24.h),

                          Text(
                            articles.description ?? 'No description available',
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(height: 1.6, fontSize: 16.sp),
                          ),

                          SizedBox(height: 20.h),

                          if (articles.content != null &&
                              articles.content!.isNotEmpty)
                            Text(
                              articles.content!,
                              style: Theme.of(
                                context,
                              ).textTheme.bodyMedium?.copyWith(height: 1.6),
                            ),
                        ],
                      ),
                    ),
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
