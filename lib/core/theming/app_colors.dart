import 'dart:ui';

class AppColors {
  AppColors._();
  static final AppColors _instance = AppColors._();
  factory AppColors() => _instance;

  // PRIMARY COLORS (3)


  static const Color primaryLight = Color(0xFF6758FE);
  static const Color primaryDark = Color(0xFF2C1D50);

  // BACKGROUNDS (5)

  static const Color bgDark = Color(0xFF16103C);
static const Color primary = Color(0xFF5436F8);
  static const Color black1 = Color(0xFF18153F);
  static const Color black2 = Color(0xff1E1E1E);
  static const Color gray1 = Color(0xffA9A9A9);
static const Color gray2 = Color(0xffACACAC);
  static const Color bgLight = Color(0xFFF9F8FD);
  static const Color bgCard = Color(0xFF554A71);
  static const Color bgSurface = Color(0xFF454161);

  // TEXT (3)

  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textGrey = Color(0xFFAEADB5);
  static const Color textLight = Color(0xFFCBC4C4);

  // ACCENTS (3)

  static const Color accent = Color(0xFFD3D6FF);
  static const Color accentPurple = Color(0xFFA49AD8);
  static const Color accentGradient = Color(0xFFDEE3FF);

  // NEUTRAL (2)

  static const Color grey = Color(0xFFACACAC);
  static const Color greyLight = Color(0xFFCBC4C4);

  static var primaryBlue;
}
