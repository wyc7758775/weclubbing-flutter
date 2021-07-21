import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

/// 控制器
class OrderController extends GetxController {
  /// 初始化
  OrderController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();

    for(int i=0;i<15;i++){
      _orderList.add(i.toString());
    }
  }

  /// 初始化控制器
  Future<void> init() async {}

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
}
