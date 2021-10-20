import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_storage/services/service.dart';

/// 控制器
class WBStorageController extends GetxController with WBStorageService {
  /// 初始化
  WBStorageController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    // autoGetMerchantClerkListFromServer();
  }
}
