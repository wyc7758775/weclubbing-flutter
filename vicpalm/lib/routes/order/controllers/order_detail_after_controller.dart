import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';

import 'order_controller.dart';

/// 订单合并支付
class OrderDetailAfterController extends GetxController {
  /// 初始化
  OrderDetailAfterController();

  /// 订单控制器
  final _orderController = Get.put(OrderController());

  /// 标题
  final _title = '退货退款'.obs;

  ///
  String get title => _title.value;

  ///
  set title(String value) {
    _title(value);
  }

  /// 退货/退款 理由
  final _reasonTitle = '退货理由'.obs;

  ///
  String get reasonTitle => _reasonTitle.value;

  ///
  set reasonTitle(String value) {
    _reasonTitle(value);
  }

  /// 实付金额
  final _finalPrice = 0.obs;

  ///
  int get finalPrice => _finalPrice.value;

  ///
  set finalPrice(int value) {
    _finalPrice(value);
  }

  /// 违约金
  final _damagePrice = 0.obs;

  ///
  int get damagePrice => _damagePrice.value;

  ///
  set damagePrice(int value) {
    _damagePrice(value);
  }

  /// 申请时间
  final _createTime = 0.obs;

  ///
  int get createTime => _createTime.value;

  ///
  set createTime(int value) {
    _createTime(value);
  }

  /// 理由
  final _reason = ''.obs;

  ///
  String get reason => _reason.value;

  ///
  set reason(String value) {
    _reason(value);
  }

  /// 描述
  final _describe = ''.obs;

  ///
  String get describe => _describe.value;

  ///
  set describe(String value) {
    _describe(value);
  }

  /// 初始化数据
  void initData() {
    super.onInit();
    OrderInfoItemsAfterSale? afterSale =
        _orderController.orderInfoEntity.items?.first.afterSale;
    if (afterSale != null) {}
  }

  /// 是否显示售后模块
  bool isShowAfterSale() {
    bool isShow = true;
    return isShow;
  }
}
