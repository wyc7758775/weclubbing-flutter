import 'dart:convert';
import 'dart:io';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/amap_pois_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_card_mall_goods_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/business_sort_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_source_square_repository_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_type_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/merchant_api.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/branch_show_data.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_goods_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_partner_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/merchant_chart_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/merchant_map_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/service_list.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/constants/real_estate_api.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/estate_list.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/merchant_info.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/real_source_info.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/merchant_poster_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/merchant_poster_template_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/merchant_news_api.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_news/tag_response.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

/// 数据层服务
mixin CompanyService {
  final _userController = UserController();

  final _companyMap = <String, CompanyInfo>{}.obs;

  /// 获取商品池
  Map<String, CompanyInfo> get companyMap => _companyMap;

  /// 获取商品信息
  Future<CompanyInfo> getCompanyInfoFromRemote(String merchantCode) async {
    CompanyInfo _resultData = CompanyInfo();

    try {
      final _companyResult = await getMerchantInfo(code: merchantCode);
      if (_companyResult.userCode != null) {
        _resultData = _companyResult;

        await Future.wait<dynamic>([
          getCompanyConfig(merchantCode: merchantCode),
          getCompanyStatus(merchantCode: merchantCode),
          getCompanyNewsTypeList(merchantCode: merchantCode, hidden: 1),
          getCompanyGoodsTypeList(merchantCode: merchantCode),
          countByMerchantCode(merchantCode: merchantCode),
        ]).then((value) {
          final _companyConfig =
              value[0] as ApiClientResult<List<CompanyInfoConfig>>;
          final _companyStatus = value[1] as ApiClientResult<CompanyStatus>;
          final _companyNewsType =
              value[2] as ApiClientResult<List<CompanyNewsType>>;
          final _companyGoodsType =
              value[3] as ApiClientResult<CompanyGoodsType>;
          final _tempMap = value[4] as ApiClientResult<Map<String, int>>;

          if (_companyConfig.isDataValid) {
            _resultData.companyInfoConfig = _companyConfig.data!;
          }

          if (_companyStatus.isDataValid) {
            _resultData.companyStatus = _companyStatus.data!;
          }

          if (_companyNewsType.isDataValid) {
            _resultData.companyNewsTypes = _companyNewsType.data!;
            final CompanyNewsType all = CompanyNewsType();
            all.typeName = "全部";
            _resultData.companyNewsTypes!.insert(0, all);
          }

          if (_companyGoodsType.isDataValid) {
            // if (_resultData.companyGoodsType!.typeList.isNotEmpty) {
            _resultData.companyGoodsType = _companyGoodsType.data!;
            final CompanyGoodsTypeList all = CompanyGoodsTypeList();

            int count = 0;
            for (var temp in _resultData.companyGoodsType!.typeList) {
              count += temp.count ?? 0;
            }

            all.name = "全部商品";
            all.count = count;
            _resultData.companyGoodsType!.typeList.insert(0, all);
            // }
          }

          if (_tempMap.isDataValid) {
            final Map<String, int> temp = Map<String, int>.from(_tempMap.data!);
            _resultData.merchant?.followCount = temp["count"];
          }
        });
      }

      _companyMap.assign(merchantCode, _resultData);

      cacheCompanyInfoMap();
    } catch (error, stackTrace) {
      Logger().debug(
        'getCompanyInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return _resultData;
  }

  /// 缓存商品池
  bool cacheCompanyInfoMap() {
    try {
      final Map<String, String> save = {};
      for (final String key in _companyMap.keys) {
        final CompanyInfo info = _companyMap[key]!;
        final String str = json
            .encode(info.toJson()); //json.encode(_goodsInfoMap[key]!.toJson());
        save[key] = str;
      }
      final String jsonStr = json.encode(save);
      return MMKVStorage().setString(
        CompanyCacheKeys.companyInfoCacheKey,
        jsonStr,
      );
    } catch (error, stackTrace) {
      Logger().debug(
        'cacheCompanyInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 获取缓存商品池
  bool getCacheCompanyInfoMap() {
    try {
      // 从缓存获取
      final jsonString =
          MMKVStorage().getString(CompanyCacheKeys.companyInfoCacheKey);

      // 序列化
      if (jsonString != null) {
        final Map<String, dynamic> temp =
            json.decode(jsonString) as Map<String, dynamic>;

        for (final key in temp.keys) {
          final CompanyInfo company = CompanyInfo().fromJson(
              json.decode(temp[key].toString()) as Map<String, dynamic>);

          _companyMap[key] = company;
        }

        /*
        temp.keys.map((String key) {
          final CompanyInfo company =
              CompanyInfo().fromJson(temp[key] as Map<String, dynamic>);

          _companyMap[key] = company;
        });

         */
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCachedCompanyInfo',
        error: error,
        stackTrace: stackTrace,
      );
      return false;
    }

    return true;
  }

  /// 清除缓存的商品信息
  bool clearCachedCompanyInfo() {
    try {
      MMKVStorage().removeValue(CompanyCacheKeys.companyInfoCacheKey);
      return true;
    } catch (error, stackTrace) {
      Logger().debug(
        'clearCachedCompanyInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 获取企业配置
  /// wzj 2021/10/25 16:39
  ///
  /// 参数：
  ///
  /// * [merchantCode] 类型: [String], 必填 商家code
  ///
  /// 结果：
  ///
  /// * [ApiClientResult<List<CompanyInfoConfig>>] - 如果为null则返回空的实体
  ///
  Future<ApiClientResult<List<CompanyInfoConfig>>?> getCompanyConfig(
      {required String merchantCode}) async {
    try {
      final _result = await ApiClient().getResult<List<CompanyInfoConfig>>(
          path: MerchantApi.merchantConfig,
          query: <String, dynamic>{'merchantCode': merchantCode});
      if (_result.isDataValid) {
        return _result;
      }
    } on Exception catch (e) {
      Logger().debug('getCompanyConfig', error: e);
    }
  }

  /// 获取企业状态
  /// wzj 2021/10/25 16:39
  ///
  /// 参数：
  ///
  /// * [merchantCode] 类型: [String], 必填 商家code
  ///
  /// 结果：
  ///
  /// * [ApiClientResult<List<CompanyInfoConfig>>] - 如果为null则返回空的实体
  ///
  Future<ApiClientResult<CompanyStatus>?> getCompanyStatus(
      {required String merchantCode}) async {
    try {
      final _result = await ApiClient().getResult<CompanyStatus>(
          path: MerchantApi.merchantStatus,
          query: <String, dynamic>{'merchantCode': merchantCode});
      if (_result.isDataValid) {
        return _result;
      }
    } on Exception catch (e) {
      Logger().debug('getCompanyStatus', error: e);
    }
  }

  /// 获取企业已发布动态类型
  /// wzj 2021/10/25 16:39
  ///
  /// 参数：
  ///
  /// * [merchantCode] 类型: [String], 必填 商家code   hidden
  /// * [hidden] 类型: [int], 选填 是否显示被拒绝
  ///
  /// 结果：
  ///
  /// * [ApiClientResult<List<CompanyInfoConfig>>] - 如果为null则返回空的实体
  ///
  Future<ApiClientResult<List<CompanyNewsType>>?> getCompanyNewsTypeList(
      {required String merchantCode, int? hidden}) async {
    try {
      var map = <String, dynamic>{
        'merchantCode': merchantCode,
        'hidden': hidden
      };
      final _result = await ApiClient().getResult<List<CompanyNewsType>>(
          path: MerchantApi.newsTypeList, query: map);
      if (_result.isDataValid) {
        return _result;
      }
    } on Exception catch (e) {
      Logger().debug('getCompanyNewsTypeList', error: e);
    }
  }

  ///=======================分割线====企业展示里面的动态=============
  /// 获取动态分类
  /// wzj 2021/11/24 17:42
  ///
  /// 参数：
  ///
  /// * [rootCode] 类型: [String], 必填 根节点编号
  ///
  /// 结果：
  ///
  /// * [GoodsSourceSquareData] - 如果为null则返回空的实体
  ///
  Future<List<TagResponse>> getNewTypeList({required String code}) async {
    try {
      final _result = await ApiClient().getResult<List<TagResponse>>(
          showLoading: true,
          path: MerchantNewsCreateApi.merchantNewsTypeList,
          query: <String, String>{
            "merchantCode": code,
            "tagCode": await getTagCode(code: code),
          });
      if (_result.result && _result.data != null) {
        return _result.data!;
      }
    } catch (e) {
      Logger().debug("getNewTypeList", error: e);
    }
    return [];
  }

  /// 获取动态列表
  /// wzj 2021/11/24 17:42
  ///
  /// 参数：
  ///
  /// * [code] 类型: [String], 必填 商家code
  /// * [type] 类型: [String], 必填 分类
  ///
  /// 结果：
  ///
  /// * [List] - 如果为null则返回空的列表
  ///
  Future<List<CompanyNewsList>> getNewList(
      {required String code,
      required String type,
      int? index = 1,
      int? limit = 10}) async {
    try {
      var params = <String, dynamic>{
        "merchantCode": code,
        "type": type,
        "skip": index! * limit!,
        "limit": limit,
        "hidden": 1,
        "setMerchant": true,
        "cache": false
      };
      final _result = await ApiClient().getResult<List<CompanyNewsList>>(
          path: MerchantNewsCreateApi.newList, query: params);
      if (_result.result && _result.data != null) {
        return _result.data!;
      }
    } catch (e) {
      Logger().debug("getNewList", error: e);
    }
    return [];
  }

  ///  获取企业分类code
  Future<String> getTagCode({required String code}) async {
    try {
      final _result = await ApiClient().getResult<List<TagResponse>>(
          path: MerchantNewsCreateApi.merchantTagList,
          query: <String, String>{
            "merchantCode": code,
          });
      if (_result.result && _result.data != null) {
        return _result.data![0].tagCode ?? "";
      }
    } catch (e) {
      Logger().debug("message", error: e);
    }
    return "";
  }

  ///=======================================分割线 end=================

  /// 获取企业已发布商品类型
  /// wzj 2021/10/25 16:39
  ///
  /// 参数：
  ///
  /// * [merchantCode] 类型: [String], 必填 商家code   hidden
  ///
  /// 结果：
  ///
  /// * [ApiClientResult<List<CompanyInfoConfig>>] - 如果为null则返回空的实体
  ///
  Future<ApiClientResult<CompanyGoodsType>?> getCompanyGoodsTypeList(
      {required String merchantCode}) async {
    var map = <String, dynamic>{
      'storeCode': merchantCode,
      'countEvent': 1,
      'excludeEmpty': 1,
      'statuses': json.encode([1]),
      'productStatuses': json.encode([1]),
      'typeCodes': json.encode(['original', 'universalRebate']),
    };
    var role = _companyMap[merchantCode]?.role;
    //是否是该店员工
    if (role == '0' || role == '1' || role == '2') {
      map['typeCodes'] =
          json.encode(['original', 'inreward', 'universalRebate']);
    }
    try {
      final _result = await ApiClient().getResult<CompanyGoodsType>(
          path: MerchantApi.eventTypeList, query: map);

      if (_result.isDataValid) {
        return _result;
      }
    } on Exception catch (e) {
      Logger().debug('getCompanyGoodsTypeList', error: e);
    }
  }

  /// 统计收藏该商家的人数
  /// wzj 2021/10/25 16:39
  ///
  /// 参数：
  ///
  /// * [merchantCode] 类型: [String], 必填 商家code   hidden
  ///
  /// 结果：
  ///
  /// * [ApiClientResult<List<CompanyInfoConfig>>] - 如果为null则返回空的实体
  ///
  Future<ApiClientResult<Map<String, int>>?> countByMerchantCode(
      {required String merchantCode}) async {
    try {
      final _result = await ApiClient().getResult<Map<String, int>>(
          path: MerchantApi.countByMerchantCode,
          query: <String, dynamic>{'merchantCode': merchantCode});
      if (_result.isDataValid) {
        return _result;
      }
    } on Exception catch (e) {
      Logger().debug('countByMerchantCode', error: e);
    }
  }

  /// 访问企业/企业热度
  ///
  /// wzj 2021/10/21 10:03
  ///
  /// 参数：
  ///
  /// * [merchantCode] 类型: [String], 必填 商家code
  ///
  /// 结果：
  ///
  /// * [int] - 如果为null则返回空的实体
  ///
  Future<int?> merchantHot(String merchantCode) async {
    try {
      final _result = await ApiClient().getResult<int>(
          path: MerchantApi.merchantHot,
          query: <String, String>{'merchantCode': merchantCode});
      return _result.data ?? 0;
    } catch (error, stackTrace) {
      Logger().debug(
        'merchantHot',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取商品列表
  /// wzj 2021/10/25 19:56
  ///
  /// 参数：
  ///
  /// * [merchantCode] 类型: [String], 必填 商家详情
  /// * [page] 类型: [int], 必填 页数
  ///
  /// 结果：
  ///
  /// * [CompanyGoods] - 如果为null则返回空的实体
  ///
  Future<CompanyGoods> getCompanyGoods(
      String merchantCode, String? role, int page,
      {String? typeCode}) async {
    CompanyGoods _goods = CompanyGoods();

    var params = <String, dynamic>{
      'storeCode': merchantCode,
      'merchantCode': merchantCode,
      'page': page,
      'categoryCode': typeCode
    };
    if (role == "0" || role == "1" || role == "2") {
      params["typeCodes"] =
          json.encode(['original', 'inreward', 'universalRebate']);
    } else {
      params["typeCodes"] = json.encode(['original', 'universalRebate']);
    }

    try {
      final _result = await ApiClient().getResult<CompanyGoods>(
          path: MerchantApi.storeHomePage, query: params);
      if (_result.isDataValid) {
        _goods = _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCompanyGoods',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return _goods;
  }

  /// 获取动态列表
  ///
  /// wzj 2021/10/26 11:14
  ///
  /// 参数：
  ///
  /// * [merchantCode] 类型: [String], 必填 商家code
  /// * [page] 类型: [int], 必填 分页
  /// * [type] 类型: [String], 选题 分类type
  ///
  /// 结果：
  ///
  /// * [GoodsSourceSquareData] - 如果为null则返回空的实体
  ///
  Future<CompanyNews> getCompanyNews(
      {required String merchantCode, required int page, String? type}) async {
    CompanyNews _news = CompanyNews();
    final queryParameters = <String, dynamic>{
      'merchantCode': merchantCode,
      'index': page,
      'limit': 10,
      'setMerchant': true,
      'includePlatform': true,
      'scope': 'merchant'
    };
    if ((type ?? "").isNotEmpty) {
      queryParameters["type"] = type;
    }
    try {
      final _result = await ApiClient().getResult<CompanyNews>(
        path: MerchantApi.newsList,
        query: queryParameters,
      );
      if (_result.isDataValid) {
        _news = _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCompanyNews',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return _news;
  }

  /// 获取企业状态
  ///
  ///
  /// wzj 2021/10/26 9:31
  ///
  /// 参数：
  ///
  /// * [merchantCode] 类型: [String], 必填 商家code
  ///
  /// 结果：
  ///
  /// * [Map] - map
  ///
  Future<Map> getMerchantStatus(String merchantCode) async {
    Map res = <String, dynamic>{};
    try {
      // final _result = await _companyRepository.merchantStatus(merchantCode);
      final _result = await ApiClient().getResult<Map<String, dynamic>>(
        path: MerchantApi.merchantStatus,
        query: <String, String>{'merchantCode': merchantCode},
      );
      if (_result.isDataValid) {
        res = _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getCompanyNews',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return res;
  }

  /// 企业详情
  /// wzj 2021/10/15 11:36
  ///
  /// 参数：
  ///
  /// * [code] 类型: [String], 选填企业code 不传就是查自己
  ///
  /// 结果：
  ///
  /// * [MerchantInfo] - 如果为null则返回空的实体
  ///
  Future<CompanyInfo> getMerchantInfo({String? code}) async {
    try {
      final _result = await ApiClient().getResult<CompanyInfo>(
        path: MerchantApi.merchantInfo,
        query: <String, String>{'merchantCode': code ?? ''},
      );
      if (_result.data != null) {
        if (code != null) {
          _companyMap.assign(_result.data?.merchant?.code ?? "", _result.data!);
          cacheCompanyInfoMap();
        }
        return _result.data!;
      }
    } catch (e) {
      Logger().debug("getMerchantInfo", error: e);
    }
    return CompanyInfo();
  }

  /// 动态详情
  /// wzj 2021/10/18 9:42
  ///
  /// 参数：
  ///
  /// * [id] 类型: [String], 必填 动态ID
  ///
  /// 结果：
  ///
  /// * [CompanyNewsList] - 如果为null则返回空的实体
  ///
  Future<CompanyNewsList> getNewsInfo({required String id}) async {
    try {
      final _result = await ApiClient().getResult<CompanyNewsList>(
          path: MerchantApi.newInfo,
          query: <String, dynamic>{'newsId': id, 'setMerchant': true});
      if (_result.result && _result.data != null) {
        return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('getNewsInfo', error: e);
    }
    return CompanyNewsList();
  }

  /// 获取企业购买的服务列表
  /// wzj 2021/10/18 15:04
  ///
  /// 参数：
  ///
  /// * [merchantCode] 类型: [String], 必填 商家code
  ///
  /// 结果：
  ///
  /// * [ServiceList] - 如果为null则返回空的实体
  ///
  Future<List<ServiceList>> getServiceList(
      {required String merchantCode}) async {
    try {
      final _result = await ApiClient().getResult<List<ServiceList>>(
          path: MerchantApi.serviceList,
          query: <String, String>{'merchantCode': merchantCode});
      if (_result.result && _result.data != null) {
        return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('getNewsInfo', error: e);
    }
    return [];
  }

  /// 旗下精英数量
  /// wzj 2021/10/15 11:36
  ///
  /// 参数：
  ///
  /// * [merchantCode] 类型: [String], 选填 商家code
  /// * [userId] 类型: [String], 选填 用户ID
  /// * [countType] 类型: [String], 选填 计算方式，如果是按照角色来计算就传role
  ///
  ///
  /// 结果：
  ///
  /// * [GoodsSourceSquareData] - 如果为null则返回空的实体
  ///
  Future<int?> getElitesCount(
      {String? merchantCode, String? userId, String? countType}) async {
    var params = {
      'merchantCode': merchantCode,
      'userId': userId,
      'countType': countType,
    };
    params.removeWhere((key, dynamic value) => value == null || value == '');
    try {
      final _result = await ApiClient().getResult<int>(
        path: MerchantApi.elitesCount,
        query: params,
      );
      if (_result.data != null) {
        return _result.data!;
      }
    } catch (e) {
      Logger().debug("getMerchantInfo", error: e);
    }
  }

  /*=======================智控店专用======================================*/
  /// 智控店企业展示数据
  /// wzj 2021/10/18 10:39
  ///
  /// 参数：
  ///
  /// * [merchantCode	] 类型: [String], 必填 企业code
  ///
  /// 结果：
  ///
  /// * [BranchShowData] - 如果为null则返回空的实体 value数据都是jsonStr
  ///
  Future<BranchShowData?> getBranchShowData(
      {required String merchantCode}) async {
    try {
      final _result = await ApiClient().getResult<BranchShowData>(
          path: MerchantApi.showData,
          query: <String, String>{'merchantCode': merchantCode});
      if (_result.result && _result.data != null) {
        return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('getNewsInfo', error: e);
    }
  }

  /// 获取企业列表（包含总店和分店）
  /// wzj 2021/10/18 10:47
  ///
  /// 参数：
  ///
  /// * [merchantCode] 类型: [String], 必填 商家code
  /// * [hidden] 类型: [int], 选填 是否隐藏下架，默认隐藏（0/1:不隐藏/隐藏）
  ///
  /// 结果：
  ///
  /// * [CompanyInfoMerchant] - 如果为null则返回空的实体
  ///
  Future<List<CompanyInfoMerchant>?> getMerchantList(
      {required String merchantCode, int? hidden}) async {
    var parameter = <String, String>{'merchantCode': merchantCode};
    if (hidden != null) {
      parameter.addAll({'hidden': hidden.toString()});
    }
    try {
      final _result = await ApiClient().getResult<List<CompanyInfoMerchant>>(
          path: MerchantApi.merchantList, query: parameter);
      if (_result.data != null) {
        return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('getNewsInfo', error: e);
    }
  }

/*=======================会员签到功能======================================*/
  /// 检查该用户是否可在该商家首页签到
  /// wzj 2021/10/18 11:32
  ///
  /// 参数：
  ///
  /// * [storeCode] 类型: [String], 必填 商家code
  ///
  /// 结果：
  ///
  /// * [bool] - 用户是否可在该商家首页签到
  ///
  Future<bool> signInCheckStatus({required String merchantCode}) async {
    if (_userController.userInfo.code != null) {
      var parameter = {
        'storeCode': merchantCode,
        'userCode': _userController.userInfo.code!
      };
      try {
        final _result = await ApiClient().getResult<String>(
            path: MerchantApi.signInCheckStatus, query: parameter);
        if (_result.data == '0') {
          return false;
        } else {
          return true;
        }
      } on Exception catch (e) {
        Logger().debug('signInCheckStatus', error: e);
      }
    }

    return false;
  }

  /// 用户在商家首页签到
  /// wzj 2021/10/18 11:32
  ///
  /// 参数：
  ///
  /// * [storeCode] 类型: [String], 必填 商家code
  ///
  /// 结果：
  ///
  /// * [ApiClientResult] - 返回信息msg 判断签到结果
  ///
  Future<ApiClientResult?> signIn({required String merchantCode}) async {
    if (_userController.userInfo.code != null) {
      try {
        final _result = await ApiClient().getResult<dynamic>(
            path: MerchantApi.signIn,
            showLoading: true,
            query: <String, String>{
              'storeCode': merchantCode,
              'userCode': _userController.userInfo.code!
            });
        return _result;
      } on Exception catch (e) {
        Logger().debug('signInCheckStatus', error: e);
      }
    }
  }

/*=======================会员签到功能======================================*/
  /// 企业货源列表
  /// wzj 2021/10/20 10:23
  ///
  /// 参数：
  ///
  /// * [storeCode] 类型: [String], 必填 根节点编号
  ///
  /// 结果：
  ///
  /// * [RealSourceInfo] - 如果为null则返回空的实体
  ///
  Future<RealSourceInfo> getSourceList(
      {required String storeCode, String? index, String? limit}) async {
    try {
      final _result = await ApiClient().getResult<RealSourceInfo>(
        path: RealEstateApi.sourceList,
        query: <String, String>{
          'storeCode': storeCode,
          'statuses': "[1]",
          "pageLimit": limit ?? "10",
          "pageIndex": index ?? "1",
        },
      );
      if (_result.data != null) {
        return _result.data!;
      }
    } catch (e) {
      Logger().debug("getSourceList", error: e);
    }
    return RealSourceInfo();
  }

  /// 获取定位点周边数据
  Future<List<AmapPoisPois>> getEstateMapAroundService({
    required double lat,
    required double lng,
    required String key,
    String? city,
    int? radius,
    String? type,
    int? limit,
    int? page,
    String? region,
  }) async {
    try {
      String url = "";

      final data = <String, String>{
        'key': AppConfig.aMapWebKey,
        "keywords": key,
        "location": "$lng,$lat",
        "types": type ?? "",
        "offset": (limit ?? 5).toString(),
        "page": (page ?? 1).toString(),
      };

      if (radius != null) {
        data["radius"] = radius.toString();
      }
      url = "https://restapi.amap.com/v3/place/around";

      if (region != null) {
        data["region"] = region;
      }

      final _result = await ApiClient().get<Map<String, dynamic>>(
        url,
        queryParameters: data,
      );
      if (_result.data != null) {
        final aMapPois = AmapPoisEntity().fromJson(_result.data!);
        return aMapPois.pois ?? [];
      }
    } catch (e) {
      Logger().debug("getEstateMapAroundService", error: e);
    }
    return [];
  }

  /// 获取地图周边信息
  /// msh 2021/10/20 10:23
  ///
  /// 参数：
  ///
  /// * [lat，lng] 类型: [double], 必填 经纬度
  /// * [key] 类型: [String], 必填 搜索关键字
  /// * [radius] 类型: [int], 必填 搜索范围单位米
  /// 结果：
  ///
  /// * [EstateList] - 如果为null则返回空的实体
  ///
  Future<List<AmapPoisPois>> getProjectMapAroundService({
    double? lat,
    double? lng,
    String? city,
    required String key,
    int? radius,
    String? type,
    int? limit,
    int? page,
    String? region,
  }) async {
    try {
      String url = "";

      final data = <String, String>{
        'key': AppConfig.aMapWebKey,
        "keywords": key,
        "types": type ?? "",
        "offset": (limit ?? 5).toString(),
        "page": (page ?? 1).toString(),
      };

      if (radius != null) {
        data["radius"] = radius.toString();
      }

      // if (lat != null && lng != null && lat > 0 && lng > 0) {
      //   data['location'] = "$lng,$lat";
      //   url = "https://restapi.amap.com/v3/place/around";
      // } else {
      //   url = "https://restapi.amap.com/v5/place/text?parameters";
      // }

      url = "https://restapi.amap.com/v5/place/text?parameters";

      if (city != null) {
        data['city'] = city;
      }

      if (region != null) {
        data["region"] = region;
      }

      final _result = await ApiClient().get<Map<String, dynamic>>(
        url,
        queryParameters: data,
      );
      if (_result.data != null) {
        final aMapPois = AmapPoisEntity().fromJson(_result.data!);
        return aMapPois.pois ?? [];
      }
    } catch (e) {
      Logger().debug("getProjectMapAroundService", error: e);
    }
    return [];
  }

  /// 逆地理位置数据获取
  Future<Map<String, dynamic>> getGeocodeDataService(
      {required double lat, required double lng}) async {
    String url = "https://restapi.amap.com/v3/geocode/regeo?parameters";
    final data = <String, String>{
      'key': AppConfig.aMapWebKey,
      "location": "$lng,$lat",
      "radius": "3000",
      "extensions": "all",
    };
    try {
      final _result = await ApiClient().get<Map<String, dynamic>>(
        url,
        queryParameters: data,
      );
      if (_result.data != null) {
        return _result.data!;
      }
    } catch (e) {
      Logger().debug("getGeocodeData", error: e);
    }
    return <String, dynamic>{};
  }

  /// 获取合伙人动态
  /// msh 2021/11/06 15:23
  ///
  /// 参数：
  ///
  /// * [merchantCode] 类型: [String], 必填 企业code
  /// * [limit] 类型: [String], 每页显示
  /// * [index] 类型: [int], 页码
  /// 结果：
  ///
  /// * [CompanyPartnerNewsEntity] - 如果为null则返回空的实体

  Future<CompanyPartnerNewsEntity> getMerchantPartnerNewsService({
    required String merchantCode,
    required int page,
    int? limit,
  }) async {
    try {
      final _result = await ApiClient().getResult<CompanyPartnerNewsEntity>(
          path: MerchantApi.merchantPartnerNews,
          query: <String, String>{
            "merchantCode": merchantCode,
            "index": page.toString(),
            "limit": (limit ?? 20).toString(),
            "setMerchant": "true",
          });
      if (_result.data != null) {
        return _result.data!;
      }
    } catch (e) {
      Logger().debug('signInCheckStatus', error: e);
    }

    return CompanyPartnerNewsEntity();
  }

  /// 根据支付Code获取 企业信息
  Future<MerchantInfoMerchant> getMerchantByPayCodeService(
      {required String payCode}) async {
    try {
      final result = await ApiClient().getResult<MerchantInfoMerchant>(
          path: MerchantApi.merchantByPayCode,
          query: <String, String>{"payCode": payCode});
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug("getMerchantByPayCodeService", error: e);
    }

    return MerchantInfoMerchant();
  }

  /// 获取企业货源分类列表
  Future<CompanyGoodsType> getMerchantSourceTypeListService(
      {required String merchantCode}) async {
    try {
      final result = await ApiClient().getResult<CompanyGoodsType>(
          path: MerchantApi.merchantSourceTypeList,
          query: <String, dynamic>{
            "storeCode": merchantCode,
            "countProduct": 0,
            "excludeEmpty": 1,
            "statuses": "[1]",
            "agency": 1,
          });
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug("getMerchantSourceTypeListService", error: e);
    }

    return CompanyGoodsType();
  }

  /// 获取企业货源列表
  Future<GoodsSourceSquareData> getMerchantSourceListService(
      {required String merchantCode,
      required int pageIndex,
      String? categoryCode}) async {
    try {
      final result = await ApiClient().getResult<GoodsSourceSquareData>(
          path: MerchantApi.merchantSourceList,
          query: <String, dynamic>{
            "storeCode": merchantCode,
            "pageIndex": pageIndex,
            "pageLimit": 10,
            "isChannel": 1,
            "statuses": "[1]",
            "categoryCode": categoryCode,
            "excludedTypeCodes": Platform.isIOS ? "[\"virtual\"]" : null,
            "hidden": Platform.isIOS ? 0 : null,
          });
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug("getMerchantSourceListService", error: e);
    }

    return GoodsSourceSquareData();
  }

  /// 获取企业智控地图数据
  Future<MerchantMapInfo> getMerchantMapDataService(
      {required String merchantCode, int? page, int? limit}) async {
    try {
      final result = await ApiClient().getResult<MerchantMapInfo>(
          path: MerchantApi.merchantMapData,
          query: <String, dynamic>{
            "merchantCode": merchantCode,
            "index": page ?? 1,
            "limit": limit ?? 1000,
          });
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug("getMerchantMapData", error: e);
    }

    return MerchantMapInfo();
  }

  /// 这个接口很多地方都有用到，但是！这里只用于获取企业的主店经纬度
  Future<List<BusinessSortResponseEntity>> getMerchantMainStoreService(
      {required String merchantCode}) async {
    try {
      final result = await ApiClient()
          .getResult<List<BusinessSortResponseEntity>>(
              path: MerchantApi.merchantMainStore,
              query: <String, dynamic>{
            "merchantCode": merchantCode,
            "type": 'chain',
          });
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug("getMerchantMainStoreService", error: e);
    }

    return [];
  }

  /// 获取企业经营范围图表数据
  Future<MerchantChartEntity> getMerchantChartDataService(
      {required String merchantCode}) async {
    try {
      final result = await ApiClient().getResult<MerchantChartEntity>(
          path: MerchantApi.merchantChartData,
          query: <String, dynamic>{
            "merchantCode": merchantCode,
          });
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug("getMerchantChartDataService", error: e);
    }

    return MerchantChartEntity();
  }

  /// 企业海报模板
  Future<List<MerchantPosterTemplateEntity>>
      getMerchantPostTemplateService() async {
    try {
      final result = await ApiClient()
          .getResult<List<MerchantPosterTemplateEntity>>(
              showLoading: true,
              path: MerchantApi.merchantPostTemplate,
              query: <String, dynamic>{
            "templateType": "merchantEvent",
          });
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug("getMerchantPostTemplateService", error: e);
    }

    return <MerchantPosterTemplateEntity>[];
  }

  /// 企业海报数据
  Future<MerchantPosterEntity> getMerchantPosterService({
    required String templateCode,
    String? merchantCode,
    List<String>? eventCodes,
    String? clerkId,
    String? showName,
    String? showPhone,
    String? onlyGoods,
  }) async {
    try {
      final data = <String, dynamic>{
        "templateCode": templateCode,
        "merchantCode": merchantCode,
        "clerkId": clerkId,
        "showName": showName,
        "showPhone": showPhone,
        "onlyGoods": onlyGoods,
      };

      String codes = "";
      for (final temp in eventCodes ?? <String>[]) {
        codes += temp + ",";
      }
      if (codes.isNotEmpty) {
        codes = codes.substring(0, codes.length - 1);
        data["eventCodes"] = codes;
      }

      final result = await ApiClient().getResult<MerchantPosterEntity>(
          path: MerchantApi.merchantPostByTemplate,
          query: data,
          showLoading: true);
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug("getMerchantPosterService", error: e);
    }

    return MerchantPosterEntity();
  }

  /// 获取企业海报商品列表
  Future<GetProductListResponseData> getMerchantShareGoodsService(
      {required String storeCode, int? index, int? limit}) async {
    try {
      final data = <String, dynamic>{
        "storeCode": storeCode,
        "limit": limit ?? 10,
        "index": index ?? 1,
      };

      final result = await ApiClient().getResult<GetProductListResponseData>(
          path: MerchantApi.merchantGoods, query: data, showLoading: true);
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug("getMerchantShareGoodsService", error: e);
    }

    return GetProductListResponseData();
  }

  /// 获取名片商城海报商品列表
  Future<GetCardMallGoodsListResponseData> getCardShopShareGoodsService(
      {required String storeCode, int? index, int? limit}) async {
    try {
      final data = <String, dynamic>{
        "storeCode": storeCode,
        "limit": limit ?? 10,
        "index": index ?? 1,
      };

      final result = await ApiClient()
          .getResult<GetCardMallGoodsListResponseData>(
              path: MerchantApi.cardShopGoods, query: data, showLoading: true);
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug("getMerchantShareGoodsService", error: e);
    }

    return GetCardMallGoodsListResponseData();
  }

  /// 商家动态在名片显示
  Future<bool> merchantNewsShowService({required String newsId}) async {
    try {
      final data = <String, dynamic>{
        "id": newsId,
      };

      final result = await ApiClient().postResult<bool>(
          path: MerchantApi.merchantNewsClerk, query: data, showLoading: true);
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug("merchantNewsShowService", error: e);
    }

    return false;
  }

  /// 商家动态取消在名片显示
  Future<bool> merchantNewsCancelService({required String newsId}) async {
    try {
      final data = <String, dynamic>{
        "id": newsId,
      };

      final result = await ApiClient().postResult<bool>(
          path: MerchantApi.merchantNewsClerkCancel,
          query: data,
          showLoading: true);
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug("merchantNewsCancelService", error: e);
    }

    return false;
  }
}
