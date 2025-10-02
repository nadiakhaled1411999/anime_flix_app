import 'package:anime_flix_app/core/constants/app_assets.dart';
import 'package:anime_flix_app/core/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1030), // الخلفية البنفسجي الغامق
      body: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              // صورة الانمي
              ClipRRect(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(32.r),
                  bottomRight: Radius.circular(32.r),
                ),
                child: Image.asset(
                  AppAssets.backGround,
                  height: 420.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              // اللوجو (خارج الصورة وطالع نصه لبره)
              Positioned(
                bottom: -50, // يخلي الدايرة طالعة لبره الصورة
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    width: 140.w,
                    height: 140.w,
                    decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                            image: AssetImage(AppAssets.demon))),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 40.h),

          // التصنيفات (Genres)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildGenreChip("Dark Fantasy"),
              SizedBox(width: 8.w),
              _buildGenreChip("Action"),
              SizedBox(width: 8.w),
              _buildGenreChip("Adventure"),
            ],
          ),

          SizedBox(height: 20.h),

          // الاحصائيات (Views, Clap, Seasons)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildInfo(Icons.visibility, "2.3M views"),
                _buildInfo(Icons.pan_tool_alt, "2K clap"),
                _buildInfo(Icons.movie, "4 Seasons"),
              ],
            ),
          ),

          SizedBox(height: 20.h),

          // وصف قصير
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Text(
              "Demon Slayer: Kimetsu no Yaiba follows Tanjiro Kamado, a boy who becomes a demon slayer...",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14.sp,
              ),
            ),
          ),

          const Spacer(),

          // الأزرار Preview + Watch Now
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: const Color(0xFF0D0520),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(24.r),
                topRight: Radius.circular(24.r),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, Routes.upGradePlanScreen);
                  },
                  child: _buildButton(Icons.play_circle_outline, "Preview",
                      Colors.white.withOpacity(0.3), Colors.white),
                ),
                _buildButton(Icons.visibility, "Watch Now",
                    Colors.deepPurpleAccent, Colors.white),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ويدجت لتصميم الـ Chip
  Widget _buildGenreChip(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        text,
        style: TextStyle(color: Colors.white, fontSize: 14.sp),
      ),
    );
  }

  // ويدجت للمعلومات (Views - Clap - Seasons)
  Widget _buildInfo(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: 18.sp),
        SizedBox(width: 6.w),
        Text(
          text,
          style: TextStyle(color: Colors.white70, fontSize: 14.sp),
        ),
      ],
    );
  }

  // ويدجت للأزرار
  Widget _buildButton(
      IconData icon, String text, Color bgColor, Color textColor) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 8.w),
        padding: EdgeInsets.symmetric(vertical: 14.h),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: textColor, size: 18.sp),
            SizedBox(width: 8.w),
            Text(
              text,
              style: TextStyle(
                  color: textColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
