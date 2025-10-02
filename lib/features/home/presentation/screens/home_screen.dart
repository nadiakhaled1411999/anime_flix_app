import 'package:anime_flix_app/core/routing/routes.dart';
import 'package:anime_flix_app/features/home/presentation/widgets/bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:anime_flix_app/core/theming/app_colors.dart';
import 'package:anime_flix_app/core/theming/app_text_styles.dart';
import 'package:anime_flix_app/core/constants/app_assets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE9E6FB),
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Where Anime Comes Alive",
                    style: AppTextStyles.font24BlackBold,
                  ),
                  SizedBox(height: 16.h),


                  SizedBox(
                    height: 32.h,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: const [
                        _CategoryChip(label: "All", isSelected: true),
                        _CategoryChip(label: "Popular"),
                        _CategoryChip(label: "Trending"),
                        _CategoryChip(label: "New Releases"),
                        _CategoryChip(label: "Top Rated"),
                      ],
                    ),
                  ),

                  SizedBox(height: 20.h),


                  SizedBox(
                    height: 280.h,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      separatorBuilder: (_, __) => SizedBox(width: 16.w),
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, Routes.detailsScreen);
                          },
                          child: AnimeCard(
                            title: index % 2 == 0
                                ? "Detective Conan"
                                : "Hunter x Hunter",
                            genre: index % 2 == 0 ? "Mystery" : "Adventure",
                            image: AssetImage(
                              index % 2 == 0
                                  ? AppAssets.detectiveConan
                                  : AppAssets.hunterX,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 20.h),


                  Text(
                    "Top Characters",
                    style: AppTextStyles.font24BlackBold,
                  ),
                  SizedBox(height: 16.h),
                  SizedBox(
                    height: 140.h,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      separatorBuilder: (_, __) => SizedBox(width: 16.w),
                      itemBuilder: (context, index) {
                        return _CharacterCard(
                          name: index == 0
                              ? "Gon Freecss"
                              : index == 1
                                  ? "Naruto Uzumaki"
                                  : index == 2
                                      ? "Luffy"
                                      : "Character $index",
                          anime: index == 0
                              ? "Hunter x Hunter"
                              : index == 1
                                  ? "Naruto"
                                  : index == 2
                                      ? "One Piece"
                                      : "Unknown",
                          image: AssetImage(
                            index == 0 || index == 4
                                ? AppAssets.gon
                                : index == 1
                                    ? AppAssets.narutoUzumaki
                                    : index == 2
                                        ? AppAssets.luffy
                                        : AppAssets.anime,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),


      bottomNavigationBar:BottomNavBar()
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  const _CategoryChip({required this.label, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 10.w),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Center(
        child: Text(label,
            style: AppTextStyles.font14WhiteBold.copyWith(
              color: isSelected ? Colors.white : AppColors.primary,
            )),
      ),
    );
  }
}

class AnimeCard extends StatelessWidget {
  final String title;
  final String genre;
  final ImageProvider image;

  const AnimeCard({
    required this.title,
    required this.genre,
    required this.image,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 230.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              image: DecorationImage(image: image, fit: BoxFit.cover),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.star, color: Colors.blue, size: 14.sp),
                        SizedBox(width: 4.w),
                        Text(
                          "5.0",
                          style: AppTextStyles.font12blackSemibold,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 8.h),
          Center(
            child: Text(
              title,
              style: AppTextStyles.font14BlackBold,
            ),
          ),
          Center(
            child: Text(
              genre,
              style: AppTextStyles.font12GrayMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class _CharacterCard extends StatelessWidget {
  final String name;
  final String anime;
  final ImageProvider image;

  const _CharacterCard(
      {required this.name, required this.anime, required this.image});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 42.r,
          backgroundImage: image,
        ),
        SizedBox(height: 8.h),
        Text(name, style: AppTextStyles.font16BlackSemibold),
        Text(anime, style: AppTextStyles.font14GraySemiBold),
      ],
    );
  }
}
