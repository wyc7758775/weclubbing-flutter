import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_source_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_source_square_repository_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/params_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'goods_source_square_repository.g.dart';

///请求
class GoodsSourceSquareRepository extends _GoodsSourceSquareApis {
  ///构造
  GoodsSourceSquareRepository() : super(ApiClient());
}

///
@RestApi()
abstract class GoodsSourceSquareApis {
  ///构造
  factory GoodsSourceSquareApis(Dio dio) = _GoodsSourceSquareApis;

  /// 获取货源广场分页
  @GET("/order/product/page")
  Future<ApiClientResult<GoodsSourceSquareData>> getGoodsSpecList({
    // 状态
    @Query("statuses") String? statuses,

    // 行业分类
    @Query("tagCodes") String? tagCodes,

    // 店铺code
    @Query("storeCode") String? storeCode,

    // 隐藏标识,传-1则公开和私密一起返回
    @Query("hidden") String? hidden,

    // 关键字
    @Query("keyword") String? keyword,

    // 排除货源类型码
    @Query(" excludedTypeCodes") String? excludedTypeCodes,

    // 排序(distance:距离; time:时间; hot:热度)
    @Query("sortType") String? sortType,

    // 顺序(desc:降序; asc:升序)
    @Query("sortOrder") String? sortOrder,

    // 分页
    @Query("pageIndex") String? pageIndex,

    // 分页
    @Query("pageLimit") String? pageLimit,
  });

  /// 获取货源详情
  @GET("/order/product/info")
  Future<ApiClientResult<GoodsSourceEntity>> getProductInfo(
    // 商品编号
    @Query("productCode") String? productCode,
  );

  ///获取商品销售情况
  @GET("/order/product/getParams")
  Future<ApiClientResult<ParamsEntity>> getParams(
    // 商品编号
    @Query("productCode") String? productCode,
  );

  ///单货源代理
  @POST("/order/product/agent/new")
  Future<ApiClientResult> agentSupply(
    // 代理人商铺code
    @Query("agentCode") String agentCode,

    // 货源code
    @Query("productCode") String productCode,
  );

  ///整店货源代理
  @POST("/order/product/agent/newAll")
  Future<ApiClientResult> agentTheShop(
    // 代理目标商铺code
    @Query("storeCode") String storeCode,
  );
}
