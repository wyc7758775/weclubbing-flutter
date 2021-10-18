import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/services/relai_estate_servoces.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// 控制器
class RealEstateController extends GetxController with RealEstateServices {
  /// 初始化
  RealEstateController();

  final _userController = UserController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    getElitesCount(
        merchantCode: _userController.userInfo.merchantCode,
        userId: _userController.userId);
  }
}
