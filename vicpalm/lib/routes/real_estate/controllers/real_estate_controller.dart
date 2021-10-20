import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/merchant_info.dart';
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
  Future<void> init() async {}

  /// 获取企业详情
  Future<void> getMerchant(
      {required String merchantCode, Rx<CompanyInfo>? info}) async {
    final temp = await getMerchantInfo(code: merchantCode);
    if (info != null) {
      info(temp);
    }
  }
}
