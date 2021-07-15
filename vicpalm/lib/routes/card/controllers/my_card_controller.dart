import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

/// 控制器
class MyCardController extends GetxController {
  /// 初始化
  MyCardController();

  ///
  double? dropDownMenuTop;

  ///
  final _isShow = false.obs;

  ///
  bool get isShow => _isShow.value;

  ///
  set isShow(bool value) {
    _isShow(value);
  }

  /// 是否显示遮罩
  final _isMask = false.obs;

  ///
  bool get isMask => _isMask.value;

  ///
  set isMask(bool value) {
    _isMask(!isMask);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}
}
