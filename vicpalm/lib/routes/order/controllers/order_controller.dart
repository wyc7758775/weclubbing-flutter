import 'package:camera/camera.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/logistics_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/services/service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import 'order_item_controller.dart';

/// 控制器
class OrderController extends GetxController with OrderService {
  /// 初始化
  OrderController();

  ///用户控制器
  final _userController = UserController();

  /// orderitem 控制器
  final _orderItemController = OrderItemController();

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
    for (var i in _orderInfo.variables) {
      if (i.keyName == 'tracking_number') {
        var _result = await getLogisticsInformation(i.value);
        _orderLogisticsEntity(_result);
      }
    }
  }

  ///客户取消订单
  Future<void> cancelOrder(String code) async {
    if (_userController.userInfo.id != null) {
      await delOrderByCode(code);
    } else {
      DSToast.show(text: '用户ID为空，请先登录');
    }
  }

  ///客户完成订单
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
  /// 1.获取商家信息: 商家名字和商家图片
  Map<String, String> getMerchantInfo() {
    Map<String, String> merchantIcons = {
      'merchant': _orderInfoEntity.value.user.headimg,
      'customer': _orderInfoEntity.value.onshelfStore.bgUrls[0]
    };
    Map<String, String> merchantNames = {
      'merchant': _orderInfoEntity.value.user.nickname,
      'customer': _orderInfoEntity.value.onshelfStore.name
    };
    return {
      'merchantIcon': merchantIcons[_currentOrderType.value]!,
      'merchantName': merchantNames[_currentOrderType.value]!
    };
  }

  /// 获取商品总价
  String getTotalPrice() {
    int tempPrice = 0;
    for (var item in _orderInfoEntity.value.items) {
      tempPrice += (item.price * item.num);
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
    for (var element in _orderInfoEntity.value.items) {
      discountsAmount += element.discountsAmount;
    }
    return Util.getPriceInFen2yuan(discountsAmount.toString());
  }

  /// 获取使用券
  String getVipCoupons() {
    int tempVipCoupons = 0;
    for (var element in _orderInfoEntity.value.items) {
      if (element.coupons.isNotEmpty) {
        for (var coupon in element.coupons) {
          if (coupon.typeCode == 'vip_pay') {
            tempVipCoupons += coupon.value;
          }
        }
      }
    }
    return Util.getPriceInFen2yuan(tempVipCoupons.toString());
  }

  /// 获取预充值抵扣
  String getBalance() {
    int tempBalance = 0;
    _orderInfoEntity.value.items.forEach((element) {
      if (element.balanceAmount.isNaN) {
        tempBalance += element.balanceAmount;
      }
    });

    return Util.getPriceInFen2yuan(tempBalance.toString());
  }

  ///  是否展示售后物流
  bool isShowAfterSaleExpress() {
    // let bShowAfterSaleExpress = false;
    // if (this.state.data && this.state.data.items[0].productTypeCode == "logistics" && this.state.data.addressType == "user" && this.state.data.status == 5) {
    //     if (this.state.data.items[0].afterSale && this.state.data.items[0].afterSale.replys) {
    //         for (var i = 0; i < this.state.data.items[0].afterSale.replys.length; i++) {
    //             var item = this.state.data.items[0].afterSale.replys[i];
    //             if (item.typeCode == "store_agree") {
    //                 bShowAfterSaleExpress = true;
    //                 break;
    //             }
    //         }
    //     }
    // }
    bool isShow = false;
    var order = _orderInfoEntity.value;
    if (order.items[0].productTypeCode == 'logistics' &&
        order.addressType == 'user' &&
        order.status == 5) {
      // if (order.items[0].afterSale.replys) {
      isShow = true;
      // }
    }
    return isShow;
  }

  /// 是否显示实体物流信息
  bool isShowExpress() {
    bool isShow = false;
    if (_orderInfoEntity.value.items[0].productTypeCode == 'logistics' &&
        _orderInfoEntity.value.addressType == 'user' &&
        !isShowAfterSaleExpress()) {
      isShow = true;
    }
    return isShow;
  }

  /// 获取实体物流的地址信息
  Map<String, String> getAddressByEntityLogistics() {
    return {
      'addr': _orderInfoEntity.value.address,
      'lng': _orderInfoEntity.value.lng.toString(),
      'lat': _orderInfoEntity.value.lat.toString(),
      'phone': _orderInfoEntity.value.phone,
      'name': _orderInfoEntity.value.linkman
    };
  }

  /// 获取虚拟物流的地址信息
  Map<String, String> getAddressByVirtualLogistics() {
    String addr = _orderInfoEntity.value.store.storeAddr;
    String lng = _orderInfoEntity.value.store.storeLat.toString();
    String lat = _orderInfoEntity.value.store.storeLat.toString();
    if (_orderInfoEntity.value.items[0].typeCode == 'estate') {
      addr = _orderInfoEntity.value.items[0].eventAddress.toString();
      lng = _orderInfoEntity.value.items[0].eventLng.toString();
      lat = _orderInfoEntity.value.items[0].eventLat.toString();
    }
    return {
      'addr': addr,
      'lng': lng,
      'lat': lat,
    };
  }

  /// 获取消费券码
  String getCouponCodes([OrderInfoEntity? data]) {
    OrderInfoEntity tempOrderInfoEnity = data ?? _orderInfoEntity.value;
    List<String> tempData = [];
    for (var i in tempOrderInfoEnity.items) {
      tempData.add(i.code);
    }
    return tempData.join(',');
  }

  /// 是否显示券码
  bool isShowCouponCode() {
    bool isShow = false;
    if (Util.getGoodsTypeText(_orderInfoEntity.value.items[0].typeCode) ==
        'VirtualProduct') {
      return false;
    }
    if ((_orderInfoEntity.value.items[0].typeCode == 'service' ||
            _orderInfoEntity.value.items[0].typeCode == 'logistics') &&
        _orderInfoEntity.value.addressType == 'merchant' &&
        _orderInfoEntity.value.status == 2) {
      isShow = true;
    }
    return isShow;
  }

  /// 获取串号
  String getExpressCode() {
    String expressCode = '';

    // todo: 拆分这一段逻辑
    if (_currentOrderType.value == 'customer') {
      if (_orderInfoEntity.value.status == 1) {
        expressCode = '待付款无法查看!';
      } else if (_orderInfoEntity.value.status > 1) {
        expressCode = '卖家暂未提供串码！';
      }
    } else if (_currentOrderType.value == 'merchant') {
      bool isAgentStore = _orderItemController.isAgentStore(
          onshelfStoreCode: _orderInfoEntity.value.onshelfStoreCode ?? '',
          merchantCode: _userController.merchantInfo.code ??
              ''); // todo: 这里的merchantCode还要判断是从权限判断那边过来的persmissionCode
      bool hasAgentStore = _orderItemController.hasAgentStore(
          onshelfStoreCode: _orderInfoEntity.value.onshelfStoreCode ?? '',
          storeCode: _orderInfoEntity.value.storeCode);
      expressCode = '您暂未提供串码！';
      if (isAgentStore && hasAgentStore) {
        expressCode = '厂家暂未提供串码!';
      }
    }

    var variables = _orderInfoEntity.value.variables;
    for (var i in variables) {
      if (i.keyName == 'tracking_number') {
        expressCode = i.value;
        break;
      }
    }

    return expressCode;
  }

  /// 搜索列表
  void getSearchListByKeywork() {
    searchListController.refresh();
  }

  /// 获取订单列表数据
  Future<DSListRequestNetworkResult<OrderInfoEntity>> getOrderList(
      int index, int orderTagIndex) async {
    try {
      String statuses = '[1, 2, 3, 4, 5]';
      String? status;
      String? statusCode;
      switch (orderTagIndex) {
        case 0:
          statuses = '[1, 2, 3, 4, 5]';
          break;
        case 1:
          statuses = '[1]';
          keyword = '';
          break;
        case 2:
          status = '2';
          statusCode = 'waiting';
          keyword = '';
          break;
        case 3:
          status = '2';
          statusCode = 'tracking';
          keyword = '';
          break;
        case 4:
          status = '2';
          statusCode = 'receiving';
          keyword = '';
          break;
        default:
          statuses = '[1, 2, 3, 4, 5]';
          keyword = '';
          break;
      }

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

  /// 确认收货
  Future<void> receipt(OrderInfoEntity data) async {
    DSDialog.show(
        titleText: '确认收货',
        messageText: '确认收货后将会自动完成订单。',
        onConfirm: () async {
          try {
            await finishOrder(data.items[0].code);
            print('成功的确认收货！');
          } catch (error, stackTrace) {
            Logger().debug(
              'getOrderList',
              error: error,
              stackTrace: stackTrace,
            );
          }
        });
  }

  /// 删除
  Future<void> delet(OrderInfoEntity data)  async{
    DSDialog.show(
        titleText: '删除该订单',
        messageText: '删除该订单后不会留存有记录',
        onConfirm: () async {
          print('删除订单：');
          try {
            await finishOrder(data.items[0].code);
            print('成功的确认收货！');
            goodsListController.load();
          } catch (error, stackTrace) {
            Logger().debug(
              'getOrderList',
              error: error,
              stackTrace: stackTrace,
            );
          }
        });
  }

  /// 取消订单
  void cancle(OrderInfoEntity data) {
    DSDialog.show(
      titleText: '取消该订单',
      messageText: '取消该订单后不会留存有记录',
    );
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
}
