import 'package:anime_flix_app/core/helpers/spacing.dart';
import 'package:anime_flix_app/core/theming/app_colors.dart';
import 'package:anime_flix_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.h,
      width: double.infinity,
      decoration: BoxDecoration(color: AppColors.textWhite),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  'assets/svgs/home.svg',
                  width: 24.w,
                  height: 24.h,
                ),
                horizontalSpace(4),
                Text(
                  'Home',
                  style: AppTextStyles.font14WhiteSemibold.copyWith(
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
          ),
          SvgPicture.asset('assets/svgs/12.svg', width: 24.w, height: 24.h),
          SvgPicture.asset('assets/svgs/search.svg', width: 24.w, height: 24.h),
          SvgPicture.asset('assets/svgs/Group.svg', width: 24.w, height: 24.h),
          SvgPicture.asset(
            'assets/svgs/setting.svg',
            width: 24.w,
            height: 24.h,
          ),
        ],
      ),
    );
  }
}