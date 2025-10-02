import 'dart:ui';

import 'package:anime_flix_app/core/helpers/font_weight_helper.dart';
import 'package:anime_flix_app/core/routing/route_export.dart';
import 'package:anime_flix_app/core/theming/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextStyles {

  static TextStyle font24BlackBold = TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeightHelper.bold,
    color: AppColors.black1,
  );
  static TextStyle font14bluebold = TextStyle(
    fontSize: 14,
    fontWeight: FontWeightHelper.bold,
    color: AppColors.primaryBlue,
  );
  static TextStyle font12blackSemibold = const TextStyle(
    fontSize: 12,
    fontWeight: FontWeightHelper.semiBold,
    color: AppColors.black2,
  );
  static TextStyle font14WhiteSemibold = const TextStyle(
    fontSize: 14,
    fontWeight: FontWeightHelper.semiBold,
    color: Colors.white,
  );
  static TextStyle font16WhiteBold = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeightHelper.bold,
    color: Colors.white,
  );
  static TextStyle font16bluebold = TextStyle(
    fontSize: 16,
    fontWeight: FontWeightHelper.bold,
    color: AppColors.primaryBlue,
  );
  static TextStyle font16BlackSemibold = const TextStyle(
    fontSize: 16,
    fontWeight: FontWeightHelper.semiBold,
    color: AppColors.black1,
  );
  static TextStyle font14GraySemiBold = const TextStyle(
    fontSize: 14,
    fontWeight: FontWeightHelper.semiBold,
    color: AppColors.gray2,
  );
  static TextStyle font14BlackBold = const TextStyle(
    fontSize: 14,
    fontWeight: FontWeightHelper.bold,
    color: AppColors.black1,
  );
  static TextStyle font12GrayMedium = TextStyle(
    fontSize: 12,
    fontWeight: FontWeightHelper.medium,
    color: AppColors.gray1,
  );
  static TextStyle font14WhiteBold = TextStyle(
    fontSize: 14,
    fontWeight: FontWeightHelper.bold,
    color: Colors.white,
  );
  static TextStyle font12WhiteMedium = TextStyle(
    fontSize: 12,
    fontWeight: FontWeightHelper.medium,
    color: Colors.white,
  );
  static TextStyle font14WhiteMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeightHelper.medium,
    color: AppColors.accent,
  );
  static TextStyle font22Blackbold = TextStyle(
    fontSize: 22,
    fontWeight: FontWeightHelper.bold,
    color: Colors.black,
  );
  static TextStyle font14GrayBlueMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeightHelper.medium,
    color: AppColors.bgLight,
  );
}
