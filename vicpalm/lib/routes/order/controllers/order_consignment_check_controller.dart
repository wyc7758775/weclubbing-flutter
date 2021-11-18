import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/order_consignment_check.dart';
import 'package:com_weclubbing_vicpalm/routes/order/services/order_make_service.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 商家 发货和核销
class OrderConsignmentCheck extends GetxController with OrderMakeService {
  ///
  OrderConsignmentCheck();

  ///  title text
  final _title = '发货'.obs;

  ///
  String get title => _title.value;

  ///
  set title(String value) {
    _title(value);
  }

  /// subtitle text
  final _labelTitle = '物流单号'.obs;

  ///
  String get labelTitle => _labelTitle.value;

  ///
  set labelTitle(String value) {
    _labelTitle(value);
  }

  ///  button text
  final _buttonText = '发布新建'.obs;

  ///
  String get buttonText => _buttonText.value;

  ///
  set buttonText(String value) {
    _buttonText(value);
  }

  /// get TextField return value
  final RxString _inputNumber = ''.obs;

  ///
  String get inputNumber => _inputNumber.value;

  ///
  set inputNumber(String value) {
    _inputNumber(value);
  }

  @override
  void onInit() {
    super.onInit();
    initValue();
  }

  /// init layout text
  void initValue() {
    if (Get.arguments['key'] == OrderConsignmentPageType.consignment) {
      _title('发货');
      _labelTitle('物流单号');
      _buttonText('发布新建');
    } else if (Get.arguments['key'] == OrderConsignmentPageType.checkQr) {
      _title('券码');
      _labelTitle('核销券码');
      _buttonText('提交确认');
    } else if (Get.arguments['key'] ==
        OrderConsignmentPageType.afterConsignment) {
      _title('上传寄回凭证');
      _labelTitle('退货物流单号');
      _buttonText('完成上传');
    }
  }

  /// get order array shift to ordersByString
  String getOrders() {
    OrderInfoEntity orders = Get.arguments['orderInfo'] as OrderInfoEntity;
    List<String> tempOrders = [];
    if (orders.items != null) {
      orders.items?.forEach((element) {
        tempOrders.add(element.code ?? '');
      });
    }
    return tempOrders.join(',');
  }

  /// consignment or check qr code
  void handleActive() async {
    if (Get.arguments['key'] == OrderConsignmentPageType.consignment) {
      updateTrackingStatus();
    } else if (Get.arguments['key'] == OrderConsignmentPageType.checkQr) {
      updateServiceStatus();
    } else if (Get.arguments['key'] ==
        OrderConsignmentPageType.afterConsignment) {
      updateAfterReply();
    }
  }

  /// update tracking status
  void updateTrackingStatus() async {
    try {
      if (_inputNumber.value.trim() == '') {
        throw '不能为空或者全部为空格';
      }
      final _result = await getHasTrack(num: _inputNumber.value);
      if (_result?.status == '查询异常') {
        throw _result?.msg ?? '数据异常';
      } else if ((_result?.apiSuccess ?? false) == false) {
        throw _result?.msg ?? '数据异常';
      }

      await submitTrackNumber(
          orderCodes: getOrders(), trackingNumber: _inputNumber.value);
      DSToast.show(text: '发货成功');
      Get.arguments['listController']?.refresh();
    } catch (error, stackTrace) {
      DSToast.show(text: error.toString());
      Logger().debug(
        'signOrder',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// update service goods status
  void updateServiceStatus() async {
    try {
      final _result = await checkQrOrder(orderCodes: getOrders());
      if (_result == null) {
        throw '订单异常';
      }
      DSToast.show(text: '核销成功');
      Get.arguments['listController']?.refresh();
    } catch (error, stackTrace) {
      DSToast.show(text: error.toString());
      Logger().debug(
        'signOrder',
        error: error,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  /// after reply
  void updateAfterReply() async {
    if (_inputNumber.value.trim() == '') {
      throw '不能为空或者全部为空格';
    }
    OrderInfoEntity orders = Get.arguments['orderInfo'] as OrderInfoEntity;
    Map<String, String> contentObj = {'content': _inputNumber.value};
    try {
      await afterSaleReplyOrder(
          afterSaleCode: orders.items?.first.afterSale?.code ?? '',
          typeCode: 'upload_return_info',
          content: contentObj);
      DSToast.show(text: '发货成功');
      Get.back<dynamic>();
    } catch (error, stackTrace) {
      DSToast.show(text: '提交物流单号失败');
      Logger().debug(
        'signOrder',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }
}
