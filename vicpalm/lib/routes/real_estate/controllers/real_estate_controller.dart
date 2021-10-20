import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/services/company_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// 控制器
class RealEstateController extends GetxController with CompanyService {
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
    // getMerchantInfo();
    // getSourceList(storeCode: _userController.userInfo.merchantCode!);
    getEstateList(storeCode: _userController.userInfo.merchantCode!);
  }
}
