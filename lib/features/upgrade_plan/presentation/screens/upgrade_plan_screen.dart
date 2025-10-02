 import 'package:anime_flix_app/core/constants/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:anime_flix_app/core/theming/app_colors.dart';
import 'package:anime_flix_app/core/theming/app_text_styles.dart';
import 'package:anime_flix_app/core/helpers/spacing.dart';
import 'package:flutter_svg/svg.dart';



class UpgradePlanScreen extends StatefulWidget {
  const UpgradePlanScreen({super.key});

  @override
  State<UpgradePlanScreen> createState() => _UpgradePlanScreenState();
}

class _UpgradePlanScreenState extends State<UpgradePlanScreen> {
  bool isMonthlySelected = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLight,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
           AppColors.accent.withOpacity(0.9),
            AppColors.accent.withOpacity(0.5),
              AppColors.accent.withOpacity(0.1),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Stack(
          children: [
            Transform.translate(
              offset: Offset(-20, -20),
              child: SvgPicture.asset(
                'assets/svgs/left_star.svg',
                fit: BoxFit.cover,
                width: 300.w,
                height: 300.h,
              ),
            ),
            Positioned(
              top: 150.h,
              right: 0,
              child: SvgPicture.asset(
                'assets/svgs/right_star_1.svg',
                fit: BoxFit.cover,
                width: 300.w,
                height: 300.h,
              ),
            ),SafeArea(
        child: Stack(
          children: [
            // Main Content
            SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  verticalSpace(20),

                  // Header with Title
                  _buildHeader(),

                  verticalSpace(40),

                  // Illustration Section
                  _buildIllustration(),

                  verticalSpace(30),

                  // Title and Subtitle
                  _buildTitleSection(),

                  verticalSpace(40),

                  // Plans Section
                  _buildPlansSection(),

                  verticalSpace(30),

                  // Continue Button
                  _buildContinueButton(),

                  verticalSpace(20),
                ],
              ),
            ),

            // Close Button (Top Right)
            Positioned(
              top: 16.h,
              right: 16.w,
              child: _buildCloseButton(),
            ),
          ],
        ),
      ),
  ]))  );
  }

  Widget _buildHeader() {
    return Center(
      child: Text(
        "Upgrade Plan",
        style: AppTextStyles.font24BlackBold.copyWith(
          color: AppColors.bgDark,
        ),
      ),
    );
  }

  Widget _buildCloseButton() {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        width: 48.w,
        height: 48.h,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.close,
          color: AppColors.bgDark,
          size: 24.sp,
        ),
      ),
    );
  }

  Widget _buildIllustration() {
    return SizedBox(
      height: 280.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background circles
          Positioned(
            top: 40.h,
            left: 60.w,
            child: Container(
              width: 60.w,
              height: 60.h,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            bottom: 60.h,
            right: 80.w,
            child: Container(
              width: 80.w,
              height: 80.h,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: 120.h,
            right: 100.w,
            child: Container(
              width: 30.w,
              height: 30.h,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
            ),
          ),

Image.asset( AppAssets.rocket)
        ],
      ),
    );
  }

  Widget _buildTitleSection() {
    return Column(
      children: [
        Text(
          "Seamless Anime\nExperience, Ad-Free.",
          textAlign: TextAlign.center,
          style: AppTextStyles.font22Blackbold.copyWith(
            fontSize: 32.sp,
            color: AppColors.bgDark,
            height: 1.2,
          ),
        ),
        verticalSpace(12),
        Text(
          "Enjoy unlimited anime streaming without\ninterruptions.",
          textAlign: TextAlign.center,
          style: AppTextStyles.font14GraySemiBold.copyWith(
            fontSize: 16.sp,
            color: AppColors.textGrey,
          ),
        ),
      ],
    );
  }

  Widget _buildPlansSection() {
    return Column(
      children: [
        // Monthly Plan (Selected)
        _buildPlanCard(
          title: "Monthly",
          price: "\$5 USD",
          period: "/Month",
          isSelected: isMonthlySelected,
          onTap: () {
            setState(() {
              isMonthlySelected = true;
            });
          },
        ),

        verticalSpace(16),

        // Annual Plan (Not Selected)
        _buildPlanCard(
          title: "Annually",
          price: "\$50 USD",
          period: "/Year",
          isSelected: !isMonthlySelected,
          onTap: () {
            setState(() {
              isMonthlySelected = false;
            });
          },
        ),
      ],
    );
  }

  Widget _buildPlanCard({
    required String title,
    required String price,
    required String period,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.bgDark : Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon
            Container(
              width: 60.w,
              height: 60.h,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary.withOpacity(0.2)
                    : AppColors.bgLight,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child:Image.asset( AppAssets.vedio,height: 40.h,width: 40.w,)
            ),

            horizontalSpace(16),

            // Plan Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.font16BlackSemibold.copyWith(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.white : AppColors.bgDark,
                    ),
                  ),
                  verticalSpace(4),
                  Row(
                    children: [
                      Text(
                        price,
                        style: AppTextStyles.font16BlackSemibold.copyWith(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? Colors.white : AppColors.bgDark,
                        ),
                      ),
                      Text(
                        " $period",
                        style: AppTextStyles.font12GrayMedium.copyWith(
                          fontSize: 14.sp,
                          color: AppColors.textGrey,
                        ),
                      ),
                    ],
                  ),
                  verticalSpace(4),
                  Text(
                    "Include Family Sharing",
                    style: AppTextStyles.font12GrayMedium.copyWith(
                      fontSize: 14.sp,
                      color: AppColors.textGrey,
                    ),
                  ),
                ],
              ),
            ),

            // Selection Indicator
            Container(
              width: 28.w,
              height: 28.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.textGrey,
                  width: 2,
                ),
                color: isSelected ? AppColors.primary : Colors.transparent,
              ),
              child: isSelected
                  ? Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 16.sp,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContinueButton() {
    return SizedBox(
      width: double.infinity,
      height: 56.h,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          elevation: 0,
        ),
        child: Text(
          "Continue",
          style: AppTextStyles.font16WhiteBold.copyWith(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}