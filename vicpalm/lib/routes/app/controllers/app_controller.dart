import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/app/services/app_service.dart';

/// 控制器
class AppController extends GetxController with AppService {
  /// 构造
  AppController();

  /// 初始化
  void init() {
    getAutoSSDID();
    getAutoSalt16();
    getAutoRsa();
    getConfig();
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }
}
