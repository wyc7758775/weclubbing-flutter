import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/services/cancel_merchant_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// 取消入驻
class CancelMerchantController extends GetxController
    with CancelMerchantService {
  ///
  CancelMerchantController();
  final _userController = Get.find<UserController>();

  /// 初始化
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    initData();
  }

  ///初始化数据
  void initData() async {}
}
