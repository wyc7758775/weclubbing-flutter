import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/services/pay_service.dart';
import 'package:fluwx/fluwx.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';

/// 控制器
class PayController extends GetxController with PayService {
  /// 构造
  PayController();

  /// 初始化
  void init() {
    // 初始化微信
    initFluWx();
    // 监听回调
    weChatResponseEventHandler.distinct((a, b) => a == b).listen((res) {
      if (res is WeChatAuthResponse) {}
    });
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 微信注册
  Future<void> initFluWx() async {
    await registerWxApi(
        appId: AppConfig.wxAppId, universalLink: AppConfig.wxUniversalLink);
  }

  /// 微信注册
  Future<void> payProduct() async {
    await registerWxApi(
        appId: AppConfig.wxAppId, universalLink: AppConfig.wxUniversalLink);
  }
}
