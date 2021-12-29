import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/services/merchant_card_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

/// 构造
class MyTicketController extends GetxController with MerchantCardService {
  /// 构造
  MyTicketController();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  ///  读优惠券列表
  Future<void> getData() async {
    getMyCoupon(
        userCode: _userController.userInfo.code ?? "",
        price: '0',
        storeCode: '');
  }
}
