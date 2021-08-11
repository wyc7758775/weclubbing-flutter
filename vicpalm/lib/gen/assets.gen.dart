/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

import 'package:flutter/widgets.dart';

class $AssetsFontsGen {
  const $AssetsFontsGen();

  String get demoIndex => 'assets/fonts/demo_index.html';
  String get iconfont => 'assets/fonts/iconfont.ttf';
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  AssetGenImage get bbb => const AssetGenImage('assets/images/bbb.png');
  AssetGenImage get bg => const AssetGenImage('assets/images/bg.png');
  AssetGenImage get channelCheckInProcessBg =>
      const AssetGenImage('assets/images/channel_check_in_process_bg.png');
  AssetGenImage get checkInServiceBg =>
      const AssetGenImage('assets/images/check_in_service_bg.png');
  AssetGenImage get icLauncherAndroid =>
      const AssetGenImage('assets/images/ic_launcher_android.png');
  AssetGenImage get icLauncherIos =>
      const AssetGenImage('assets/images/ic_launcher_ios.jpg');
  AssetGenImage get iconSearch =>
      const AssetGenImage('assets/images/icon_search.png');
  AssetGenImage get mainStoreCheckInProcessBg =>
      const AssetGenImage('assets/images/main_store_check_in_process_bg.png');
  AssetGenImage get merchantCheckInProcessBg =>
      const AssetGenImage('assets/images/merchant_check_in_process_bg.png');
  AssetGenImage get merchantEnterBtn =>
      const AssetGenImage('assets/images/merchant_enter_btn.png');
  AssetGenImage get officeCheckInProcessBg =>
      const AssetGenImage('assets/images/office_check_in_process_bg.png');
  AssetGenImage get ultimateCheckInProcessBg =>
      const AssetGenImage('assets/images/ultimate_check_in_process_bg.png');
}

class Assets {
  Assets._();

  static const $AssetsFontsGen fonts = $AssetsFontsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage extends AssetImage {
  const AssetGenImage(String assetName) : super(assetName);

  Image image({
    Key? key,
    ImageFrameBuilder? frameBuilder,
    ImageLoadingBuilder? loadingBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? width,
    double? height,
    Color? color,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = false,
    bool isAntiAlias = false,
    FilterQuality filterQuality = FilterQuality.low,
  }) {
    return Image(
      key: key,
      image: this,
      frameBuilder: frameBuilder,
      loadingBuilder: loadingBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      width: width,
      height: height,
      color: color,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      filterQuality: filterQuality,
    );
  }

  String get path => assetName;
}
