import 'package:im_flutter_sdk/im_flutter_sdk.dart';

import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';

import 'package:com_weclubbing_vicpalm/routes/im/services/im_service.dart';

/// 控制器
class IMController extends GetxController
    with IMService
    implements EMConnectionListener {
  /// 初始化
  IMController();

  /// 初始化
  Future<void> init() async {
    await getIMAuth();
    // getSelfIMInfo();
    // 配置环信
    final options = EMOptions(appKey: AppConfig.easeMobAppKey);
    final config = EMPushConfig();
    // 配置推送信息
    config
      ..enableAPNs('')
      ..enableFCM('')
      ..enableHWPush()
      ..enableMeiZuPush('', '')
      ..enableMiPush('', '')
      ..enableOppPush('', '')
      ..enableVivoPush();
    options.pushConfig = config;
    // 初始化环信
    await EMClient.getInstance.init(options);
    EMClient.getInstance.addConnectionListener(this);
  }

  /// 账号是否可用
  bool get accountAvailable => imAuth.userId != null && imAuth.password != null;

  /// 环信 id
  String? get id => EMClient.getInstance.currentUsername;

  /// 环信 版本
  String? get version => EMClient.getInstance.flutterSDKVersion;

  /// 环信是否登录
  final connected = EMClient.getInstance.connected.obs;

  /// 错误代码
  int? errorCode;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化
  @override
  void onClose() {
    super.onClose();
    EMClient.getInstance.removeConnectionListener(this);
  }

  /// 连接成功
  @override
  void onConnected() {
    connected(true);
    errorCode = null;
  }

  /// 连接失败
  @override
  void onDisconnected(int? code) {
    connected(false);
    errorCode = code;
  }

  /// 登录环信
  Future<bool> signInEaseMod() async {
    if (accountAvailable) {
      try {
        await EMClient.getInstance.login(
          imAuth.userId!,
          imAuth.password!,
        );
        return true;
      } catch (error, stackTrace) {
        Logger().debug(
          'signInEaseMod',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
    return false;
  }

  /// 退出环信
  Future<bool> signOutEaseMod() async {
    try {
      return (await EMClient.getInstance.logout()) ?? false;
    } catch (error, stackTrace) {
      Logger().debug(
        'signOutEaseMod',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }
}
