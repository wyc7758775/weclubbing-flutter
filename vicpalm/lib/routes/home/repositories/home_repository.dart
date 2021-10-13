import 'package:com_weclubbing_vicpalm/routes/home/models/get_advert_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_chatroom_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_recommend_merchant_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_recommend_product_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_video_plaza_list_response_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';

part 'home_repository.g.dart';

/// 请求
class HomeRepository extends _HomeApis {
  /// 构造
  HomeRepository() : super(ApiClient());
}

/// 请求
@RestApi()
abstract class HomeApis {
  /// 构造
  factory HomeApis(Dio dio) = _HomeApis;

  /// 首页广告列表
  // "/remote/advert"
  // 参数
  // cityId：当前城市定位id
  // channel："merchantBg_style1"
  @GET("/remote/advert")
  Future<ApiClientResult<List<GetAdvertListResponseData>>> getAdvertList(
    @Query("cityId") String? cityId,
    @Query("channel") String? channel,
  );

  /// 首页推荐企业列表
  // "/remote/biz/recommend/merchant/list/filter"
  // 参数
  // type：'county'
  // recommendType："benchmarking"
  // skip：0
  // limit：5
  @GET("/remote/biz/recommend/merchant/list/filter")
  Future<ApiClientResult<List<GetRecommendMerchantListResponseData>>>
      getRecommendMerchantList(
    @Query("type") String? type,
    @Query("recommendType") String? recommendType,
    @Query("skip") int? skip,
    @Query("limit") int? limit,
  );

  /// 首页商品列表接口请求参数
  // /order/fastevent/homePage
  // 参数
  // pageIndex：页码
  // pageLimit：分页条数
  // productTypeCode：service（到店），logistics（物流）
  // addressType：（productTypeCode为logistics时传user，否则不传）
  // sortType：weight（productTypeCode为service时传distance）
  // sortOrder：desc（productTypeCode为service时传asc）
  // tagCodes：JSON.stringify(["merchant"])
  // lng：定位经纬度
  // lat：定位经纬度
  // typeCodes：（更新苹果市场时为了应付审核传）JSON.stringify(["original"])，JSON.stringify(["original", "universalRebate"])
  // excludedProductTypeCodes：（更新苹果市场时为了应付审核传）JSON.stringify(['virtual'])，否则不传
  // hidden：（更新苹果市场时为了应付审核传）1，否则传0
  // locationCityId：定位城市id
  @GET("/order/fastevent/homePage")
  Future<ApiClientResult<GetProductListResponseData>> getProductList(
    @Query("pageIndex") int? pageIndex,
    @Query("pageLimit") int? pageLimit,
    @Query("productTypeCode") String? productTypeCode,
    @Query("addressType") String? addressType,
    @Query("sortType") String? sortType,
    @Query("sortOrder") String? sortOrder,
    @Query("tagCodes") String? tagCodes,
    @Query("lng") double? lng,
    @Query("lat") double? lat,
    @Query("typeCodes") String? typeCodes,
    @Query("excludedProductTypeCodes") String? excludedProductTypeCodes,
    @Query("hidden") int? hidden,
    @Query("locationCityId") int? locationCityId,
  );

  /// 推荐好物列表
  @GET("/order/fastevent/fastevent/specialPage")
  Future<ApiClientResult<GetRecommendProductListResponseData>>
      getRecommendProductList(
    @Query("index") int? index,
    @Query("limit	") int? limit,
  );

  /// 视频广场列表
  @GET("/remote/biz/video/getVideoList")
  Future<ApiClientResult<GetVideoPlazaListResponseData>> getVideoPlazaList(
    @Query("index") int? index,
    @Query("limit	") int? limit,
  );

  /// 直播间列表
  // "/im/chatroom/merchant/list"
  // 参数
  // type："local"
  // tagCode："merchant"
  // skip：第几条
  // limit：分页条数
  // orderBy："distance"
  // lng：定位经纬度
  // lat：定位经纬度
  // firstTime：当前时间戳
  @GET("/im/chatroom/merchant/list")
  Future<ApiClientResult<List<GetChatroomListResponseData>>> getChatroomList(
    @Query("type") String? type,
    @Query("tagCode") String? tagCode,
    @Query("skip") int? skip,
    @Query("limit") int? limit,
    @Query("orderBy") String? orderBy,
    @Query("lng") double? lng,
    @Query("lat") double? lat,
    @Query("firstTime") String? firstTime,
  );
}
