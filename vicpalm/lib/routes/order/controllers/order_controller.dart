import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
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
    for (int i = 0; i < 15; i++) {
      _orderList.add(i.toString());
    }
  }

  /// 初始化控制器
  Future<void> init() async {}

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

  /// 订单列表
  final _orderList = <String>[].obs;

  /// 订单列表
  List<String> get orderList => _orderList;

  /// 订单列表
  set orderList(List<String> value) {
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
}
