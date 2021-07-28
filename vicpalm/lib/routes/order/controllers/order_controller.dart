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
    init();
  }

  /// 初始化控制器
  Future<void> init() async {
    ///初始化列表
    // await getAllList();
    // Logger().debug(_orderList.length);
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

  /// 当前tabIndex
  int get tabIndex => _tabIndex.value;

  /// 当前tabIndex
  set tabIndex(int value) {
    _tabIndex(value);
  }

  /// 关键字
  final _keyword = "".obs;

  /// 当前关键字
  String get keyword => _keyword.value;

  /// 设置关键字
  set keyword(String value) {
    _keyword(value);
  }

  ///tab状态
  final _tabStatus = Status.notReceipt.obs;

  ///获取当前tab
  Status get tabStatus => _tabStatus.value;

  /// 设置tab
  set tabStatus(Status value) {
    _tabStatus(value);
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
    //刷新列表
    getAllList();
  }

  ///客户完成订单
  Future<void> finish(String code) async {
    if (_userController.userInfo.id != null) {
      await finishOrder(_userController.userInfo.id!, code);
    } else {
      DSToast.show(text: '用户ID为空，请先登录');
    }
    //刷新列表
    getAllList();
  }

  /// 获取订单列表
  Future<void> getAllList() async {

    if (_userController.userInfo.id != null) {
      final List<OrderInfoEntity> temp = await getAllOrderList(_userController.userInfo.id!,
          "${tabIndex + 1}", keyword, "[1,2,3,4,5]");
      _orderList.addAll(temp);
      return;
      switch (tabStatus) {
        case Status.all:
          {
            _orderList(await getAllOrderList(_userController.userInfo.id!,
                "${tabIndex + 1}", keyword, "[1,2,3,4,5]"));
          }
          break;
        case Status.notPay:
          {
            _orderList(await getAllOrderList(_userController.userInfo.id!,
                "${tabIndex + 1}", keyword, "[1]"));
          }
          break;
        case Status.writeOff:
          {
            _orderList(await getAllOrderList(
              _userController.userInfo.id!,
              "${tabIndex + 1}",
              keyword,
              null,
              "2",
              "waiting",
            ));
          }
          break;
        case Status.notShip:
          {
            _orderList(await getAllOrderList(
              _userController.userInfo.id!,
              "${tabIndex + 1}",
              keyword,
              null,
              "2",
              "tracking",
            ));
          }
          break;
        case Status.notReceipt:
          {
            _orderList(await getAllOrderList(
              _userController.userInfo.id!,
              "${tabIndex + 1}",
              keyword,
              null,
              "2",
              "receiving",
            ));
          }
          break;
        case Status.afterSale:
          {
            _orderList(await getAllOrderList(_userController.userInfo.id!,
                "${tabIndex + 1}", keyword, "[4,5]"));
          }
          break;
      }
    } else {
      DSToast.show(text: '用户ID为空，请先登录');
    }
  }
}

///订单状态
enum Status {
  ///全部
  all,

  ///待支付
  notPay,

  ///待核销
  writeOff,

  ///待发货
  notShip,

  ///待收货
  notReceipt,

  ///售后
  afterSale,
}
