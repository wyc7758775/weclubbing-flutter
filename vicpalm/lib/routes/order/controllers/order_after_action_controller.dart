import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/order_action_after.dart';

import 'package:com_weclubbing_vicpalm/routes/order/services/order_make_service.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

import 'order_status_controller.dart';

/// 售后控制器
class OrderAfterController extends GetxController with OrderMakeService {
  ///
  OrderAfterController();

  /// 订单控制器
  final _orderController = Get.find<OrderController>();

  /// 订单状态
  /// orderItem 控制器
  final _orderItemController = Get.find<OrderItemController>();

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

  /// 当前上传的图片
  final _albumUrlList = <String>[].obs;

  ///
  List<String> get albumUrlList => _albumUrlList;

  ///
  set albumUrlList(List<String> value) {
    _albumUrlList(value);
  }

  /// 保存已经上传的图片 oss的回调url
  List<String> uploadAlbumUrlList = <String>[];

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

      // todo: 虚拟商品的这个payPrice是0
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
    List<String> tempTypeCodes = ['refund_order', 'return_order'];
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

  /// 获取当前售后类型
  List<String> getOptionsList() {
    List<String> tempOptions = ['申请仅退款 (仅退款，不寄回商品)'];

    if (_props.orderInfo.items != null && _props.orderInfo.items!.isNotEmpty) {
      if (Util.getGoodsTypeText(
                  _props.orderInfo.items?.first.typeCode as String) ==
              'EntityProduct' &&
          _orderItemController.isTakeGoodStatus(
              _props.orderInfo.status, _props.orderInfo.trackingNumberExist)) {
        tempOptions = ['申请仅退款 (仅退款，不寄回商品)', '退货退款 (寄回商品退款)'];
      } else {
        getTypeCode(0);
      }
    }

    return tempOptions;
  }

  /// 保存上传oss的回调url
  void saveImagesByOss(List<FileInfo>? value) {
    if (value == null || value.isEmpty) return;
    // 这个回调是只要成功就返回一次，而且有时候不成功也会返回
    for (var element in value) {
      if (element.url != null &&
          element.url != '' &&
          !uploadAlbumUrlList.contains(element.url)) {
        uploadAlbumUrlList.add(element.url ?? '');
      }
    }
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
    if (isPass == false) {
      DSToast.show(text: tipString);
    }
    return isPass;
  }

  /// 提交售后
  void submitAfter() async {
    if (!checkEmpty()) return;
    print('当前售后类型：${typeCode}');
    return;
    try {
      await complainOrder(
          orderCode: orderCode,
          typeCode: typeCode,
          title: _title.value,
          description: description,
          url: json.encode(uploadAlbumUrlList));
      DSToast.show(text: '提交售后成功');
      Get.back<dynamic>();
    } catch (error) {
      DSToast.show(text: '提交失败');
      Logger().debug(error);
    } finally {
      _orderController.refresh();
      _orderController.currentListController.refresh();
    }
  }
}
