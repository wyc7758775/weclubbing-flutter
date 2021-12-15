import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_can_services_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_renew_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_services_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/pay_service_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/resident_function_filter_entity.dart';

///
mixin UpgradeRenewService {
  /// 获取续费资费列表
  /// ly 2021/11/29 19:15
  ///
  /// 参数：
  ///
  /// 结果：
  ///
  /// * [List] - 如果为null则返回空的实体
  ///
  Future<List<FeePayRenewEntity>> getFeeRenewList() async {
    try {
      final result = await ApiClient().getResult<List<FeePayRenewEntity>>(
          path: SettleInApi.renewFeeList, showLoading: true);
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(
        'getFeeRenewList',
        error: e,
      );
    }
    return [];
  }

  ///获取已经购买的增值服务
  Future<List<PayServiceInfoEntity>> getPayServiceInfoList(
      String merchantCode) async {
    try {
      final Map<String, dynamic> params = <String, dynamic>{};
      params["merchantCode"] = merchantCode;
      final result = await ApiClient().getResult<List<PayServiceInfoEntity>>(
          path: SettleInApi.listMerchant, query: params);
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(
        'getPayServiceInfoList',
        error: e,
      );
    }
    return [];
  }

  ///可以购买的服务
  Future<List<FeePayCanServicesEntity>> getCanPayServiceInfoList(
      String merchantType, String type) async {
    try {
      final Map<String, dynamic> params = <String, dynamic>{};
      params["merchantType"] = merchantType;
      params["type"] = type;
      final result = await ApiClient().getResult<List<FeePayCanServicesEntity>>(
          path: SettleInApi.serviceList, query: params);
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(
        'getCanPayServiceInfoList',
        error: e,
      );
    }
    return [];
  }

  ///对应企业类型功能列表
  Future<ResidentFunctionFilterEntity> getResidentFilterInfo(
      String merchantType) async {
    try {
      final Map<String, dynamic> params = <String, dynamic>{};
      params["merchantType"] = merchantType;
      params["index"] = 1;
      params["limit"] = 100;
      final result = await ApiClient().getResult<ResidentFunctionFilterEntity>(
          path: SettleInApi.residentFilterInfo, query: params);
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(
        'getPayServiceInfoList',
        error: e,
      );
    }
    return ResidentFunctionFilterEntity();
  }

  ///获取资费列表
  Future<FeePayInfoEntity> getRenewUpgradeInfo(
      String merchantType,
      String promoterCode,
      String ticketCode,
      List<FeePayServicesEntity> services) async {
    try {
      final Map<String, dynamic> params = <String, dynamic>{};
      params["merchantType"] = merchantType;
      params["promoterCode"] = promoterCode;
      params["ticketCode"] = ticketCode;
      params["services"] = const JsonEncoder().convert(services);
      final result = await ApiClient().getResult<FeePayInfoEntity>(
          path: SettleInApi.renewFeeInfo, query: params);
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(
        'getRenewUpgradeInfo',
        error: e,
      );
    }
    return FeePayInfoEntity();
  }

  ///获取支付步骤
  // Future<List<FeePayRenewEntity>> getFeeRenewList() async {
  //   try {
  //     final result = await ApiClient()
  //         .getResult<List<FeePayRenewEntity>>(path: SettleInApi.renewFeeList);
  //     if (result.data != null) {
  //       return result.data!;
  //     }
  //   } catch (e) {
  //     Logger().debug(
  //       'getFeeRenewList',
  //       error: e,
  //     );
  //   }
  //   return [];
  // }
}
