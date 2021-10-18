import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/merchant_api.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/branch_show_data.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_goods_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/service_list.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/repositories/company_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

/// 数据层服务
mixin CompanyService {
  final _companyRepository = CompanyRepository();

  final _userController = UserController();

  final _companyMap = <String, CompanyInfo>{}.obs;

  /// 获取商品池
  Map<String, CompanyInfo> get companyMap => _companyMap;

  /// 获取商品信息
  Future<CompanyInfo> getCompanyInfoFromRemote(String merchantCode) async {
    CompanyInfo _resultData = CompanyInfo();

    try {
      final _companyResult =
          await _companyRepository.getCompanyInfo(merchantCode);

      if (_companyResult.data != null && _companyResult.result) {
        _resultData = _companyResult.data!;

        // final results = Future.value([
        //   _companyRepository.getCompanyConfig(merchantCode),
        //   _companyRepository.getCompanyStatus(merchantCode),
        //   _companyRepository.getCompanyNewsTypeList(merchantCode),
        //   _companyRepository.getCompanyGoodsTypeList(merchantCode),
        //   _companyRepository.countByMerchantCode(merchantCode),
        // ]);

        await Future.wait<dynamic>([
          _companyRepository.getCompanyConfig(merchantCode),
          _companyRepository.getCompanyStatus(merchantCode),
          _companyRepository.getCompanyNewsTypeList(merchantCode, 1),
          _companyRepository.getCompanyGoodsTypeList(merchantCode),
          _companyRepository.countByMerchantCode(merchantCode),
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
            _resultData.companyNewsTypes.insert(0, all);
          }

          if (_companyGoodsType.isDataValid) {
            _resultData.companyGoodsType = _companyGoodsType.data!;
            final CompanyGoodsTypeList all = CompanyGoodsTypeList();
            all.name = "全部商品";
            _resultData.companyGoodsType.typeList.insert(0, all);
          }

          if (_tempMap.isDataValid) {
            final Map<String, int> temp = Map<String, int>.from(_tempMap.data!);
            _resultData.merchant!.followCount = temp["count"];
          }
        });

        // final _companyConfig =
        //     await _companyRepository.getCompanyConfig(merchantCode);
        // // final ApiClientResult<List<CompanyInfoConfig>> _companyConfig = results[0];
        //
        // if (_companyConfig.isDataValid) {
        //   _resultData.companyInfoConfig = _companyConfig.data!;
        // }
        //
        // final _companyStatus =
        //     await _companyRepository.getCompanyStatus(merchantCode);
        //
        // if (_companyStatus.isDataValid) {
        //   _resultData.companyStatus = _companyStatus.data!;
        // }
        //
        // final _companyNewsType =
        //     await _companyRepository.getCompanyNewsTypeList(merchantCode, 1);
        // if (_companyNewsType.isDataValid) {
        //   _resultData.companyNewsTypes = _companyNewsType.data!;
        //   final CompanyNewsType all = CompanyNewsType();
        //   all.typeName = "全部";
        //   _resultData.companyNewsTypes.insert(0, all);
        // }
        //
        // final _companyGoodsType =
        //     await _companyRepository.getCompanyGoodsTypeList(merchantCode);
        // if (_companyGoodsType.isDataValid) {
        //   _resultData.companyGoodsType = _companyGoodsType.data!;
        //   final CompanyGoodsTypeList all = CompanyGoodsTypeList();
        //   all.name = "全部商品";
        //   _resultData.companyGoodsType.typeList.insert(0, all);
        // }
        //
        // final _tempMap =
        //     await _companyRepository.countByMerchantCode(merchantCode);
        // if (_tempMap.isDataValid) {
        //   final Map<String, int> temp = Map<String, int>.from(_tempMap.data!);
        //   _resultData.merchant!.followCount = temp["count"];
        // }

        // final _tampMap = await HttpControl.getInstance().get<Map>("/remote/biz/usermerchantrel/countByMerchantCode",data: {"merchantCode":merchantCode});
        // _resultData.merchant!.followCount = _tampMap == null ? 0 : _tampMap["count"] as int;

      }

      // _companyMap.assign(merchantCode, _resultData);
      _companyMap[merchantCode] = _resultData;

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
      return MMKVStorage().setString(
        CompanyCacheKeys.companyInfoCacheKey,
        _companyMap.toJson().toString(),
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

        temp.keys.map((String key) {
          final CompanyInfo company =
              CompanyInfo().fromJson(temp[key] as Map<String, dynamic>);

          _companyMap[key] = company;
        });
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

  /// 访问企业
  Future<void> merchantHot(String merchantCode) async {
    try {
      await _companyRepository.merchantHot(merchantCode);
    } catch (error, stackTrace) {
      Logger().debug(
        'merchantHot',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// 获取商品列表
  Future<CompanyGoods> getCompanyGoods(String merchantCode, int page) async {
    CompanyGoods _goods = CompanyGoods();
    try {
      final _result =
          await _companyRepository.getCompanyGoodsList(merchantCode, page);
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
  Future<CompanyNews> getCompanyNews(String merchantCode, int page) async {
    CompanyNews _news = CompanyNews();
    try {
      final _result = await _companyRepository.getCompanyNewsList(
          merchantCode, page, 100, true, true, "merchant");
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
  Future<Map> getMerchantStatus(String merchantCode) async {
    Map res = <String, dynamic>{};
    try {
      final _result = await _companyRepository.merchantStatus(merchantCode);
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
  Future<CompanyNewsList?> getNewsInfo({required String id}) async {
    try {
      final _result = await ApiClient().getResult<CompanyNewsList>(
          path: MerchantApi.newInfo, query: <String, String>{'newsId': id});
      if (_result.result && _result.data != null) {
        return _result.data!;
      }
    } on Exception catch (e) {
      Logger().debug('getNewsInfo', error: e);
    }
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
        'merchantCode': merchantCode,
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
            query: <String, String>{
              'merchantCode': merchantCode,
              'userCode': _userController.userInfo.code!
            });
        return _result;
      } on Exception catch (e) {
        Logger().debug('signInCheckStatus', error: e);
      }
    }
  }
}
