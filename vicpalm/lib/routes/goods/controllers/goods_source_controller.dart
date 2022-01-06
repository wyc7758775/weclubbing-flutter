import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';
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
  Future<GoodsSourceEntity> getGoodsSourceDetailsByCode(String code) async {
    //此处需要先处理好code   当前传入code为空
    return await getProductInfo(code);
  }

  /// 代理商品
  Future<bool> sourceDelegate(String code) async {
    return agentSupply(code);
  }

  /// 代理整店 storeCode目标商铺code
  Future<ApiClientResult<List<dynamic>>?> sourceDelegateAll(
      String storeCode) async {
    return agentTheShop(storeCode);
  }

  /// 获取商品销售数据
  Future<void> sourceSaleData(
      String productCode, Rx<ParamsEntity> saleData) async {
    getParams(productCode).then((value) {
      saleData(value);
    });
  }
}
