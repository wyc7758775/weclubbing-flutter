import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/home/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/home/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_advert_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_chatroom_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_recommend_merchant_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_recommend_product_list_response_entity.dart';

/// 数据层服务
mixin HomeService {
  /// 首页广告列表
  List<GetAdvertListResponseData> get advertList => _advertList.toList();
  final _advertList = (const ApiClientResult<List<GetAdvertListResponseData>>()
              .dataFromCache(cacheKey: HomeCacheKeys.advertListCacheKey) ??
          <GetAdvertListResponseData>[])
      .obs;

  /// 推荐企业列表
  List<GetAdvertListResponseData> get recommendMerchantList =>
      _advertList.toList();
  final _recommendMerchantList =
      (const ApiClientResult<List<GetRecommendMerchantListResponseData>>()
                  .dataFromCache(
                      cacheKey: HomeCacheKeys.merchantListCacheKey) ??
              <GetRecommendMerchantListResponseData>[])
          .obs;

  /// 首页广告列表
  /// /remote/advert
  /// 参数
  /// cityId：当前城市定位id
  /// channel："merchantBg_style1"
  Future<bool> getAdvertListService({
    String? cityId,
    String channel = 'merchantBg_style1',
  }) async {
    try {
      final _result =
          await ApiClient().getResult<List<GetAdvertListResponseData>>(
        path: HomeApiKeys.getAdvertList,
        query: <String, dynamic>{
          'cityId': cityId,
          'channel': channel,
        },
      );
      if (_result.isDataValid && _result.data!.isNotEmpty) {
        // 更新
        _advertList.assignAll(_result.data!);
        // 缓存
        _result.toCache(cacheKey: HomeCacheKeys.advertListCacheKey);
        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getAdvertList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 首页推荐企业列表
  /// /remote/biz/recommend/merchant/list/filter
  /// 参数
  /// type：'county'
  /// recommendType："benchmarking"
  /// skip：0
  /// limit：5
  Future<bool> getRecommendMerchantListService({
    String type = 'county',
    String recommendType = 'benchmarking',
    int skip = 0,
    int limit = 5,
  }) async {
    try {
      final _result = await ApiClient()
          .getResult<List<GetRecommendMerchantListResponseData>>(
        path: HomeApiKeys.getRecommendMerchantList,
        query: <String, dynamic>{
          'type': type,
          'recommendType': recommendType,
          'skip': skip,
          'limit': limit,
        },
      );
      if (_result.isDataValid && _result.data!.isNotEmpty) {
        // 更新
        _recommendMerchantList.assignAll(_result.data!);
        // 缓存
        _result.toCache(cacheKey: HomeCacheKeys.merchantListCacheKey);
        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getRecommendMerchantList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 首页商品列表接口请求参数
  /// /order/fastevent/homePage
  /// 参数
  /// pageIndex：页码
  /// pageLimit：分页条数
  /// productTypeCode：service（到店），logistics（物流）
  /// addressType：（productTypeCode为logistics时传user，否则不传）
  /// sortType：weight（productTypeCode为service时传distance）
  /// sortOrder：desc（productTypeCode为service时传asc）
  /// tagCodes：JSON.stringify(["merchant"])
  /// lng：定位经纬度
  /// lat：定位经纬度
  /// typeCodes：（更新苹果市场时为了应付审核传）JSON.stringify(["original"])，JSON.stringify(["original", "universalRebate"])
  /// excludedProductTypeCodes：（更新苹果市场时为了应付审核传）JSON.stringify(['virtual'])，否则不传
  /// hidden：（更新苹果市场时为了应付审核传）1，否则传0
  /// locationCityId：定位城市id
  Future<ApiClientResult<GetProductListResponseData>> getProductListService({
    // 是否审核中
    bool isReview = false,
    int pageIndex = 1,
    int pageLimit = 10,
    String productTypeCode = 'service',
    String addressType = 'merchant',
    String sortType = 'weight',
    String sortOrder = 'desc',
    String tagCodes = '["merchant"]',
    double? lng,
    double? lat,
    String typeCodes = '["original","universalRebate"]',
    String? excludedProductTypeCodes,
    int hidden = 0,
    int? locationCityId,
  }) async {
    ApiClientResult<GetProductListResponseData> _data =
        const ApiClientResult<GetProductListResponseData>();
    try {
      _data = await ApiClient().getResult<GetProductListResponseData>(
        path: HomeApiKeys.getProductList,
        query: <String, dynamic>{
          'pageIndex': pageIndex,
          'pageLimit': pageLimit,
          'productTypeCode': productTypeCode,
          'addressType': productTypeCode == 'logistics' ? 'user' : addressType,
          'sortType': productTypeCode == 'service' ? 'distance' : sortType,
          'sortOrder': productTypeCode == 'service' ? 'asc' : sortOrder,
          'tagCodes': tagCodes,
          'lng': lng,
          'lat': lat,
          'typeCodes': isReview ? '["original"]' : typeCodes,
          'excludedProductTypeCodes':
              isReview ? '["virtual"]' : excludedProductTypeCodes,
          'hidden': isReview ? 1 : hidden,
          'locationCityId': locationCityId,
        },
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'getProductList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return _data;
  }

  /// 推荐好物列表
  /// /order/fastevent/fastevent/specialPage
  /// 参数
  /// pageIndex：页码
  /// pageLimit：分页条数
  Future<ApiClientResult<GetRecommendProductListResponseData>>
      getRecommendProductList({
    int pageIndex = 1,
    int pageLimit = 20,
  }) async {
    ApiClientResult<GetRecommendProductListResponseData> _data =
        const ApiClientResult<GetRecommendProductListResponseData>();
    try {
      _data = await ApiClient().getResult<GetRecommendProductListResponseData>(
        path: HomeApiKeys.getRecommendProductList,
        query: <String, dynamic>{
          'pageIndex': pageIndex,
          'pageLimit': pageLimit,
        },
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'getRecommendProductList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return _data;
  }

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
  Future<ApiClientResult<List<GetChatroomListResponseData>>>
      getChatroomListService({
    String type = 'local',
    String tagCode = 'merchant',
    int skip = 0,
    int limit = 10,
    String orderBy = 'distance',
    double? lng,
    double? lat,
    String? firstTime,
  }) async {
    ApiClientResult<List<GetChatroomListResponseData>> _data =
        const ApiClientResult<List<GetChatroomListResponseData>>();
    try {
      _data = await ApiClient().getResult<List<GetChatroomListResponseData>>(
        path: HomeApiKeys.getChatroomList,
        query: <String, dynamic>{
          'type': type,
          'tagCode': tagCode,
          'skip': skip,
          'limit': limit,
          'orderBy': orderBy,
          'lng': lng,
          'lat': lat,
          'firstTime': firstTime ?? DateTime.now().millisecond.toString(),
        },
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'getChatroomList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return _data;
  }
}
