import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/logistics_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/services/service.dart';
import 'package:flutter/services.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import 'order_controller.dart';

///物流控制器
class LogisticsController extends GetxController with OrderService {
  ///初始化
  LogisticsController();

  ///物流编号 172161073414  777038375497369
  final _code = '462071510619228'.obs;

  ///
  final _orderController = Get.find<OrderController>();

  ///获取物流编号
  String get code => _code.value;

  ///设置物流编号
  set code(String val) {
    _code(val);
  }

  /// 初始化
  @override
  Future<void> onInit() async {
    super.onInit();
    if (Get.arguments != null &&
        Get.arguments['orderLogisticsEntity'] != null) {
      _dataList(Get.arguments['orderLogisticsEntity'] as LogisticsEntity);
    } else {
      _dataList(_orderController.orerLogisticsEntity);
    }
    // code = Get.arguments.toString();
    // await getDate();
  }

  ///物流信息
  final _dataList = LogisticsEntity().obs;

  ///获取物流信息
  LogisticsEntity get dataList => _dataList.value;

  ///设置物流信息
  set dataList(LogisticsEntity val) {
    _dataList(val);
  }

  ///获取物流信息
  Future<void> getDate() async {
    // _dataList(await getLogisticsInformation(code));
  }

  ///复制copy
  void copy() {
    if (code.isNotEmpty) {
      Clipboard.setData(ClipboardData(text: code));
      DSToast.show(text: '复制成功');
    } else {
      DSToast.show(text: '物流编号为空');
    }
  }
}
