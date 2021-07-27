import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

/// 控制器
class OrderMakeController extends GetxController {
  /// 初始化
  OrderMakeController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 是否使用会员卡充值抵扣
  final _useDiscount = false.obs;

  /// 是否使用会员卡充值抵扣
  bool get useDiscount => _useDiscount.value;

  /// 是否使用会员卡充值抵扣
  set useDiscount(bool value) {
    _useDiscount(value);
  }



}
