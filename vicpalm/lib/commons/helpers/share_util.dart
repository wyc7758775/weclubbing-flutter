import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:fluwx/fluwx.dart' as fluwx;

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
  void init() {
    // initFluWx();
  }

  /// 初始化
  Future<void> initFluWx() async {
    await fluwx.registerWxApi(
        appId: AppConfig.wxAppId,
        doOnAndroid: true,
        doOnIOS: true,
        universalLink: AppConfig.wxUniversalLink);
    final result = await fluwx.isWeChatInstalled;
    print("is installed $result");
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
}
