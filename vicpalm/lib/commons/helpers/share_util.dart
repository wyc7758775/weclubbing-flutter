import 'dart:io';
import 'dart:typed_data';

import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:fluwx/fluwx.dart' as fluwx;
import 'package:fluwx/fluwx.dart';

///[WXScene.SESSION]会话
///[WXScene.TIMELINE]朋友圈
///[WXScene.FAVORITE]收藏
enum WXScene {
  ///
  SESSION,

  ///
  TIMELINE,

  ///
  FAVORITE,
}

/// 分享工具
class ShareUtil {
  static final ShareUtil _instance = ShareUtil._internal();

  /// 工厂方法
  factory ShareUtil() {
    return _instance;
  }

  ShareUtil._internal() {
    init();
  }

  /// 初始化
  void init() {}

  /// 初始化
  Future<void> initFluWx() async {
    await fluwx.registerWxApi(
        appId: AppConfig.wxAppId,
        doOnAndroid: true,
        doOnIOS: true,
        universalLink: AppConfig.wxUniversalLink);
    await fluwx.isWeChatInstalled;
  }

  /// 分享
  void share() {
    // if(shareInfo == null) return;
    /// 分享到好友
    final model = fluwx.WeChatShareWebPageModel(
      "https://www.baidu.com/",
      title: "分享标题",
      thumbnail: fluwx.WeChatImage.network(CardCommon.squareImage),
      scene: fluwx.WeChatScene.SESSION,
    );

    fluwx.shareToWeChat(model);
  }

  /// 分享链接
  void shareLink({
    required String link,
    required String title,
    String? image,
    Uint8List? source,
    String? imagePath,
    WXScene scene = WXScene.SESSION,
  }) {
    assert(imagePath == null || image == null);

    final model = fluwx.WeChatShareWebPageModel(
      link,
      title: title,
      thumbnail: getWeChatImage(image, imagePath, source),
      scene: fluwx.WeChatScene.values[scene.index],
    );

    fluwx.shareToWeChat(model);
  }

  /// 分享图片
  void shareImage({
    String? image,
    String? imagePath,
    Uint8List? source,
    String? title,
    String? description,
    WXScene scene = WXScene.SESSION,
  }) {
    assert(imagePath != null || image != null || source != null);

    late fluwx.WeChatImage thumbnail;
    if (image != null) {
      thumbnail = image.startsWith("http")
          ? fluwx.WeChatImage.network(image)
          : fluwx.WeChatImage.asset(image);
    } else if (imagePath != null) {
      thumbnail = fluwx.WeChatImage.file(File(imagePath));
    } else if (source != null) {
      thumbnail = fluwx.WeChatImage.binary(source);
    }

    final model = fluwx.WeChatShareImageModel(
      thumbnail,
      description: description,
      title: title,
      scene: fluwx.WeChatScene.values[scene.index],
    );

    fluwx.shareToWeChat(model);
  }

  /// 分享视频
  void shareVideo({
    required String videoUrl,
    String? title,
    String? description,
    String? image,
    String? imagePath,
    Uint8List? source,
    WXScene scene = WXScene.SESSION,
  }) {
    assert(imagePath == null || image == null);
    final model = fluwx.WeChatShareVideoModel(
      videoUrl: videoUrl,
      title: title,
      description: description,
      thumbnail: getWeChatImage(image, imagePath, source),
      scene: fluwx.WeChatScene.values[scene.index],
    );

    fluwx.shareToWeChat(model);
  }

  /// 分享音乐
  void shareMusic({
    required String musicUrl,
    String? title,
    String? description,
    String? image,
    String? imagePath,
    Uint8List? source,
    WXScene scene = WXScene.SESSION,
  }) {
    final model = fluwx.WeChatShareMusicModel(
      musicUrl: musicUrl,
      title: title,
      description: description,
      thumbnail: getWeChatImage(image, imagePath, source),
      scene: fluwx.WeChatScene.values[scene.index],
    );

    fluwx.shareToWeChat(model);
  }

  /// 分享小程序
  void shareMiniProgram({
    required String webPageUrl,
    required String userName,
    String? path,
    String? title,
    String? description,
    String? image,
    String? imagePath,
    Uint8List? source,
  }) {
    final model = fluwx.WeChatShareMiniProgramModel(
      webPageUrl: webPageUrl,
      userName: userName,
      path: webPageUrl,
      title: title,
      description: description,
      thumbnail: getWeChatImage(image, imagePath, source),
      miniProgramType: WXMiniProgramType.PREVIEW,
    );

    fluwx.shareToWeChat(model);
  }

  /// 获取图片
  fluwx.WeChatImage? getWeChatImage(
    String? image,
    String? imagePath,
    Uint8List? source,
  ) {
    fluwx.WeChatImage? thumbnail;
    if (image != null) {
      thumbnail = image.startsWith("http")
          ? fluwx.WeChatImage.network(image)
          : fluwx.WeChatImage.asset(image);
    } else if (imagePath != null) {
      thumbnail = fluwx.WeChatImage.file(File(imagePath));
    } else if (source != null) {
      thumbnail = fluwx.WeChatImage.binary(source);
    } else {
      thumbnail = null;
    }

    return thumbnail;
  }
}
