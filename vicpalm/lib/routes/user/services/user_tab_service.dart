import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/dc/dc.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/api_constants.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/cache_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_collection_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/browse_records_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/management_sas_reponse_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/my_collection_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/overview_user_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/personal_cert.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/radar_merchant_main_store_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/settlement_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/tag_tree_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_merchant_function_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/user_statistics_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/repositories/user_repository.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

/// 工作台数据层服务
mixin UserTabService {
  /// 用户接口实例
  final _userRepository = UserRepository();

  /// 登录用户详情
  UserInfoResponseData get userInfo => _userInfo.value;
  final _userInfo = (const ApiClientResult<UserInfoResponseData>()
      .dataFromCache(cacheKey: UserCacheKeys.userInfoCacheKey) ??
      UserInfoResponseData())
      .obs;

  /// 获取雷达数据
  Future<OverviewUserResponseEntity?> getOverviewByMerchantCode(
      {String? userId, String? merchantCode}) async {
    try {
      final _result = await _userRepository.getOverview(
          merchantCode: merchantCode ?? '', userId: userId);
      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getOverviewByMerchantCode',
        error: error,
        stackTrace: stackTrace,
      );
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
    } catch (error, stackTrace) {
      Logger().debug(
        'getManagementSasByMerchantCode',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  /// 用户信息统计 获取用户的购物车/收藏夹/浏览记录/会员卡统计
  ///
  /// 参数：无
  ///
  /// 结果：
  ///
  /// * [UserStatisticsEntity] - 如果为null则返回空的实体
  ///
  Future<UserStatisticsEntity?> getUserStatisticsReq() async {
    try {
      final _result = await ApiClient().getResult<UserStatisticsEntity>(
        path: ApiProfit.getStatistics,
      );
      // 缓存
      _result.toCache(cacheKey: UserCacheKeys.userStatisticsCacheKey);
      return _result.data;
    } catch (error, stackTrace) {
      Logger().debug(
        'getUserStatisticsReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  ///个人企业功能
  /// 参数：
  ///
  /// * [userId] 类型: [String], 必填 用户id
  /// * [merchantCode] 类型: [String], 当前选择的商家code
  ///
  /// 结果：
  ///
  /// * [UserMerchantFunctionEntity] - 如果为null则返回空的实体
  Future<UserMerchantFunctionEntity?> getUserMerchantFunctionReq({
    required String userId,
    String? merchantCode,
  }) async {
    try {
      final Map<String, String> params = <String, String>{"userId":userId};
      if (merchantCode != null ) params["merchantCode"] = merchantCode;
      final _result = await ApiClient().getResult<UserMerchantFunctionEntity>(
        path: ApiProfit.personalMerchantFunction,
        query:params,
      );
      return _result.data;
    } catch (error, stackTrace) {
      Logger().debug(
        'getUserMerchantFunctionReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }

  ///获取总店商家雷达数据详情
  /// 参数：
  ///
  /// * [merchantCode] 类型: [String], 必填 用户merchantCode或者默认merchantCode
  ///
  /// 结果：
  ///
  /// * [RadarMerchantMainStoreEntity] - 如果为null则返回空的实体
  Future<RadarMerchantMainStoreEntity?> getMainStoreRadarDataReq({
    required String merchantCode,
  }) async {
    try {
      final _result = await ApiClient().getResult<RadarMerchantMainStoreEntity>(
        path: ApiProfit.merchantRadarMainStoreSas,
        query: <String, String>{
          "merchantCode": merchantCode,
        },
      );
      return _result.data;
    } catch (error, stackTrace) {
      Logger().debug(
        'getMainStoreRadarDataReq',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return null;
  }
}
