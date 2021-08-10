import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_source_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/services/goods_suorce_square_service.dart';

/// 控制器
class GoodsSourceDetailsController extends GetxController
    with GoodsSourceSquareService {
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
  Future<GoodsSourceEntity> getGoodsSourceDetailsByCode(String code) async {
    late GoodsSourceEntity _getProductInfo;
    await Future<dynamic>.delayed(Duration.zero, () async {
      //此处需要先处理好code   当前传入code为空
      _getProductInfo = await getProductInfo('1635727141595109495');
    });
    return _getProductInfo;
  }

  /// 代理商品
  Future<void> sourceDelegate(String code) async {
    // agentSupply('1635927134354104198');
    agentSupply(code);
  }

  /// 代理整店 storeCode目标商铺code
  Future<void> sourceDelegateAll(String storeCode) async {
    // agentTheShop("1631727062519104758");
    agentTheShop(storeCode);
  }
}
