import 'package:anime_flix_app/core/routing/app_router.dart';
import 'package:anime_flix_app/core/theming/app_colors.dart';
import 'package:anime_flix_app/core/theming/font_family.dart';
import 'package:anime_flix_app/features/home/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AnimeFlixApp extends StatelessWidget {
  const AnimeFlixApp({super.key});

  @override
  Widget build(BuildContext context) {
    final AnimeFlixAppRouter router = AnimeFlixAppRouter();
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
          fontFamily:FontFamilies.interFamily ,
          primaryColor: AppColors.primary,
          scaffoldBackgroundColor: Colors.white,
        ),
          home: const HomeScreen(),
          onGenerateRoute: router.generateRoute,
        );
      },
    );
  }
}
