import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/services/settle_in_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// 分布支付控制器
class StepInfoController extends GetxController with SettleInService {
  ///
  StepInfoController();

  final _userController = Get.find<UserController>();

  ///  初始化
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }
}
