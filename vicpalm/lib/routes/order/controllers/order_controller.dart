import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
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
    if (_userController.userInfo.id != null) {
      _orderInfo = await getOrderInfoByCode(_userController.userInfo.id!, code);
    } else {
      DSToast.show(text: '用户ID为空，请先登录');
    }
    _orderInfoEntity(_orderInfo);
  }

  ///客户取消订单
  Future<void> cancelOrder(String code) async {
    if (_userController.userInfo.id != null) {
      await delOrderByCode(_userController.userInfo.id!, code);
    } else {
      DSToast.show(text: '用户ID为空，请先登录');
    }
  }

  ///客户完成订单
  Future<void> finish(String code) async {
    if (_userController.userInfo.id != null) {
      await finishOrder(_userController.userInfo.id!, code);
    } else {
      DSToast.show(text: '用户ID为空，请先登录');
    }
  }

  /// 下拉刷新
  Future<void> onRefresh() async {
    await Future.delayed(const Duration(seconds: 2), () {
      return true;
    });
  }

  ///
  Future<DSListRequestNetworkResult<OrderInfoEntity>> getOrderList(
      int index, int orderTagIndex) async {
    try {
      String statuses = '[1, 2, 3, 4, 5]';
      String? status;
      _userController.initWidgetBinding();
      String? statusCode;

      switch (orderTagIndex) {
        case 0:
          statuses = '[1, 2, 3, 4, 5]';
          break;
        case 1:
          statuses = '[1]';
          break;
        case 2:
          status = '2';
          statusCode = 'waiting';
          break;
        case 3:
          status = '2';
          statusCode = 'tracking';
          break;
        case 4:
          status = '2';
          statusCode = 'receiving';
          break;
      }

      final result = await getAllOrderList(_userController.userInfo.id!,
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
