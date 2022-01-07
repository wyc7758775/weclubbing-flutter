import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';
import 'package:com_weclubbing_vicpalm/routes/address/pages/receiving_address_page.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/im/pages/chat_detail.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/string_value.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/customer_order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/logistics_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_profit_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/pages/detail/order_details.dart';
import 'package:com_weclubbing_vicpalm/routes/order/services/order_make_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import 'order_batch_pay_controller.dart';
import 'order_status_controller.dart';

/// 控制器
class OrderController extends GetxController with OrderMakeService {
  /// 初始化
  OrderController();

  ///用户控制器
  final _userController = Get.find<UserController>();

  /// orderitem 控制器
  final _orderItemController = Get.put(OrderItemController());

  /// 合并订单模块
  final _orderPayController = Get.find<OrderBatchPayController>();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 搜索列表控制器
  final searchListController = DSListController<OrderInfoEntity>();

  /// 列表的数据
  final goodsListController = DSListController<OrderInfoEntity>();

  ///
  final allGoodsListController = DSListController<OrderInfoEntity>();

  /// 当前的订单列表
  final _currentListController = DSListController<OrderInfoEntity>().obs;

  ///
  DSListController<OrderInfoEntity> get currentListController =>
      _currentListController.value;

  ///
  set currentListController(DSListController<OrderInfoEntity> value) {
    _currentListController(value);
  }

  /// 当前界面的Tab
  final _orderPages = <Widget>[].obs;

  ///
  List<Widget> get orderPages => _orderPages;

  ///
  set orderPages(List<Widget> list) {
    _orderPages(list);
  }

  /// 当前tabIndex
  final _tabIndex = 0.obs;

  /// 当前tabIndex  0:全部,1:待支付，2:待核销,3:待发货,4:待收货,5:售后
  int get tabIndex => _tabIndex.value;

  /// 当前tabIndex
  set tabIndex(int value) {
    _tabIndex(value);
  }

  /// 订单页码
  final _pageIndex = 1.obs;

  /// 订单页码
  int get pageIndex => _pageIndex.value;

  /// 订单页码
  set pageIndex(int value) {
    _pageIndex(value);
  }

  /// 关键字
  final _keyword = "".obs;

  /// 当前关键字
  String get keyword => _keyword.value;

  /// 设置关键字
  set keyword(String value) {
    _keyword(value);
  }

  /// 当前订单的界面 用户订单 - 商家订单
  final _currentOrderType = 'customer'.obs;

  ///
  String get currentOrderType => _currentOrderType.value;

  ///
  set currentOrderType(String value) {
    _currentOrderType(value);
  }

  /// 订单列表
  final _orderList = <OrderInfoEntity>[].obs;

  /// 订单列表
  List<OrderInfoEntity> get orderList => _orderList;

  /// 订单列表
  set orderList(List<OrderInfoEntity> value) {
    _orderList(value);
  }

  /// 订单详情
  final _orderInfoEntity = OrderInfoEntity().obs;

  /// 获取订单详情
  OrderInfoEntity get orderInfoEntity => _orderInfoEntity.value;

  /// 设置订单详情
  set orderInfoEntity(OrderInfoEntity value) {
    _orderInfoEntity(value);
  }

  /// 物流信息
  final _orderLogisticsEntity = LogisticsEntity().obs;

  /// 获取物流信息
  LogisticsEntity get orerLogisticsEntity => _orderLogisticsEntity.value;

  /// 设置物流信息
  set orerLogisticsEntity(LogisticsEntity value) {
    _orderLogisticsEntity(value);
  }

  /// 根据订单code 查询订单详情
  Future<void> getOrderInfo(String code) async {
    late OrderInfoEntity _orderInfo;
    _orderInfo = await getOrderInfoByCode(code);

    _orderInfoEntity(_orderInfo);

    for (var i in _orderInfo.variables!) {
      if (i.keyName == 'tracking_number') {
        var _result = await getLogisticsInformation(i.value!);
        _orderLogisticsEntity(_result);
      }
    }
  }

  /// 客户完成订单
  Future<void> finish(String code) async {
    if (_userController.userInfo.id != null) {
      await finishOrder(code);
    } else {
      DSToast.show(text: '用户ID为空，请先登录');
    }
  }

  /**
   *  订单信息
   */

  /// 1.获取商家信息: 商家名字和商家图片 - 用户名字或者商家信息
  Map<String, String> getMerchantInfo(OrderBelongToType orderBelongTo) {
    Map<OrderBelongToType, String> merchantIcons = {
      OrderBelongToType.business: _orderInfoEntity.value.user?.headimg ?? '',
      OrderBelongToType.user:
          _orderInfoEntity.value.onshelfStore?.bgUrls![0] ?? ''
    };
    Map<OrderBelongToType, String> merchantNames = {
      OrderBelongToType.business: _orderInfoEntity.value.user?.nickname ?? '',
      OrderBelongToType.user: _orderInfoEntity.value.onshelfStore?.name ?? ''
    };
    return {
      'merchantIcon': merchantIcons[orderBelongTo] as String,
      'merchantName': merchantNames[orderBelongTo] as String
    };
  }

  /// 下拉刷新订单详情
  Future<void> refresh() async {
    final _props = Get.arguments as OrderDetailProps;
    await getOrderInfo(_props.code.toString());
  }

  /// 获取商品总价
  String getTotalPrice() {
    int tempPrice = 0;
    for (var item in _orderInfoEntity.value.items!) {
      tempPrice += (item.price! * item.num!);
    }
    return Util.getPriceInFen2yuan(tempPrice.toString());
  }

  /// 获取运费
  String getCarriagePrice() {
    String carriage = _orderInfoEntity.value.carriage.toString();
    if (carriage == '0') {
      carriage = '免邮';
    }

    return carriage == '免邮' ? carriage : Util.getPriceInFen2yuan(carriage);
  }

  /// 获取总金额
  Map<String, String> getFinalPrice() {
    String orderTotalPrice = _orderInfoEntity.value.totalPrice.toString();
    String finalPayPrice = _orderInfoEntity.value.payPrice.toString();

    return {
      'orderTotalPrice': Util.getPriceInFen2yuan(orderTotalPrice),
      'payTotalPrice': Util.getPriceInFen2yuan(finalPayPrice)
    };
  }

  /// 获取分享优惠
  String getDiscountsCoupons() {
    int discountsAmount = 0;
    for (var element in _orderInfoEntity.value.items!) {
      discountsAmount += element.discountsAmount ?? 0;
    }
    return Util.getPriceInFen2yuan(discountsAmount.toString());
  }

  /// 获取使用券
  String getVipCoupons() {
    int tempVipCoupons = 0;
    _orderInfoEntity.value.items?.forEach((orderItem) {
      if (orderItem.coupons != null && orderItem.coupons!.isNotEmpty) {
        for (int i = 0; i < orderItem.coupons!.length; i++) {
          if (orderItem.coupons != null &&
              orderItem.coupons![i].typeCode == 'vip_pay') {
            tempVipCoupons += orderItem.coupons![i].value ?? 0;
          }
        }
      }
    });
    return Util.getPriceInFen2yuan(tempVipCoupons.toString());
  }

  /// 获取预充值抵扣
  String getBalance() {
    int tempBalance = 0;
    for (var element in _orderInfoEntity.value.items!) {
      if (element.balanceAmount!.isNaN) {
        tempBalance += element.balanceAmount!;
      }
    }

    return Util.getPriceInFen2yuan(tempBalance.toString());
  }

  ///  是否展示售后物流
  bool isShowAfterSaleExpress() {
    bool isShow = false;
    var order = _orderInfoEntity.value;
    if (order.items![0].productTypeCode == 'logistics' &&
        order.addressType == 'user' &&
        order.status == 5) {
      isShow = true;
    }
    return isShow;
  }

  /// 是否显示实体物流信息
  bool isShowExpress() {
    bool isShow = false;
    if (_orderInfoEntity.value.items![0].productTypeCode == 'logistics' &&
        _orderInfoEntity.value.addressType == 'user' &&
        !isShowAfterSaleExpress()) {
      isShow = true;
    }
    return isShow;
  }

  /// 获取实体物流的地址信息
  Map<String, String> getAddressByEntityLogistics() {
    return {
      'addr': _orderInfoEntity.value.address ?? '',
      'lng': _orderInfoEntity.value.lng.toString(),
      'lat': _orderInfoEntity.value.lat.toString(),
      'phone': _orderInfoEntity.value.phone ?? '',
      'name': _orderInfoEntity.value.linkman ?? ''
    };
  }

  /// 获取虚拟物流的地址信息
  Map<String, String> getAddressByVirtualLogistics() {
    String addr = _orderInfoEntity.value.store?.storeAddr ?? '';
    String lng = _orderInfoEntity.value.store?.storeLat.toString() ?? '';
    String lat = _orderInfoEntity.value.store?.storeLat.toString() ?? '';
    if (_orderInfoEntity.value.items![0].typeCode == 'estate') {
      addr = _orderInfoEntity.value.items![0].eventAddress.toString();
      lng = _orderInfoEntity.value.items![0].eventLng.toString();
      lat = _orderInfoEntity.value.items![0].eventLat.toString();
    }
    return {
      'addr': addr,
      'lng': lng,
      'lat': lat,
    };
  }

  /// 获取消费券码
  String getCouponCodes([OrderInfoEntity? data]) {
    if (_orderItemController.isAgentStockUp(data ?? _orderInfoEntity.value)) {
      return '*********';
    }

    OrderInfoEntity tempOrderInfoEnity = data ?? _orderInfoEntity.value;
    List<String> tempData = [];
    for (var i in tempOrderInfoEnity.items!) {
      tempData.add(i.code!);
    }
    return tempData.join(',');
  }

  /// 是否显示券码
  bool isShowCouponCode() {
    bool isShow = false;
    if (Util.getGoodsTypeText(
            _orderInfoEntity.value.items![0].typeCode ?? '') ==
        'VirtualProduct') {
      return false;
    }
    if ((_orderInfoEntity.value.items![0].typeCode == 'service' ||
            _orderInfoEntity.value.items![0].typeCode == 'logistics') &&
        _orderInfoEntity.value.addressType == 'merchant' &&
        _orderInfoEntity.value.status == 2) {
      isShow = true;
    }
    return isShow;
  }

  /// 获取订单详情item中的action button
  OrderDetailProductButton getDetailProductButton(OrderInfoEntity order,
      OrderInfoItems orderItem, OrderBelongToType orderBelongTo) {
    OrderDetailProductButton tempButton = OrderDetailProductButton.none;

    if (orderBelongTo == OrderBelongToType.business) return tempButton;

    int status = order.status ?? 0;
    int returnAble = orderItem.returnAble ?? 0;
    dynamic afterSale;
    if (orderItem.afterSale != null) {
      afterSale = orderItem.afterSale;
    }

    if (status == 2) {
      tempButton = isShowAfterButton(returnAble, afterSale);
    } else if (status == 5) {
      tempButton = isShowCancelAfterButton(afterSale);
    }
    return tempButton;
  }

  /// 是否显示售后按钮
  OrderDetailProductButton isShowAfterButton(
      int returnAble, dynamic afterSale) {
    bool isAfterStatus = true;
    dynamic afterStatus = afterSale?.status ?? 0;
    if (afterSale != null &&
        (afterStatus == 1 ||
            afterStatus == 2 ||
            afterStatus == 4 ||
            afterStatus == 5)) {
      isAfterStatus = false;
    }

    if (isAfterStatus && returnAble == 1) {
      return OrderDetailProductButton.after;
    }

    return OrderDetailProductButton.none;
  }

  /// 是否显示取消售后
  OrderDetailProductButton isShowCancelAfterButton(dynamic afterSale) {
    if (afterSale != null) {
      bool isAfterStatus = afterSale.status == 1 ||
          afterSale.status == 2 ||
          afterSale.status == 3 ||
          afterSale.status == 4;
      if (isAfterStatus) {
        return OrderDetailProductButton.cancle;
      }
    }
    return OrderDetailProductButton.none;
  }

  /// 获取串号
  String getExpressCode() {
    String expressCode = '';

    // todo: 拆分这一段逻辑
    if (_currentOrderType.value == 'customer') {
      if (_orderInfoEntity.value.status == 1) {
        expressCode = '待付款无法查看!';
      } else if (_orderInfoEntity.value.status! > 1) {
        expressCode = '卖家暂未提供串码！';
      }
    } else if (_currentOrderType.value == 'merchant') {
      bool isAgentStore = _orderItemController.isAgentStore(
          onshelfStoreCode: _orderInfoEntity.value.onshelfStoreCode ?? '',
          merchantCode: _userController.merchantInfo.code ??
              ''); // todo: 这里的merchantCode还要判断是从权限判断那边过来的persmissionCode
      bool hasAgentStore = _orderItemController.hasAgentStore(
          onshelfStoreCode: _orderInfoEntity.value.onshelfStoreCode ?? '',
          storeCode: _orderInfoEntity.value.storeCode ?? '');
      expressCode = '您暂未提供串码！';
      if (isAgentStore && hasAgentStore) {
        expressCode = '厂家暂未提供串码!';
      }
    }

    var variables = _orderInfoEntity.value.variables ?? [];
    for (var i in variables) {
      if (i.keyName == 'tracking_number') {
        expressCode = i.value ?? '';
        break;
      }
    }

    return expressCode;
  }

  /// 获取联系商家的信息
  Map<String, String> getLinkMan(OrderInfoEntity order) {
    String merchantName = order.onshelfStore?.name ?? '异常';
    String phone = order.onshelfStore?.phone ?? '***********';
    if (order.addressType == 'merchant' &&
        order.items![0].typeCode == 'logistics') {
      merchantName = order.linkman ?? '';
      phone = order.phone ?? '';
    }

    return {'merchantName': merchantName, 'phone': phone};
  }

  /// 获取商家视角的用户数据
  Map<String, String> getLinkManInUser(OrderInfoEntity order) {
    String merchantName = order.user?.nickname ?? '异常';
    String phone = order.user?.phone ?? '***********';
    if (order.addressType == 'merchant' &&
        order.items![0].typeCode == 'logistics') {
      merchantName = order.linkman ?? '';
      phone = order.phone ?? '';
    }

    return {'merchantName': merchantName, 'phone': phone};
  }

  /// 搜索列表
  void getSearchListByKeywork() {
    searchListController.refresh();
  }

  /// 获取订单列表数据 - 只有在搜索的地方用到这个了
  /// todo: 统一调用下面的getList
  Future<DSListRequestNetworkResult<OrderInfoEntity>> getOrderList(
      int index) async {
    try {
      String statuses = '[1, 2, 3, 4, 5]';
      String? status;
      String? statusCode;
      final result = await getAllOrderList(
          "$index", keyword, statuses, status, statusCode);
      return DSListRequestNetworkResult<OrderInfoEntity>(data: result);
    } catch (error, stackTrace) {
      Logger().debug(
        'getOrderList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return DSListRequestNetworkResult<OrderInfoEntity>(
      noMore: true,
    );
  }

  /// 获取订单列表
  Future<DSListRequestNetworkResult<T>> getList<T>(
    int index,
    OrderBelongToType orderBelongToType,
    OrderStatusType orderStatus,
  ) async {
    List<T>? result;
    try {
      if (orderBelongToType == OrderBelongToType.user) {
        if (orderStatus == OrderStatusType.all) {
          result = await getAllOrderList("$index", keyword, '[1, 2, 3, 4, 5]')
              as List<T>;
        } else if (orderStatus == OrderStatusType.pay) {
          result = await getAllOrderList("$index", '', '[1]') as List<T>;
          _orderPayController.initData();
        } else if (orderStatus == OrderStatusType.after) {
          result = await getAllOrderList("$index", '', '[4, 5]', null, null, 0)
              as List<T>;
        } else if (orderStatus == OrderStatusType.tracking) {
          result = await getAllOrderList("$index", '', null, '2', 'tracking')
              as List<T>;
        } else if (orderStatus == OrderStatusType.receiving) {
          result = await getAllOrderList("$index", '', null, '2', 'receiving')
              as List<T>;
        }
      } else if (orderBelongToType == OrderBelongToType.business) {
        if (orderStatus == OrderStatusType.receiving) {
          result = await getOrderListByMerchant(
              pageIndex: index.toString(),
              status: '2',
              statusCode: 'receiving') as List<T>;
        } else if (orderStatus == OrderStatusType.tracking) {
          result = await getOrderListByMerchant(
              pageIndex: index.toString(),
              status: '2',
              statusCode: 'tracking') as List<T>;
        } else if (orderStatus == OrderStatusType.after) {
          result = await getOrderListByMerchant(
            statuses: json.encode([4, 5]),
            pageIndex: index.toString(),
          ) as List<T>;
        } else if (orderStatus == OrderStatusType.all) {
          result = await getOrderListByMerchant(
            keyword: keyword,
            statuses: json.encode([1, 2, 3, 4, 5]),
            pageIndex: index.toString(),
          ) as List<T>;
        } else if (orderStatus == OrderStatusType.pay) {
          result = await getOrderListByMerchant(
            statuses: json.encode([1]),
            pageIndex: index.toString(),
          ) as List<T>;
        } else if (orderStatus == OrderStatusType.finish) {
          result = await getOrderListByMerchant(
            statuses: json.encode([3]),
            pageIndex: index.toString(),
          ) as List<T>;
        }
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getOrderList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return DSListRequestNetworkResult<T>(
        data: result, noMore: result == null || result.isEmpty);
  }

  /// 确认收货 🐶
  Future<void> receipt(OrderInfoEntity data) async {
    try {
      await finishOrder(data.items![0].code ?? '');
    } catch (error, stackTrace) {
      Logger().debug(
        'getOrderList',
        error: error,
        stackTrace: stackTrace,
      );
    } finally {
      refresh();
    }
  }

  /// 删除 🐶
  Future<void> delete(OrderInfoEntity data) async {
    try {
      await deleteOrder(data.items![0].code ?? '');
    } catch (error, stackTrace) {
      Logger().debug(
        'getOrderList',
        error: error,
        stackTrace: stackTrace,
      );
    } finally {
      refresh();
    }
  }

  /// 获取订单数组
  String getOrderCodes(OrderInfoEntity data) {
    String tempCodes = '';
    List<String> codes = [];

    for (var order in data.items!) {
      codes.add(order.code!);
    }
    tempCodes = codes.join(',').toString();

    return tempCodes;
  }

  /// 取消订单
  Future<void> cancel(OrderInfoEntity data) async {
    try {
      await cancelOrder(getOrderCodes(data));
    } catch (error, stackTrace) {
      Logger().debug(
        'getOrderList',
        error: error,
        stackTrace: stackTrace,
      );
    } finally {
      _currentListController.value.refresh();
    }
  }

  /// 消费二维码
  void qrShow(String data) {
    DSDialog.show(
        titleText: '消费二维码',
        cancelText: null,
        contentWidget: QrImage(
          data: data,
        ));
  }

  /// 串码
  String trackingNumber = '';

  /// 商家 输入串码
  void inputCode(OrderInfoEntity order) {
    DSDialog.show(
        titleText: '输入串码',
        cancelText: null,
        contentWidget: Material(
          child: SizedBox(
            width: 200,
            height: 50,
            child: TextField(
              // maxLines: 3,
              // minLines: 1,
              decoration: InputDecoration(
                // isDense: true,
                border: InputBorder.none,
                hintText: OrderString.victualCode,
                hintStyle: TextStyle(
                  color: DSColors.color_CC,
                  fontSize: CustomTheme.fontSize14,
                ),
                contentPadding: EdgeInsets.zero,
              ),
              onChanged: (String text) {
                trackingNumber = text;
              },
            ),
          ),
        ),
        onConfirm: () async {
          final loadingFn = DSToast.show(type: DSToastType.loading);
          if (trackingNumber.trim() == '') {
            DSToast.show(text: '串码不能为空');
            return;
          }
          try {
            await submitTrackingNumber(
              orderCode: order.items?.first.code ?? '',
              trackingNumber: trackingNumber,
            );
            DSToast.show(text: '确认收货成功');
          } catch (error, stackTrace) {
            DSToast.show(text: '出现异常');
            Logger().debug(
              'signOrder',
              error: error,
              stackTrace: stackTrace,
            );
          } finally {
            await loadingFn();
            _currentListController.value.refresh();
            refresh();
          }
        });
  }

  /// 收益的交易详情获取订单数据
  Future<OrderInfoProfitEntity> getOrderDetailsByProfit(
      {required String relationCode}) async {
    return await getOrderDetailsByProfitService(relationCode: relationCode);
  }

  /// 收益获取订单信息
  Future<CustomerOrderInfoEntity> getCustomerOrderInfo(
      {required String orderCode}) async {
    return await getCustomerOrderInfoService(orderCode: orderCode);
  }

  /// 商家签收
  void signOrderHandle(OrderInfoEntity order,
      DSListController<OrderInfoEntity>? listController) {
    DSDialog.show(
        titleText: '提示',
        messageText: '确定签收该订单',
        onConfirm: () async {
          final loadingFn = DSToast.show(type: DSToastType.loading);
          try {
            await signOrder(orderCode: order.code ?? '');
          } catch (error, stackTrace) {
            Logger().debug(
              'signOrder',
              error: error,
              stackTrace: stackTrace,
            );
          } finally {
            listController?.refresh();
            await loadingFn();
            refresh();
          }
        });
  }

  /// 跳转IM 买家 - 商家 - 厂家
  void routeChat(OrderInfoEntity order, OrderImTargetType type) {
    String? id;
    if (type == OrderImTargetType.user) {
      id = order.user?.id.toString() ?? '';
    } else if (type == OrderImTargetType.agent) {
      id = order.onshelfStore?.userId.toString() ?? '';
    } else if (type == OrderImTargetType.store) {
      id = order.store?.userId.toString() ?? '';
    }
    if (id != null) {
      Get.toNamed<void>(
        IMPageKeys.imChatDetail,
        arguments: IMChatDetailPageProps(
          id: id,
          type: EMConversationType.Chat,
        ),
      );
    }
  }

  /// 同意买家退货
  void agreeAfter(OrderInfoEntity order) {
    if (order.items?.first.afterSale?.typeCode == 'return_order') {
      agreeAfterInReturnOrder();
    } else {
      agreeAfterInRefundOrder(order);
    }
  }

  /// 同意买家 仅退款
  void agreeAfterInRefundOrder(OrderInfoEntity order) {
    DSDialog.show(
        titleText: '提示',
        messageText: '确认是否同意退款申请（仅退款）',
        onConfirm: () async {
          final loadingFn = DSToast.show(type: DSToastType.loading);
          try {
            await afterSaleReplyOrder(
                afterSaleCode: order.items?.first.afterSale?.code ?? '',
                typeCode: 'store_agree');
          } catch (error, stackTrace) {
            Logger().debug(
              'signOrder',
              error: error,
              stackTrace: stackTrace,
            );
          } finally {
            await loadingFn();
            _currentListController.value.refresh();
            refresh();
          }
        });
  }

  ///  同意买家 退货退款
  void agreeAfterInReturnOrder() {
    Get.toNamed<dynamic>(AddressPageKeys.receivingAddressPage,
        parameters: {"needBack": "false"},
        arguments: ReceivingAddressPageProps(callback: _navAddressCallback));
  }

  /// 同意收货选择地址
  void _navAddressCallback(CustomerAddress content) {
    DSDialog.show(
        titleText: '确认退货地址',
        messageText: '将此地址设为此次退货收货地址，买家会把退货寄送到该地址）',
        onConfirm: () async {
          final loadingFn = DSToast.show(type: DSToastType.loading);
          Map<String, String> contentObj = {
            'address':
                '${content.provinceName}${content.cityName}${content.areaName}${content.address ?? ''}',
            'name': content.linkman ?? '',
            'phone': content.phone ?? '',
            'content': '',
          };
          try {
            await afterSaleReplyOrder(
                afterSaleCode:
                    _orderInfoEntity.value.items?.first.afterSale?.code ?? '',
                typeCode: 'store_agree',
                content: contentObj);
          } catch (error, stackTrace) {
            Logger().debug(
              'signOrder',
              error: error,
              stackTrace: stackTrace,
            );
          } finally {
            await loadingFn();
            _currentListController.value.refresh();
            Get.back<dynamic>();
            refresh();
          }
        });
  }

  /// 商家拒绝售后
  void rejectAfter(OrderInfoEntity order) {
    DSDialog.show(
        titleText: '提示',
        messageText: '确认是否拒绝售后申请',
        onConfirm: () async {
          final loadingFn = DSToast.show(type: DSToastType.loading);
          try {
            await afterSaleReplyOrder(
                afterSaleCode: order.items?.first.afterSale?.code ?? '',
                typeCode: 'store_refuse');
          } catch (error, stackTrace) {
            Logger().debug(
              'signOrder',
              error: error,
              stackTrace: stackTrace,
            );
          } finally {
            await loadingFn();
            _currentListController.value.refresh();
            refresh();
          }
        });
  }

  ///  是否显示售后物流地址
  bool isShowAfterAddress() {
    OrderInfoItems? orderItem = _orderInfoEntity.value.items?.first;
    bool isShow = false;

    if (orderItem == null) return isShow;
    if (orderItem.productTypeCode == 'logistics' &&
        _orderInfoEntity.value.status == 5) {
      if (orderItem.afterSale != null &&
          orderItem.afterSale!.replys != null &&
          orderItem.afterSale!.replys!.isNotEmpty) {
        for (int i = 0; i < orderItem.afterSale!.replys!.length; i++) {
          if (orderItem.afterSale!.replys?[i].typeCode == 'store_agree') {
            isShow = true;
            break;
          }
        }
      }
    }

    return isShow;
  }

  /// 确认收到退货 单词写错了，唉😮‍💨
  void confirmGetAfterGoods(OrderInfoEntity order) {
    DSDialog.show(
        titleText: '确认收到退货',
        messageText: '是否确认收到退货',
        onConfirm: () async {
          final loadingFn = DSToast.show(type: DSToastType.loading);
          try {
            await afterSaleReplyOrder(
                afterSaleCode: order.items?.first.afterSale?.code ?? '',
                content: {"content": '确认收货'},
                typeCode: 'store_receive');
            DSToast.show(text: '确认收货成功');
          } catch (error, stackTrace) {
            DSToast.show(text: '出现异常');
            Logger().debug(
              'signOrder',
              error: error,
              stackTrace: stackTrace,
            );
          } finally {
            await loadingFn();
            _currentListController.value.refresh();
            refresh();
          }
        });
  }
}
