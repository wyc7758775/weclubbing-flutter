import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_source_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/params_entity.dart';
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
  Future<void> init() async {
    getCacheGoodsSource();
  }

  /// 从商品池获取商品
  Future<void> getGoodsSourceFromCacheByCode(
      String code, Rx<GoodsSourceEntity> goods) async {
    getProductInfoFromCache(code).then((value) {
      if (value != null) {
        goods(value);
      }
    });
  }

  /// 获取货源商品数据
  Future<void> getGoodsSourceDetailsByCode(
      String code, Rx<GoodsSourceEntity> goods) async {
    //此处需要先处理好code   当前传入code为空
    getProductInfo(code).then((value) {
      if (value != null) {
        goods(value);
      }
    });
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

  /// 获取商品销售数据
  Future<void> sourceSaleData(
      String productCode, Rx<ParamsEntity> saleData) async {
    getParams(productCode).then((value) {
      saleData(value);
    });
  }
}
