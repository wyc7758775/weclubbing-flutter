import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/home/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/services/cancel_merchant_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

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

  ///注销企业
  Future<bool> logoutMerchant() async {
    final result = await cancelMerchant();
    if (result) {
      DSToast.show(text: '获取验证码成功');
    } else {
      DSToast.show(text: '获取验证码失败');
    }
    return result;
  }

  ///
  void logoutFinal(String captcha) async {
    final result = await cancelConfirm(captcha);
    if (result) {
      DSToast.show(text: '注销成功');
      _userController.refresh();

      /// 退出
      Get.until((route) {
        return Get.currentRoute == HomePageKeys.home;
      });
    } else {
      DSToast.show(text: '注销失败');
    }
  }
}
