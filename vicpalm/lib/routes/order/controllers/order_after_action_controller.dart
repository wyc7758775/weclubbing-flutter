import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/order_action_after.dart';

import 'package:com_weclubbing_vicpalm/routes/order/services/order_make_service.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 售后控制器
class OrderAfterController extends GetxController with OrderMakeService {
  ///
  OrderAfterController();

  /// 订单code
  String orderCode = '';

  /// 当前售后类型
  String typeCode = '';

  /// 理由
  final _title = ''.obs;

  ///
  String get title => _title.value;

  ///
  set title(String value) {
    _title(value);
  }

  /// 描述
  String description = '';

  /// 实付金额
  final _finalPrice = '0'.obs;

  ///
  String get finalPrice => _finalPrice.value;

  ///
  set finalPrice(String value) {
    _finalPrice(value);
  }

  /// 扣除违约金
  final _damagePrice = '0'.obs;

  ///
  String get damagePrice => _damagePrice.value;

  ///
  set damagePrice(String value) {
    _damagePrice(value);
  }

  final _props = Get.arguments as OrderAfterActiveProps;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    initValue();
  }

  /// 初始化数据
  void initValue() {
    if (_props.orderInfo.items != null && _props.orderInfo.items!.isNotEmpty) {
      final OrderInfoItems orderItem = _props.orderInfo.items![_props.index];
      orderCode = orderItem.code.toString();

      _finalPrice(Util.getPriceInFen2yuan(orderItem.payPrice.toString()));
      if (orderItem.damagePrice != null && orderItem.typeCode == 'deposit') {
        _damagePrice(orderItem.damagePrice.toString());
        _finalPrice(Util.getPriceInFen2yuan(
            (orderItem.payPrice! - orderItem.damagePrice!).toString()));
      }
    }
  }

  /// 获取当前售后类型
  void getTypeCode(int index) {
    List<String> tempTypeCodes = ['return_order', 'refund_order'];
    typeCode = tempTypeCodes[index];
  }

  /// 获取当前标题
  String getTitle(int index) {
    List<String> tempTitles = [
      '尺寸规格和商品描述不符',
      '商品残缺/超过保质期/缺少部件',
      '发货时间过长/未发货',
      '其他'
    ];
    String tempTitle = tempTitles[index];
    return tempTitle;
  }

  /// 校验
  bool checkEmpty() {
    bool isPass = true;
    String tipString = '';
    if (typeCode == '') {
      tipString = '请选择售后类型';
      isPass = false;
    } else if (title.trim() == '') {
      tipString = '请选择退货的理由';
      isPass = false;
    }
    if (isPass != false) {
      DSToast.show(text: tipString);
    }
    DSToast.show(text: tipString);
    return isPass;
  }

  /// 提交售后
  void submitAfter() async {
    if (!checkEmpty()) return;
    try {
      await complainOrder(
        orderCode: orderCode,
        typeCode: typeCode,
        title: _title.value,
        description: description,
      );
      DSToast.show(text: '提交售后成功');
      Get.back<dynamic>();
    } catch (error) {
      DSToast.show(text: '提交失败');
      Logger().debug(error);
    }
  }
}
