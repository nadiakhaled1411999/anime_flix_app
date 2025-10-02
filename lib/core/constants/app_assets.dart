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
  static const String narutoUzumaki = "${PngAssets.pngAssets}naruto_uzumaki.png";
static const String anime = "${PngAssets.pngAssets}anime.png";
  static const String luffy= "${PngAssets.pngAssets}luffy.png";
 static const String demon = "${PngAssets.pngAssets}demon.png";
static const String backGround = "${PngAssets.pngAssets}back_ground.png";


  // Icons SVG
//   static const String carSolidIcon = "${SvgAssets.svgAssets}car_solid.svg";
  static const String google = "${SvgAssets.svgAssets}Google.svg";
  static const String facebook = "${SvgAssets.svgAssets}facebook.svg";

// Video Assets
//   static const String testOnBoardingVideo =
//       "${VideoAssets.videoAssets}test.mp4";
}
