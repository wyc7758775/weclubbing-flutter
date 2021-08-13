import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/event_types_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_recommend_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'goods_recommend_repository.g.dart';

/// 请求
class GoodsRecommendRepository extends _GoodsRecommendApis {
  /// 构造
  GoodsRecommendRepository() : super(ApiClient());
}

/// 掌创举荐
@RestApi()
abstract class GoodsRecommendApis {
  /// 构造
  factory GoodsRecommendApis(Dio dio) = _GoodsRecommendApis;

  ///获取掌创推荐商家code
  @GET("/remote/biz/variableconfig/get")
  Future<ApiClientResult<String>> getRecommendedBusinessCode(
    //变量 recommend.merchant.code
    @Query("variable") String variable,
  );

  ///获取掌创推荐商品分类列表
  @GET("/order/eventType/getEventTypes")
  Future<ApiClientResult<EventTypesEntity>> getEventTypes(
    // 商家编号
    @Query("storeCode") String storeCode,

    //是否统计关联活动。0、否；1、是
    @Query("countEvent") String countEvent,

    //是否排除无关联的分类。0、否；1、是
    @Query("excludeEmpty") String excludeEmpty,

    //活动状态  JSON
    @Query("statuses") String statuses,

    //活动类型 json   ['original', 'universalRebate', 'inreward']
    @Query("typeCodes") String typeCodes,
  );

  ///获取掌创推荐商品列表
  @GET("/order/fastevent/storeHomePage")
  Future<ApiClientResult<GoodsRecommendEntity>> getRecommendedEvent({
    // 分页
    @Query("pageIndex") String? pageIndex,

    // 分页
    @Query("pageLimit") String? pageLimit,

    // 搜索关键词
    @Query("keyword") String? keyword,

    // 类型code  json ['original', 'universalRebate', 'inreward']
    @Query("typeCodes") String? typeCodes,

    // 排序(distance:距离; time:时间; hot:热度; store:商铺; product:产品; evenType:活动类型)
    @Query("sortType") String? sortType,

    // 顺序(desc:降序; asc:升序)
    @Query("sortOrder") String? sortOrder,

    // 商家编号
    @Query("merchantCode") String? merchantCode,

    // 传商家编号！
    @Query("storeCode") String? storeCode,

    // 分类code
    @Query("categoryCode") String? categoryCode,

    // 地址类型 user merchant
    @Query("addressType") String? addressType,

    // 产品类型code  ['logistics', 'service']
    @Query("productTypeCode") String? productTypeCode,

    // 产品类型codes  logistics service
    @Query("productTypeCodes") String? productTypeCodes,

    // 排除分类 ['estate']    ios ['virtual', 'estate']
    @Query("excludedProductTypeCodes") String? excludedProductTypeCodes,

    // 隐藏
    @Query("hidden") num? hidden,
  });
}
