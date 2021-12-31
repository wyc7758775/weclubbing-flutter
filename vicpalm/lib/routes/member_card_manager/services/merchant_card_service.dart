import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/coupon_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/growth_and_integral.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/pre_charge.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/pre_charge_type.dart';

///  会员卡服务层
mixin MerchantCardService {
  /// 积分列表
  /// wzj 2021/12/27 10:50
  ///
  /// 参数：
  ///
  /// * [userCode] 类型: [String], 必填 用户code
  /// * [storeCode] 类型: [String], 必填 商家code
  /// * [index] 类型: [int], 选填 第几页
  /// * [limit] 类型: [int], 选填 每页多少条
  /// * [endTime] 类型: [String], 选填 结束时间 格式yyyy-mm-dd
  /// * [startTime] 类型: [String], 选填 开始时间 格式2021-02-18
  /// * [type] 类型: [String], 选填 growth:成长值，integral:积分值，不传查全部
  /// * [historySource] 类型: [json], 选填
  /// 多选：示例：["goods_pay","pre_charge","every_day_login"],
  /// 类型（goods_pay:商品支付，pre_charge:预充值,every_day_login：登录签到送积分，
  /// manual_operation:商家手动调整，lottery:抽奖）
  ///
  /// 结果：
  ///
  /// * [GrowthAndIntegral] - 如果为null则返回空的实体
  ///
  Future<GrowthAndIntegral> getIntegralList({
    required String userCode,
    required String storeCode,
    String? endTime,
    String? startTime,
    String? type,
    String? historySource,
    int? limit,
    int? index,
  }) async {
    var query = <String, dynamic>{
      "type": type,
      "index": index,
      "limit": limit ?? 20,
      "endTime": endTime,
      "userCode": userCode,
      "startTime": startTime,
      "storeCode": storeCode,
      "historySource": historySource,
      "requestType": "client"
    };
    query.removeWhere((key, dynamic value) => value == null);
    try {
      final _result = await ApiClient().getResult<GrowthAndIntegral>(
          path: MemberCardManagerApiKeys.getIntegralGrowth, query: query);
      return _result.data ?? GrowthAndIntegral();
    } on Exception catch (e) {
      Logger().debug("getIntegralList", error: e);
    }
    return GrowthAndIntegral();
  }

  /// 会员预充值列表
  /// wzj 2021/12/28 14:54
  ///
  /// 参数：
  ///
  /// * [userCode] 类型: [String], 必填 用户code
  /// * [storeCode] 类型: [String], 必填 商家code
  /// * [index] 类型: [int], 选填 第几页
  /// * [limit] 类型: [int], 选填 每页多少条
  /// * [endTime] 类型: [String], 选填 结束时间 格式yyyy-mm-dd
  /// * [startTime] 类型: [String], 选填 开始时间 格式2021-02-18
  ///
  /// 结果：
  ///
  /// * [PreCharge] - 如果为null则返回空的实体
  ///
  Future<PreCharge> getPreCharge({
    required String userCode,
    required String storeCode,
    String? endTime,
    String? startTime,
    String? types,
    int? limit,
    int? index,
  }) async {
    var query = <String, dynamic>{
      "index": index,
      "limit": limit ?? 20,
      "types": types,
      "endDate": endTime,
      "userCode": userCode,
      "startDate": startTime,
      "merchantCode": storeCode,
    };
    query.removeWhere((key, dynamic value) => value == null);
    try {
      final _result = await ApiClient().getResult<PreCharge>(
          path: MemberCardManagerApiKeys.getPreCharge, query: query);
      return _result.data ?? PreCharge();
    } on Exception catch (e) {
      Logger().debug("getPreCharge", error: e);
    }
    return PreCharge();
  }

  /// 获取会员余额变动类型
  /// wzj 2021/12/28 17:35
  ///
  /// 参数：
  ///
  /// * [rootCode] 类型: [String], 必填 根节点编号
  ///
  /// 结果：
  ///
  /// * [List<Map<String, String>>] - 如果为null则返回空的实体
  ///
  Future<List<PreChargeType>> getBalanceType() async {
    try {
      final _result = await ApiClient().getResult<List<PreChargeType>>(
          path: MemberCardManagerApiKeys.getBalanceType);
      return _result.data ?? [];
    } on Exception catch (e) {
      Logger().debug("getBalanceType", error: e);
    }
    return [];
  }

  /// 获取优惠券列表
  /// wzj 2021/12/29 15:25
  ///
  /// 参数：
  ///
  /// * [storeCode] 类型: [String], 必填 商家code
  /// * [userCode] 类型: [String], 必填 用户code
  /// * [status] 类型: [json], 必填 券状态==>
  /// 0：未生效，1：未使用，2：已使用，3：已过期，4：已失效;被禁用,示例(默认)：["0","1"]
  /// * [index] 类型: [int], 选填 第几页，默认1
  /// * [limit] 类型: [int], 选填 每页多少条，默认20
  ///
  /// 结果：
  ///  我的券
  /// * [GoodsSourceSquareData] - 如果为null则返回空的实体
  ///
  Future<CouponEntity> getMyCoupon({
    required String storeCode,
    required String userCode,
    required String status,
    int? index,
    int? limit,
  }) async {
    var query = {
      "storeCode": storeCode,
      "status": status,
      "userCode": userCode,
      "index": index ?? 1,
      "limit": limit ?? 20,
    };
    try {
      final _result = await ApiClient().getResult<CouponEntity>(
          path: MemberCardManagerApiKeys.getMyCoupon, query: query);
      return _result.data ?? CouponEntity();
    } on Exception catch (e) {
      Logger().debug("getMyCoupon", error: e);
    }
    return CouponEntity();
  }

  /// 删除券
  /// wzj 2021/12/29 15:25
  ///
  /// 参数：
  ///
  /// * [storeCode] 类型: [String], 必填 商家code
  /// * [userCode] 类型: [String], 必填 用户code
  /// * [type] 类型: [String], 必填 要删除的类型 used：删除已使用，invalid:删除已失效
  ///
  /// 结果：
  ///  我的券
  /// * [ApiClientResult] - 如果为null则返回空的实体
  ///
  Future<ApiClientResult> deleteTicket({
    required String storeCode,
    required String userCode,
    required String type,
  }) async {
    var query = {
      "storeCode": storeCode,
      "type": type,
      "userCode": userCode,
    };
    try {
      final _result = await ApiClient().getResult<dynamic>(
          path: MemberCardManagerApiKeys.deleteTicket,
          query: query,
          showLoading: true);
      return _result;
    } on Exception catch (e) {
      Logger().debug("deleteTicket", error: e);
    }
    return const ApiClientResult<dynamic>();
  }
}
