import 'package:anime_flix_app/core/routing/routes.dart';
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

                  // Category chips
                  SizedBox(
                    height: 40.h,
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

                  // Anime cards
                  SizedBox(
                    height: 280.h,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      separatorBuilder: (_, __) => SizedBox(width: 16.w),
                      itemBuilder: (context, index) {
                        return  GestureDetector(
onTap: (){
Navigator.pushNamed(context, Routes.detailsScreen);
},
                          child: AnimeCard(
                            title: index % 2 == 0 ? "Detective Conan" : "Hunter x Hunter",
                            genre: index % 2 == 0 ? "Mystery" : "Adventure",
                            image: AssetImage(
                              index % 2 == 0
                                  ?  AppAssets.detectiveConan
                                  : AppAssets.hunterX,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 20.h),

                  // Top Characters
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
                            index == 0||index==4
                                ?AppAssets.gon
                                : index == 1
                                    ?AppAssets.narutoUzumaki
                                    : index == 2
                                        ?AppAssets.luffy
                                        :  AppAssets.anime,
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

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_outlined),
            label: 'Library',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.language),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: 'Settings',
          ),
        ],
      ),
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
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : AppColors.primary,
          fontWeight: FontWeight.w600,
        ),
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
            height: 220.h,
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
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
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
                          style: AppTextStyles.font12GrayMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 8.h),

          Text(
            title,
            style: AppTextStyles.font16bluebold,
          ),
          Text(
            genre,
            style: AppTextStyles.font16bluebold,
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

  const _CharacterCard({required this.name, required this.anime, required this.image});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 40.r,
          backgroundImage: image,
        ),
        SizedBox(height: 8.h),
        Text(name, style: AppTextStyles.font14BlackBold),
        Text(anime, style: AppTextStyles.font12GrayMedium),
      ],
    );
  }
}
