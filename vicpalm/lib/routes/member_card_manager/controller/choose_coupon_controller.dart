import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/coupon_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/services/coupon_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

///  选择优惠券控制器
class ChooseCouponController extends GetxController with CouponService {
  ///  构造
  ChooseCouponController();

  final _userController = Get.find<UserController>();

  ///  用户选中的下标
  final _userChoose = 0.obs;

  ///  用户要充值的金额
  final _price = 0.obs;

  ///  get set
  int get price => _price.value;
  set price(int value) {
    _price(value);
  }

  ///  get set
  int get userChoose => _userChoose.value;
  set userChoose(int value) {
    _userChoose(value);
  }

  ///  初始化
  @override
  void onInit() {
    super.onInit();
  }

  ///  获取预充值券
  Future<List<CouponList>> getPreCharge({required String storeCode}) async {
    return await getPreChangeCouponList(
        userCode: _userController.userInfo.code ?? "",
        storeCode: storeCode,
        price: price.toString());
  }
}
