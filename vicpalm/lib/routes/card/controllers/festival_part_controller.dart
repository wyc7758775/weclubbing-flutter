import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

/// 控制器
class FestivalPartController extends GetxController {
  /// 初始化
  FestivalPartController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 贺卡祝福
  final _bless = "".obs;

  /// 外界获取贺卡祝福
  String get bless => _bless.value;

  /// 外界设置贺卡祝福
  set bless(String value) {
    _bless(value);
  }

  /// 个性签名
  final _signature = "".obs;

  /// 外界获取个性签名
  String get signature => _signature.value;

  /// 外界设置个性签名
  set signature(String value) {
    _signature(value);
  }
}
