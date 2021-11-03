import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/services/service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class OrderController extends GetxController with OrderService {
  /// 初始化
  OrderController();

  ///用户控制器
  final _userController = UserController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 搜索列表控制器
  final searchListController = DSListController<OrderInfoEntity>();

  /// 订单详情
  final _orderInfoEntity = OrderInfoEntity().obs;

  /// 获取订单详情
  OrderInfoEntity get orderInfoEntity => _orderInfoEntity.value;

  /// 设置订单详情
  set orderInfoEntity(OrderInfoEntity value) {
    _orderInfoEntity(value);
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

  /// 根据订单code 查询订单详情
  Future<void> getOrderInfo(String code) async {
    late OrderInfoEntity _orderInfo;
    _orderInfo = await getOrderInfoByCode(code);

    _orderInfoEntity(_orderInfo);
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
    _orderInfoEntity.value.items.forEach((element) {
      discountsAmount += element.discountsAmount;
    });
    return Util.getPriceInFen2yuan(discountsAmount.toString());
  }

  /// 获取使用券
  String getVipCoupons() {
    int tempVipCoupons = 0;
    _orderInfoEntity.value.items.forEach((element) {
      if (element.coupons.isNotEmpty) {
        element.coupons.forEach((coupon) {
          if (coupon.typeCode == 'vip_pay') {
            tempVipCoupons += coupon.value;
          }
        });
      }
    });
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
}
