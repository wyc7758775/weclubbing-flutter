import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/services/goods_manage_service.dart';

/// 商品管理列表控制器
class GoodsManageConroller extends GetxController with GoodsManageService {
  /// 构造函数初始化
  GoodsManageConroller();

  /// 初始化
  @override
  void onInit() {
    super.onInit();

    print('GoodsManageConroller');
    init();
  }

  Future<void> init() async {
    final data = await getStorePageByFilter();
  }
}
