 import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:anime_flix_app/core/theming/app_colors.dart';
import 'package:anime_flix_app/core/theming/app_text_styles.dart';
import 'package:anime_flix_app/core/helpers/spacing.dart';

class UpgradePlanScreen extends StatelessWidget {
  const UpgradePlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(

          image: DecorationImage(
            image: AssetImage("assets/images/left_star.png"), // هتحتاج تضيف الصورة دي
            fit: BoxFit.cover,
          ),

          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.bgLight,
              Color.fromARGB(255, 54, 30, 211),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Section
                _buildHeader(),
                verticalSpace(40),

                // Plans Section
                _buildPlansSection(),

                Spacer(),

                // Continue Button
                _buildContinueButton(),
                verticalSpace(20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Upgrade Plan",
          style: AppTextStyles.font24BlackBold.copyWith(
            color: AppColors.textWhite, // نص أبيض على الخلفية الداكنة
          ),
        ),
        verticalSpace(16),
        Text(
          "Seamless Anime\nExperience, Ad-Free.",
          style: AppTextStyles.font22Blackbold.copyWith(
            color: AppColors.textWhite,
          ),
        ),
        verticalSpace(8),
        Text(
          "Enjoy unlimited anime streaming without interruptions.",
          style: AppTextStyles.font14Greysemibold.copyWith(
            color: AppColors.textGrey,
          ),
        ),
      ],
    );
  }

  Widget _buildPlansSection() {
    return Column(
      children: [
        // Monthly Plan
        _buildPlanCard(
          title: "Monthly",
          price: "\$5 USD / Month",
          includesFamilySharing: true,
        ),
        verticalSpace(20),

        // Annual Plan
        _buildPlanCard(
          title: "Annually",
          price: "\$50 USD / Year",
          includesFamilySharing: true,
        ),
      ],
    );
  }

  Widget _buildPlanCard({
    required String title,
    required String price,
    required bool includesFamilySharing,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.bgSurface.withOpacity(0.8), // شفاف شوية عشان الخلفية تظهر
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primaryLight.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.font16blacksemibold.copyWith(
              color: AppColors.textWhite,
            ),
          ),
          verticalSpace(8),
          Text(
            price,
            style: AppTextStyles.font14bluebold.copyWith(
              color: AppColors.primaryLight,
            ),
          ),
          verticalSpace(12),
          Row(
            children: [
              const Icon(
                Icons.check_circle,
                color: AppColors.primaryLight,
                size: 16,
              ),
              horizontalSpace(8),
              Text(
                "Include Family Sharing",
                style: AppTextStyles.font12GrayMedium.copyWith(
                  color: AppColors.textGrey,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContinueButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          padding: EdgeInsets.symmetric(vertical: 16.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          "Continue",
          style: AppTextStyles.font16WhiteBold,
        ),
      ),
    );

  }
}