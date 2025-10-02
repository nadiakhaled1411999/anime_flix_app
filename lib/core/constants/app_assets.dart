mixin PngAssets {
  static const String pngAssets = "assets/images/";
}

mixin SvgAssets {
  static const String svgAssets = "assets/svg/";
}

mixin VideoAssets {
  static const String videoAssets = "assets/videos/";
}

class AppAssets with PngAssets, SvgAssets, VideoAssets {
  // Image PNG
//   static const String adsImage = "${PngAssets.pngAssets}ads.png";
  static const String detectiveConan =
      "${PngAssets.pngAssets}detective_conan.png";
  static const String hunterX = "${PngAssets.pngAssets}Hunter_x.png";
  static const String dragon = "${PngAssets.pngAssets}dragon.png";
  static const String gon = "${PngAssets.pngAssets}gon.png";
  static const String narutoUzumaki =
      "${PngAssets.pngAssets}naruto_uzumaki.png";
  static const String anime = "${PngAssets.pngAssets}anime.png";
  static const String luffy = "${PngAssets.pngAssets}luffy.png";
  static const String demon = "${PngAssets.pngAssets}demon.png";
  static const String backGround = "${PngAssets.pngAssets}back_ground.png";
  static const String rocket = "${PngAssets.pngAssets}rocket.png";
  static const String vedio = "${PngAssets.pngAssets}vedio.png";

  // Icons SVG
//   static const String carSolidIcon = "${SvgAssets.svgAssets}car_solid.svg";
static const String home1 = "${SvgAssets.svgAssets}home.svg";
static const String home2 = "${SvgAssets.svgAssets}12.svg";
  static const String search = "${SvgAssets.svgAssets}search.svg";
  static const String group = "${SvgAssets.svgAssets}Group.svg";
  static const String setting = "${SvgAssets.svgAssets}setting.svg";

// Video Assets
//   static const String testOnBoardingVideo =
//       "${VideoAssets.videoAssets}test.mp4";
}
