import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

///购物车控制器
class ShoppingCartController extends GetxController {
  ///构造
  ShoppingCartController();

  ///全选控制titleMap
  final _map = {0: false}.obs;

  ///
  Map<int, bool> get map => _map.value;

  set map(Map<int, bool> map) {
    _map(map);
  }

  ///初始化
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    init();
  }

  /// 初始化
  Future<void> init() async {
    ///初始化map
    for (int i = 0; i < 20; i++) {
      map[i] = false;
    }
  }
}
