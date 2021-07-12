import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

/// 控制器
class SearchController extends GetxController {
  /// 初始化
  SearchController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 当前城市
  final _city = "南宁哈哈".obs;

  String get city => _city.value;

  set city(String value) {
    _city(value);
  }
}
