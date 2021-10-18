import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_goods_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/repositories/company_repository.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

/// 数据层服务
mixin CompanyService {
  final _companyRepository = CompanyRepository();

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
}
