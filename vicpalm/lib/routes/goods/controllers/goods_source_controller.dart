import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

/// 控制器
class GoodsSourceDetailsController extends GetxController {
  /// 初始化
  GoodsSourceDetailsController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  /// 获取货源商品数据
  Future<String> getGoodsSourceDetailsByCode(String code) async {
    await Future<dynamic>.delayed(
      Duration.zero,
    );

    return "";
  }

  /// 代理商品
  Future<void> sourceDelegate(String code) async {}

  /// 代理整店
  Future<void> sourceDelegateAll(String merchantCode) async {}
}
