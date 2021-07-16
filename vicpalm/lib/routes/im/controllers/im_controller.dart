import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/im/services/im_service.dart';

/// 控制器
class IMController extends GetxController with IMService {
  /// 初始化
  IMController();

  /// 初始化
  Future<void> init() async {
    getIMAuth();
    getSelfIMInfo();
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }
}
