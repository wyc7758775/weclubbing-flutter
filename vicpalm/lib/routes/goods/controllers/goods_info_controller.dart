import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/goods/services/goods_info_service.dart';

/// 控制器
class GoodsInfoController extends GetxController with GoodsInfoService {
  /// 构造
  GoodsInfoController();

  /// 初始化
  Future<void> init() async {
    getGoodsInfoFromRemote("20557259367951091410");
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }
}
