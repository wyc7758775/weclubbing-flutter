import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

/// create by 韦斌 on 2021/8/16 17:23
/// 说明: 我的推广-控制器
class PromoteController extends GetxController {
  /// 初始化
  PromoteController();

  ///
  final info = (Get.arguments as Map<String, String>).obs;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();

    if (info["currentIndex"] != null) {
      _currentIndex(int.parse(info["currentIndex"]!));
    }
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 下标
  final _currentIndex = 0.obs;

  /// 外界获取下标
  int get currentIndex => _currentIndex.value;

  /// 外界设置下标
  set currentIndex(int value) {
    _currentIndex(value);
  }

  /// 推广管理-收入和企业数下标
  final _manageCurrentIndex = 0.obs;

  ///
  int get manageCurrentIndex => _manageCurrentIndex.value;

  ///
  set manageCurrentIndex(int value) {
    _manageCurrentIndex(value);
  }
}
