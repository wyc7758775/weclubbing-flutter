import 'dart:convert';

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

import 'package:com_weclubbing_vicpalm/routes/home/repositories/home_repository.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

/// 数据层服务
mixin HomeService {
  /// 请求
  final _homeRepository = HomeRepository();

  /// 首页广告列表
  final _advertList = <GetAdvertListResponseData>[].obs;

  /// 首页广告列表
  List<GetAdvertListResponseData> get advertList => _advertList.toList();

  /// 推荐企业列表
  final _recommendMerchantList = <GetRecommendMerchantListResponseData>[].obs;

  /// 推荐企业列表
  List<GetAdvertListResponseData> get recommendMerchantList =>
      _advertList.toList();

  /// 获取首页广告列表
  Future<bool> getAdvertList({GetAdvertListRequestEntity? request}) async {
    final _getAdvertListRequest = GetAdvertListRequestEntity().merge(request);
    try {
      final _result = await _homeRepository.getAdvertList(
        _getAdvertListRequest.cityId,
        _getAdvertListRequest.channel,
      );
      if (_result.isDataValid && _result.data!.isNotEmpty) {
        _advertList.assignAll(_result.data!);
        cacheAdvertList(_result);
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

  /// 获取缓存的首页广告列表
  List<GetAdvertListResponseData>? getCachedAdvertList() {
    ApiClientResult<List<GetAdvertListResponseData>>? _result;
    try {
      // 从缓存获取
      final jsonString =
          MMKVStorage().getString(HomeCacheKeys.advertListCacheKey);
      // 序列化
      if (jsonString != null) {
        _result = ApiClientResult<List<GetAdvertListResponseData>>.fromJson(
          json.decode(jsonString) as Map<String, dynamic>,
        );
      }
      if (_result != null && _result.isDataValid && _result.data!.isNotEmpty) {
        _advertList.assignAll(_result.data!);
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCachedAdvertList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return _result?.data;
  }

  /// 缓存首页广告列表
  bool cacheAdvertList(
      ApiClientResult<List<GetAdvertListResponseData>> result) {
    try {
      return MMKVStorage().setString(
        HomeCacheKeys.advertListCacheKey,
        json.encode(result.toJson()),
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'cacheAdvertList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 清除缓存的首页广告列表
  bool clearCachedAdvertList() {
    try {
      MMKVStorage().removeValue(HomeCacheKeys.advertListCacheKey);
      return true;
    } catch (error, stackTrace) {
      Logger().debug(
        'clearCachedAdvertList',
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
        _recommendMerchantList.assignAll(_result.data!);
        cacheRecommendMerchantList(_result);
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

  /// 获取缓存的推荐企业列表
  List<GetRecommendMerchantListResponseData>? getCachedRecommendMerchantList() {
    ApiClientResult<List<GetRecommendMerchantListResponseData>>? _result;
    try {
      // 从缓存获取
      final jsonString =
          MMKVStorage().getString(HomeCacheKeys.merchantListCacheKey);
      // 序列化
      if (jsonString != null) {
        _result = ApiClientResult<
            List<GetRecommendMerchantListResponseData>>.fromJson(
          json.decode(jsonString) as Map<String, dynamic>,
        );
      }
      if (_result != null && _result.isDataValid && _result.data!.isNotEmpty) {
        _recommendMerchantList.assignAll(_result.data!);
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCachedRecommendMerchantList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return _result?.data;
  }

  /// 缓存推荐企业列表
  bool cacheRecommendMerchantList(
      ApiClientResult<List<GetRecommendMerchantListResponseData>> result) {
    try {
      return MMKVStorage().setString(
        HomeCacheKeys.merchantListCacheKey,
        json.encode(result.toJson()),
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'cacheRecommendMerchantList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 清除缓存的推荐企业列表
  bool clearCachedRecommendMerchantList() {
    try {
      MMKVStorage().removeValue(HomeCacheKeys.merchantListCacheKey);
      return true;
    } catch (error, stackTrace) {
      Logger().debug(
        'clearCachedRecommendMerchantList',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 获取首页商品列表
  Future<ApiClientResult<List<GetProductListResponseData>>> getProductList(
      {GetProductListRequestEntity? request}) async {
    final _getProductListRequest = GetProductListRequestEntity().merge(request);
    return _homeRepository.getProductList(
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
  }

  /// 获取首页直播间列表
  Future<ApiClientResult<List<GetChatroomListResponseData>>> getChatroomList(
      {GetChatroomListRequestEntity? request}) async {
    final _getChatroomListRequest =
        GetChatroomListRequestEntity().merge(request);
    return _homeRepository.getChatroomList(
      _getChatroomListRequest.type,
      _getChatroomListRequest.tagCode,
      _getChatroomListRequest.skip,
      _getChatroomListRequest.limit,
      _getChatroomListRequest.orderBy,
      _getChatroomListRequest.lng,
      _getChatroomListRequest.lat,
      _getChatroomListRequest.firstTime,
    );
  }
}
