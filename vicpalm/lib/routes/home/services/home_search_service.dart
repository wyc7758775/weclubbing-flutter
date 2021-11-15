import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/home/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_history_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/corporate/corporate_rank_response_entity.dart';

/// create by 韦斌 on 2021/11/8 16:58
/// 说明: 首页搜索列表数据层
mixin HomeSearchService {
  /// 获取搜索关键字
  ///
  /// * 参数
  ///
  /// * [skip] 类型: [int], 选填, 从第X条开始
  /// * [limit] 类型: [String], 选填, X条/页
  ///
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  ///
  Future<List<GetHistoryResponseData>?> getHistoryList({
    String? skip,
    String? limit,
    bool? showLoading,
  }) async {
    try {
      final _result = await ApiClient().getResult<List<GetHistoryResponseData>>(
        path: HomeApiKeys.getHistoryUrl,
        showLoading: showLoading ?? false,
        query: <String, dynamic>{
          'skip': skip,
          'limit': limit,
        },
      );
      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getHistory',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取企业列表
  ///
  /// * 参数
  ///
  /// * [type] 类型: [String], 选填, local(本地,merchantCityId),province(全省,merchantCityId),country（全国）
  /// * [provinceId] 类型: [String], 选填, 省id
  /// * [merchantCityId] 类型: [String], 选填, 企业城市id
  /// * [tagCode] 类型: [String], 选填, 行业大类
  /// * [filter] 类型: [String], 选填, 过滤字符串
  /// * [skip] 类型: [int], 选填, 跳过多少条[(第几页 - 1) * limit]
  /// * [limit] 类型: [int], 选填, 每页多少条[20]
  /// * [orderBy] 类型: [String], 选填, 排序方式[distance,hot,time]
  /// * [app] 类型: [String], 选填, app名称
  /// * [banMerchantType] 类型: [String], 选填, 要过滤（不展示）的企业类型，365小店=365store
  /// * [tagCodeType] 类型: [String], 选填, 行业类型(isOfficial公共事务|nonOfficial非公共事务)
  ///
  /// * [showLoading] 类型: [bool], 选填, 行业类型(isOfficial公共事务|nonOfficial非公共事务)
  ///
  Future<List<CorporateRankResponseEntity>?> getMerchantList({
    String? type,
    String? provinceId,
    String? merchantCityId,
    String? tagCode,
    String? filter,
    int? skip,
    int? limit,
    String? orderBy,
    String? app,
    String? banMerchantType,
    String? tagCodeType,
    bool? showLoading,
  }) async {
    try {
      final _result =
          await ApiClient().getResult<List<CorporateRankResponseEntity>>(
        path: HomeApiKeys.getMerchantListUrl,
        showLoading: showLoading ?? false,
        query: <String, dynamic>{
          'type': type,
          'provinceId': provinceId,
          'merchantCityId': merchantCityId,
          'tagCode': tagCode,
          'filter': filter,
          'skip': skip,
          'limit': limit,
          'orderBy': orderBy,
          'app': app,
          'banMerchantType': banMerchantType,
          'tagCodeType': tagCodeType,
        },
      );
      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getMerchantList',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取商品列表
  ///
  /// * 参数
  ///
  /// * [page] 类型: [String], 选填, 页码
  /// * [typeCodes] 类型: [String], 选填, 类型码
  /// * [storeCode] 类型: [String], 选填, 企业code
  /// * [excludedProductTypeCodes] 类型: [String], 选填, 排除货源类型码
  /// * [cityId] 类型: [String], 选填, 城市ID
  /// * [locationCityId] 类型: [String], 选填, 定位城市ID
  /// * [keyword] 类型: [String], 选填, 关键字
  /// * [tagCodes] 类型: [String], 选填, 业务类型
  /// * [lng] 类型: [double], 选填, 经度
  /// * [lat] 类型: [double], 选填, 纬度
  /// * [productTypeCode] 类型: [String], 选填, 商品类型码
  /// * [productTypeCodes] 类型: [String], 选填, 商品类型码
  /// * [addressType] 类型: [String], 选填, 地址类型
  /// * [sortOrder] 类型: [String], 选填, 顺序(desc:降序; asc:升序)
  /// * [sortType] 类型: [String], 选填, 排序(distance:距离; time:时间; hot:热度; store:商铺; product:产品; price:价格)
  /// * [categoryCode] 类型: [String], 选填, 分组编号
  /// * [hidden] 类型: [String], 选填, 隐藏标识
  /// * [app] 类型: [String], 选填, 商家平台app，默认不传为null视为掌创人生平台商家，传travel则为旅游平台商家
  /// * [travelEventType] 类型: [int], 选填, app=travel时有效，旅游平台商家活动类型，酒店（hotel），出行（go），特产美食（food），传参示例：["hotel","go","food"]
  /// * [type] 类型: [String], 选填, 旅居用,vr,video微视
  /// * [provinceCode] 类型: [String], 选填, 筛选：省code
  /// * [cityCode] 类型: [String], 选填, 筛选：城市code
  /// * [areaCode] 类型: [String], 选填, 筛选：地区/县code
  /// * [videoType] 类型: [String], 选填, 视频类型(vr:vr视频,video:微视,all:全部)
  /// * [isShowPromote] 类型: [String], 选填, 是否显示用户裂变活动，0不显示，1显示
  /// * [allStore] 类型: [String], 选填, 旅居显示总分店商品
  /// * [getOnshelf] 类型: [String], 选填, 控制列表返回onshelf信息，家居web页用
  /// * [getIntegralEvent] 类型: [String], 选填, 是否获取积分商城的商品，传yes则可以获取
  /// * [pageIndex] 类型: [String], 选填, 页数
  /// * [pageLimit] 类型: [String], 选填, 一页多少条
  ///
  /// * [showLoading] 类型: [bool], 选填, 行业类型(isOfficial公共事务|nonOfficial非公共事务)
  ///
  Future<GetProductListResponseData?> getGoodsList({
    String? page,
    String? typeCodes,
    String? storeCode,
    String? excludedProductTypeCodes,
    String? cityId,
    String? locationCityId,
    String? keyword,
    String? tagCodes,
    double? lng,
    double? lat,
    String? productTypeCode,
    String? productTypeCodes,
    String? addressType,
    String? sortOrder,
    String? sortType,
    String? categoryCode,
    String? hidden,
    String? app,
    int? travelEventType,
    String? type,
    String? provinceCode,
    String? cityCode,
    String? areaCode,
    String? videoType,
    String? isShowPromote,
    String? allStore,
    String? getOnshelf,
    String? getIntegralEvent,
    String? pageIndex,
    String? pageLimit,
    bool? showLoading,
  }) async {
    try {
      final _result = await ApiClient().getResult<GetProductListResponseData>(
        path: HomeApiKeys.getProductList,
        showLoading: showLoading ?? false,
        query: <String, dynamic>{
          "page": page,
          "typeCodes": typeCodes,
          "storeCode": storeCode,
          "excludedProductTypeCodes": excludedProductTypeCodes,
          "cityId": cityId,
          "locationCityId": locationCityId,
          "keyword": keyword,
          "tagCodes": tagCodes,
          "lng": lng,
          "lat": lat,
          "productTypeCode": productTypeCode,
          "productTypeCodes": productTypeCodes,
          "addressType": addressType,
          "sortOrder": sortOrder,
          "sortType": sortType,
          "categoryCode": categoryCode,
          "hidden": hidden,
          "app": app,
          "travelEventType": travelEventType,
          "type": type,
          "provinceCode": provinceCode,
          "cityCode": cityCode,
          "areaCode": areaCode,
          "videoType": videoType,
          "isShowPromote": isShowPromote,
          "allStore": allStore,
          "getOnshelf": getOnshelf,
          "getIntegralEvent": getIntegralEvent,
          "pageIndex": pageIndex,
          "pageLimit": pageLimit,
        },
      );
      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getMerchantList',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 获取商家动态分页
  ///
  /// * 参数
  ///
  /// * [merchantCityId] 类型: [String], 选填, 商家所在城市ID，默认全部
  /// * [type] 类型: [String], 选填, 类型(news,charity),默认全部
  /// * [merchantCode] 类型: [String], 选填, 商家编码
  /// * [hidden] 类型: [int], 选填, 是否显示被拒绝
  /// * [tagCode] 类型: [String], 选填, 行业编码
  /// * [tagCodeBig] 类型: [String], 选填, 行业大类编码
  /// * [setMerchant] 类型: [bool], 选填, 设置企业信息
  /// * [includePlatform] 类型: [bool], 选填, 包含平台资讯
  /// * [scope] 类型: [String], 选填, 资讯范围(home/merchant)
  /// * [index] 类型: [int], 选填, 第几页
  /// * [limit] 类型: [int], 选填, 每页多少条
  /// * [action] 类型: [String], 选填, 操作类型
  /// * [app] 类型: [String], 选填, app名称
  /// * [userId] 类型: [String], 选填, 发布用户
  /// * [clerk] 类型: [int], 选填, 是否在名片展示1/0
  /// * [useCache] 类型: [String], 选填, 是否使用缓存（默认使用，传no不使用）
  /// * [findType] 类型: [int], 选填, PC后台传all参数，获取分店待总店审核的动态
  /// * [provinceCode] 类型: [String], 选填, 省code
  /// * [cityCode] 类型: [String], 选填, 市code
  /// * [areaCode] 类型: [String], 选填, 区code
  /// * [lng] 类型: [double], 选填, 经度(sortType=distance可用)
  /// * [lat] 类型: [double], 选填, 纬度(sortType=distance可用)
  /// * [sortOrder] 类型: [String], 选填, 顺序(desc:降序; asc:升序),默认desc
  /// * [sortType] 类型: [String], 选填, 排序(distance:距离; dateTime:时间;)默认：dateTime
  /// * [filterMerchant] 类型: [String], 选填, 过滤商家信息【true/false(默认true)】
  /// * [filterUser] 类型: [String], 选填, 过滤用户信息【true/false(默认true)】
  /// * [searchValue] 类型: [String], 选填, 过滤字符串
  /// * [pageIndex] 类型: [String], 选填, 过滤字符串
  /// * [pageLimit] 类型: [String], 选填, 过滤字符串
  ///
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  ///
  Future<CompanyNews?> getMerchantNewsPage({
    String? merchantCityId,
    String? type,
    String? merchantCode,
    int? hidden,
    String? tagCode,
    String? tagCodeBig,
    bool setMerchant = true,
    bool? includePlatform,
    String? scope,
    int? index,
    int? limit,
    String? action,
    String? app,
    String? userId,
    int? clerk,
    String? useCache,
    int? findType,
    String? provinceCode,
    String? cityCode,
    String? areaCode,
    double? lng,
    double? lat,
    String? sortOrder,
    String? sortType,
    String? filterMerchant,
    String? filterUser,
    String? searchValue,
    String? pageIndex,
    String? pageLimit,
    bool? showLoading,
  }) async {
    try {
      final _result = await ApiClient().getResult<CompanyNews>(
        path: HomeApiKeys.getMerchantNewsPageUrl,
        showLoading: showLoading ?? false,
        query: <String, dynamic>{
          "merchantCityId": merchantCityId,
          "type": type,
          "merchantCode": merchantCode,
          "hidden": hidden,
          "tagCode": tagCode,
          "tagCodeBig": tagCodeBig,
          "setMerchant": setMerchant,
          "includePlatform": includePlatform,
          "scope": scope,
          "index": index,
          "limit": limit,
          "action": action,
          "app": app,
          "userId": userId,
          "clerk": clerk,
          "useCache": useCache,
          "findType": findType,
          "provinceCode": provinceCode,
          "cityCode": cityCode,
          "areaCode": areaCode,
          "lng": lng,
          "lat": lat,
          "sortOrder": sortOrder,
          "sortType": sortType,
          "filterMerchant": filterMerchant,
          "filterUser": filterUser,
          "searchValue": searchValue,
          "pageIndex": pageIndex,
          "pageLimit": pageLimit,
        },
      );
      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getMerchantNewsPage',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }
}
