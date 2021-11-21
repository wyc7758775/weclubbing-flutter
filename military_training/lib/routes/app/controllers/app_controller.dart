import 'package:military_training/commons/get_x/get_x.dart';

import 'package:military_training/routes/app/services/app_service.dart';

/// 控制器
class AppController extends GetxController with AppService {
  /// 构造
  AppController();

  /// 初始化
  void init() {
    getAutoRsa();
    getConfig();
    getOssSts();
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }
}
