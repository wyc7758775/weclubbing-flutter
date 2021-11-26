import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/logistics_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/services/order_make_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/widgets/dialog/dialog.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

import 'order_controller.dart';
import 'order_status_controller.dart';

/// 订单详情售后控制器
class OrderDetailAfterController extends GetxController with OrderMakeService {
  /// 初始化
  OrderDetailAfterController();

  /// 订单控制器
  final _orderController = Get.find<OrderController>();

  /// orderItem 控制器
  final _orderItemController = Get.find<OrderItemController>();

  ///用户控制器
  final _userController = Get.find<UserController>();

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
  final _createTime = '0'.obs;

  ///
  String get createTime => _createTime.value;

  ///
  set createTime(String value) {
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

  /// 退货地址姓名
  final _name = ''.obs;

  ///
  String get name => _name.value;

  ///
  set name(String value) {
    _name(value);
  }

  /// 退货电话
  final _phone = ''.obs;

  ///
  String get phone => _phone.value;

  ///
  set phone(String value) {
    _phone(value);
  }

  /// 售后地址
  final _address = ''.obs;

  ///
  String get address => _address.value;

  ///
  set address(String value) {
    _address(value);
  }

  /// 物流信息第一页
  final _detail = '暂无物流信息'.obs;

  ///
  String get detail => _detail.value;

  ///
  set detail(String value) {
    _detail(value);
  }

  ///
  final _time = ''.obs;

  ///
  String get time => _time.value;

  ///
  set time(String value) {
    _time(value);
  }

  /// 物流信息
  final _expressList = LogisticsEntity().obs;

  ///
  LogisticsEntity get expressList => _expressList.value;

  ///
  set expressList(LogisticsEntity value) {
    _expressList(value);
  }

  ///
  final _hasLogistics = false.obs;

  ///
  bool get hasLogistics => _hasLogistics.value;

  ///
  set hasLogistics(bool value) {
    _hasLogistics(value);
  }

  /// 退货凭证缩放图
  final _images = <String>[].obs;

  ///
  List<String> get images => _images;

  ///
  set images(List<String> value) {
    _images(value);
  }

  /// 售后当前状态
  final _afterStatusText = ''.obs;

  ///
  String get afterStatusText => _afterStatusText.value;

  ///
  set afterStatusText(String value) {
    _afterStatusText(value);
  }

  ///
  OrderInfoItemsAfterSale? afterSale;

  /// 初始化数据
  @override
  void onInit() {
    super.onInit();
    initData();
  }

  /// 初始化数据
  void initData() {
    afterSale = _orderController.orderInfoEntity.items?.first.afterSale;
    if (afterSale != null) {
      getTitle();
      getBaseInfo();
      getAddressInfo();
      getImages();
      getAfterStatus();
      getAfterStatus();
    }
  }

  /// 获取当前售后类型
  void getTitle() {
    if (afterSale?.typeCode == 'return_order') {
      _title('退货退款');
      _reasonTitle('退货理由');
    } else {
      _title('申请退款');
      _reasonTitle('退款理由');
    }
  }

  /// 售后基本信息
  void getBaseInfo() {
    OrderInfoItems? orderItems = _orderController.orderInfoEntity.items?.first;
    _reason(afterSale?.title ?? '');
    _describe(afterSale?.description ?? '无');
    _finalPrice(orderItems?.totalPrice);
    // _createTime(afterSale?.createdTime);
    DateTime tempCreateTime =
        DateTime.fromMillisecondsSinceEpoch(afterSale?.createdTime ?? 0);
    _createTime(
        tempCreateTime.format(format: "yyyy-MM-dd HH:mm:ss").toString());
    if (orderItems?.typeCode == 'deposit') {
      _damagePrice(orderItems?.damagePrice);
      _finalPrice(
          (orderItems?.totalPrice ?? 0) - (orderItems?.damagePrice ?? 0));
    }
  }

  /// 是否显示售后模块
  bool isShowAfterSale() {
    bool isShow = false;
    if (afterSale != null && afterSale?.status != 6) {
      isShow = true;
    }
    return isShow;
  }

  /// 获取皮脸订单字符串
  String getAfterCode() {
    return afterSale?.code ?? '';
  }

  /// 获取当前退货地址信息
  void getAddressInfo() {
    if (afterSale?.replys == null && afterSale!.replys!.isEmpty) return;

    try {
      for (var element in afterSale!.replys!) {
        if (element.typeCode == 'store_agree') {
          Map<String, dynamic> contentObj =
              json.decode(element.content ?? '') as Map<String, dynamic>;
          if (contentObj['name'] != null) {
            _name(contentObj['name'] as String);
          }
          if (contentObj['phone'] != null) {
            _phone(contentObj['phone'] as String);
          }
          if (contentObj['address'] != null) {
            _address(contentObj['address'] as String);
          }
          break;
        }
      }
      for (var element in afterSale!.replys!) {
        if (element.typeCode == 'upload_return_info') {
          Map<String, dynamic> contentObj =
              json.decode(element.content ?? '') as Map<String, dynamic>;
          getAfterExpress(contentObj['content'] as String);
          break;
        }
      }
    } catch (error) {
      Logger().debug(
        'afterOrder',
        error: error,
      );
    }
  }

  /// 获取售后预览图
  void getImages() {
    if (afterSale?.url != null) {
      try {
        List<String> tempUrls =
            (json.decode(afterSale!.url!) as List<dynamic>? ?? <dynamic>[])
                .cast<String>();
        _images(tempUrls);
      } catch (error) {
        Logger().debug(
          'getImages',
          error: error,
        );
      }
    }
  }

  /// 获取售后当前状态
  void getAfterStatus() {
    var order = _orderController.orderInfoEntity;
    final OrderInfoItems orderItems = order.items![0];
    Map<String, Object> orderStatusText =
        _orderItemController.getOrderStatusText(
            status: 2,
            afterSaleStatus: order.items?.first.afterSale?.status ?? 0,
            afterSale: order.items?.first.afterSale,
            addressType: order.addressType ?? '',
            endPayTime: order.endPayTime,
            isSigned: order.isSigned,
            dueTime: order.dueTime,
            onshelfStoreCode: order.onshelfStoreCode,
            merchantCode: _userController.userInfo.merchantCode,
            storeCode: order.storeCode,
            trackingNumberExist: order.trackingNumberExist,
            typeCode: orderItems.typeCode ?? '',
            orderType: OrderBelongToType.user);

    final String tagText = orderStatusText['tagText'].toString();
    _afterStatusText(tagText);
  }

  /// 获取售后的数据
  Future<LogisticsEntity?> getAfterExpress(String code) async {
    try {
      LogisticsEntity _result = await getLogisticsInformation(code);
      if (_result.xList.isNotEmpty) {
        _detail(_result.xList.first.description);
        _time(_result.xList.first.time);
        _hasLogistics(true);
      }
      _expressList(_result);
    } catch (error) {
      Logger().debug(
        'afterOrder',
        error: error,
      );
    }
  }

  /// 用户取消申请售后
  void cancelAfter() {
    DSDialog.show(
        titleText: '取消申请',
        messageText: '是否取消申请',
        onConfirm: () async {
          final loadingFn = DSToast.show(type: DSToastType.loading);
          try {
            final _result =
                await cancelComplainOrder(afterSaleCode: getAfterCode());
            // todo: 取消成功之后拉去列表数据 以及刷新当前界面
            if (_result == null) {
              throw '订单状态异常';
            }
            DSToast.show(text: '申请成功');
          } catch (error, stackTrace) {
            DSToast.show(text: error.toString());
            Logger().debug(
              'afterOrder',
              error: error,
              stackTrace: stackTrace,
            );
          } finally {
            // listController?.refresh();
            await loadingFn();
          }
        });
  }
}
