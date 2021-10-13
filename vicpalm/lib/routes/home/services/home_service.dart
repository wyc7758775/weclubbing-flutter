import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';

import 'package:com_weclubbing_vicpalm/routes/home/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_advert_list_request_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_advert_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_chatroom_list_request_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_chatroom_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_request_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_recommend_merchant_list_request_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_recommend_merchant_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_recommend_product_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_video_plaza_list_response_entity.dart';

import 'package:com_weclubbing_vicpalm/routes/home/repositories/home_repository.dart';

/// 数据层服务
mixin HomeService {
  /// 请求
  final _homeRepository = HomeRepository();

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

  /// 获取首页广告列表
  Future<bool> getAdvertList({GetAdvertListRequestEntity? request}) async {
    final _getAdvertListRequest = GetAdvertListRequestEntity().merge(request);
    try {
      final _result = await _homeRepository.getAdvertList(
        _getAdvertListRequest.cityId,
        _getAdvertListRequest.channel,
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

  /// 获取首页推荐企业列表
  Future<bool> getRecommendMerchantList(
      {GetRecommendMerchantListRequestEntity? request}) async {
    final _getRecommendMerchantListRequest =
        GetRecommendMerchantListRequestEntity().merge(request);
    try {
      final _result = await _homeRepository.getRecommendMerchantList(
        _getRecommendMerchantListRequest.type,
        _getRecommendMerchantListRequest.recommendType,
        _getRecommendMerchantListRequest.skip,
        _getRecommendMerchantListRequest.limit,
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

  /// 获取首页商品列表
  Future<ApiClientResult<GetProductListResponseData>> getProductList(
      {GetProductListRequestEntity? request}) async {
    final _getProductListRequest = GetProductListRequestEntity().merge(request);
    ApiClientResult<GetProductListResponseData> _data =
        const ApiClientResult<GetProductListResponseData>();
    try {
      _data = await _homeRepository.getProductList(
        _getProductListRequest.pageIndex,
        _getProductListRequest.pageLimit,
        _getProductListRequest.productTypeCode,
        _getProductListRequest.addressType,
        _getProductListRequest.sortType,
        _getProductListRequest.sortOrder,
        _getProductListRequest.tagCodes,
        _getProductListRequest.lng,
        _getProductListRequest.lat,
        _getProductListRequest.typeCodes,
        _getProductListRequest.excludedProductTypeCodes,
        _getProductListRequest.hidden,
        _getProductListRequest.locationCityId,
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

  /// 获取推荐好物列表
  Future<ApiClientResult<GetRecommendProductListResponseData>>
      getRecommendProductList(int index, int limit) async {
    ApiClientResult<GetRecommendProductListResponseData> _data =
        const ApiClientResult<GetRecommendProductListResponseData>();
    try {
      _data = await _homeRepository.getRecommendProductList(index, limit);
    } catch (error, stackTrace) {
      Logger().debug(
        'getRecommendProductList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return _data;
  }

  /// 获取视频广场列表
  Future<ApiClientResult<GetVideoPlazaListResponseData>> getVideoPlazaList(
      int index, int limit) async {
    ApiClientResult<GetVideoPlazaListResponseData> _data =
        const ApiClientResult<GetVideoPlazaListResponseData>();
    try {
      _data = await _homeRepository.getVideoPlazaList(index, limit);
    } catch (error, stackTrace) {
      Logger().debug(
        'getVideoPlazaList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return _data;
  }

  /// 获取首页直播间列表
  Future<ApiClientResult<List<GetChatroomListResponseData>>> getChatroomList(
      {GetChatroomListRequestEntity? request}) async {
    final _getChatroomListRequest =
        GetChatroomListRequestEntity().merge(request);
    ApiClientResult<List<GetChatroomListResponseData>> _data =
        const ApiClientResult<List<GetChatroomListResponseData>>();
    try {
      _data = await _homeRepository.getChatroomList(
        _getChatroomListRequest.type,
        _getChatroomListRequest.tagCode,
        _getChatroomListRequest.skip,
        _getChatroomListRequest.limit,
        _getChatroomListRequest.orderBy,
        _getChatroomListRequest.lng,
        _getChatroomListRequest.lat,
        _getChatroomListRequest.firstTime,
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
