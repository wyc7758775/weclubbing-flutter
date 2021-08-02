import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

/// 控制器
class VideoPartController extends GetxController {
  /// 初始化
  VideoPartController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 私人定制
  final _privateCustom = "".obs;

  /// 外界获取私人定制
  String get privateCustom => _privateCustom.value;

  /// 外界设置私人定制
  set privateCustom(String value) {
    _privateCustom(value);
  }
}
