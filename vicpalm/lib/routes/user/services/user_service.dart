import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/dc/dc.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/http_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_collection_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/browse_records_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/management_sas_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/my_collection_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/overview_user_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/personal_cert.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/settlement_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/tag_tree_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/repositories/user_repository.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

/// 数据层服务
mixin UserService {
  /// 用户接口实例
  final _userRepository = UserRepository();

  /// 登录用户详情
  UserInfoResponseData get userInfo => _userInfo.value;
  final _userInfo = (const ApiClientResult<UserInfoResponseData>()
              .dataFromCache(cacheKey: UserCacheKeys.userInfoCacheKey) ??
          UserInfoResponseData())
      .obs;

  /// 登录用户企业详情
  MerchantInfoResponseData get merchantInfo => _merchantInfo.value;
  final _merchantInfo = (const ApiClientResult<MerchantInfoResponseData>()
              .dataFromCache(cacheKey: UserCacheKeys.userInfoCacheKey) ??
          MerchantInfoResponseData())
      .obs;

  /// 获取登录用户信息
  Future<void> getUserInfoService() async {
    if (userInfo.id != null) {
      // 从服务器获取最新登录用户信息
      getUserInfoByIdService(userInfo.id!);
    }
  }

  /// 获取登录用户信息
  Future<DC<UserInfoResponseData>> getUserInfoByIdService(String userId) async {
    ApiClientResult<UserInfoResponseData>? _result;
    try {
      // 请求
      _result = await _userRepository.getUserInfo(userId);
      // 有效判断
      if (_result.isDataValid && _result.data!.id != null) {
        // 更新
        _userInfo(_result.data);
        // 缓存
        _result.toCache(cacheKey: UserCacheKeys.userInfoCacheKey);
        // 获取企业数据
        getMerchantInfo();
        return DC.data(
          data: _result.data!,
          code: _result.resultCode,
          message: _result.message,
        );
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getUserInfoById',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return DC.error(code: _result?.resultCode, message: _result?.message);
  }

  /// 删除缓存登录用户信息
  void deleteCachedUserInfo() {
    _userInfo(UserInfoResponseData());
    UserCacheKeys.userInfoCacheKey.cacheKeyRemoveCache;
  }

  /// 获取登录用户企业信息
  Future<bool> getMerchantInfo() async {
    // 请求企业信息
    try {
      // 请求
      final _data = await _userRepository.getMerchantInfo();
      // 有效判断
      if (_data.isDataValid && _data.data!.id != null) {
        // 更新
        _merchantInfo(_data.data);
        // 缓存
        _data.toCache(cacheKey: UserCacheKeys.merchantInfoCacheKey);
        return true;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getMerchantInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }
    // 删除当前缓存的企业信息
    deleteCachedMerchantInfo();
    return false;
  }

  /// 删除缓存登录用户信息
  void deleteCachedMerchantInfo() {
    _merchantInfo(MerchantInfoResponseData());
    UserCacheKeys.merchantInfoCacheKey.cacheKeyRemoveCache;
  }

  ///我的收藏
  //type不传查全部 企业：company，商品：event,资讯：article，动态：news
  Future<MyCollectionResponseEntity> getCollection([
    String? type,
    String? keyword,
    int? pageIndex,
    String? pageLimit,
  ]) async {
    MyCollectionResponseEntity entity = MyCollectionResponseEntity();
    try {
      // final _result = await _userRepository.getMyCollection(
      //     type, keyword, pageIndex.toString(), pageLimit);
      var parameters = <String, dynamic>{
        'type': type,
        'keyword': keyword,
        'pageIndex': pageIndex,
        'pageLimit': pageLimit
      };
      parameters.removeWhere((key, dynamic value) => value == null);
      final _result = await ApiClient().getResult<MyCollectionResponseEntity>(
          path: ApiProfit.userCollect, query: parameters);
      _result.result && _result.data != null ? entity = _result.data! : null;
    } catch (e) {
      e.printError();
    }
    return entity;
  }

  /// 添加收藏
  Future<bool> addCollection(
    String contentCode,
    CollectionType type,
  ) async {
    bool result = false;
    try {
      final _result = await _userRepository.addCollection(
        contentCode: contentCode,
        type: type == CollectionType.news
            ? "news"
            : type == CollectionType.event
                ? "event"
                : type == CollectionType.company
                    ? "company"
                    : type == CollectionType.article
                        ? "article"
                        : "",
      );
      result = _result.result;
    } catch (error, stackTrace) {
      Logger().debug(
        'addCollection',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return result;
  }

  /// 取消收藏
  Future<bool> cancelCollection(String contentCode, CollectionType type) async {
    bool result = false;
    String t = "";
    switch (type) {
      case CollectionType.news:
        t = "news";
        break;
      case CollectionType.event:
        t = "event";
        break;
      case CollectionType.company:
        t = "company";
        break;
      case CollectionType.article:
        t = "article";
        break;
    }

    if (userInfo.id != null) {
      try {
        final _result = await _userRepository.cancelCollection(
          contentCode,
          t,
          userInfo.id!,
        );

        result = _result.result;
      } catch (error, stackTrace) {
        Logger().debug(
          'cancelCollection',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }

    return result;
  }

  ///获取标签树
  /// wzj 2021/9/29 11:34
  ///
  /// 参数：
  ///
  /// * [rootCode] 类型: [String], 必填 根节点编号
  /// 所有类型都显示：'merchant' 标杆商家：'benchmarkingMerchant'
  /// 货源广场：'productMerchant' mainStoreCode=总店编码
  /// 企业招聘：'recruitMerchantTree' 合伙人招聘：'staffingMerchant'
  /// 浏览记录： 'productBrowsingHistory'
  ///
  /// 结果：
  ///
  /// * [GoodsSourceSquareData] - 如果为null则返回空的实体
  ///

  Future<TagTreeEntity> getTag(String rootCode) async {
    late TagTreeEntity data;
    try {
      if (userInfo.id != null) {
        final param = <String, dynamic>{
          'rootCode': rootCode,
          'userId': userInfo.id!
        };
        final _result = await HttpControl().get<TagTreeEntity>(
          ApiProfit.tagTree,
          data: param,
        );
        data = _result ?? TagTreeEntity();
      } else {
        Logger().debug("getTag 用户id为空");
      }
    } catch (e) {
      e.printInfo();
    }
    return data;
  }

  ///获取用户浏览记录
  Future<BrowseRecordsResponseEntity> getUserBrowseRecord(
      String catalog, String pageIndex) async {
    BrowseRecordsResponseEntity browse = BrowseRecordsResponseEntity();
    try {
      if (userInfo.id != null) {
        final _result = await ApiClient()
            .getResult<BrowseRecordsResponseEntity>(
                path: "/order/browsrecord/getBrowseRecordLists",
                query: <String, String>{
              "userId": userInfo.id!,
              "catalog": catalog,
              "pageIndex": pageIndex,
              "pageLimit": '10'
            });

        if (_result.data != null) {
          browse = _result.data!;
        } else {
          browse = BrowseRecordsResponseEntity();
        }
      }
    } catch (e) {
      e.printInfo();
    }
    return browse;
  }

  ///清除用户浏览记录
  Future<bool> clearUserBrowseRecord() async {
    try {
      if (userInfo.id != null) {
        final _result = await _userRepository.clearBrowRecord(
            recordType: '0', userId: userInfo.id!);
        if (_result.result) {
          return true;
        }
      }
    } catch (e) {
      e.printError();
    }
    return false;
  }

  /// 获取雷达数据
  Future<OverviewUserResponseEntity?> getOverviewByMerchantCode(
      {String? userId}) async {
    try {
      final _result = await _userRepository.getOverview(
          merchantCode: userInfo.merchantCode ?? '', userId: userId);
      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (e) {
      e.printError();
    }
    return null;
  }

  /// 获取人员管理数据
  Future<ManagementSasReponseEntity?> getManagementSasByMerchantCode(
      {required String userId,
      String type = 'merchant',
      required String merchantCode}) async {
    try {
      final _result = await _userRepository.getManagementSas(
          merchantCode: merchantCode, userId: userInfo.id ?? '', type: type);
      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (e) {
      e.printError();
    }
    return null;
  }

  ///  获取用户结算金额
  Future<SettlementEntity> getSettlementSum() async {
    SettlementEntity settlementEntity = SettlementEntity();
    // try {
    //   final _result = await _userRepository.getSettlementSum();
    //   if (_result.result && _result.data != null) {
    //     settlementEntity = _result.data!;
    //   }
    // } catch (e) {
    //   Logger().debug(e);
    // }

    // final _result =
    //     await HttpControl().get<SettlementEntity>(ApiConstants.settlementSum);
    // if (_result != null) {
    //   settlementEntity = _result;
    // }

    final _result = await HttpControl().get<SettlementEntity>(
        ApiProfit.settlementSum,
        data: {"type": "idCard"});
    if (_result != null) {
      settlementEntity = _result;
    }

    return settlementEntity;
  }

  ///  获取用户认证状态
  Future<PersonalCert?> getUserCert() async {
    PersonalCert personalCert = PersonalCert();
    try {
      final _result = await ApiClient().getResult<PersonalCert>(
          path: ApiProfit.userCert, query: <String, String>{"type": "idCard"});
      if (_result.result && _result.data != null) {
        personalCert = _result.data!;
      }
    } catch (e) {
      Logger().debug(e);
    }

    /*
    final _result = await HttpControl()
        .get<PersonalCert>(ApiProfit.userCert, data: {"type": "idCard"});
    if (_result != null) {
      personalCert = _result;
    }

     */

    return personalCert;
  }

  /// 上传认证信息 saveCert
  Future<ApiClientResult> saveCert({
    required String name,
    required String url,
    required List<String> urls,
    String? validST,
    String? validET,
  }) async {
    ApiClientResult result = const ApiClientResult<dynamic>();

    final map = {
      'name': name,
      'url': url,
      'urls': json.encode(urls),
      'validST': validST,
      'validET': validET,
    };
    final idCard = json.encode(map);
    try {
      final _result =
          await _userRepository.saveCert(items: 'idCard', idCard: idCard);
      result = _result;
    } catch (e) {
      Logger().debug("上传认证信息 saveCert", error: e);
    }
    return result;
  }
}
