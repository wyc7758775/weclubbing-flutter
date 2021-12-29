import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/constants/urls.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_can_services_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_renew_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_services_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/pay_service_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/resident_function_filter_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/api_keys.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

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
  ///
  /// app控制器
  final _appController = Get.find<AppController>();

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

  ///企业注销
  Future<bool> cancelMerchant() async {
    final _url =
        '${Urls.apiUrl}/remote/biz/user/merchant/checkout/captcha/client';

    try {
      final _rsaEncryptedSalt16 = await _appController.rsaEncryptedSalt16Async;
      if (_rsaEncryptedSalt16 == null) {
        return false;
      }
      // 加密
      final _encryptedUrl = _appController.salt16EncryptorEncrypt(_url);
      // 获取手机验证码秘钥
      final _result = await ApiClient().postResult<String>(
        path: SignApiKeys.getCaptchaSecret,
        query: <String, dynamic>{
          'url': _encryptedUrl,
          'key': _rsaEncryptedSalt16,
        },
      );
      // 有效判断
      if (!_result.isDataValid) {
        return false;
      }
      // 解密
      final _secret = _result.data!;
      final _decryptedSecret = _appController.salt16EncryptorDecrypt(_secret);
      // 取消入驻
      final _result2 = await ApiClient().postResult<String>(
        path: SettleInApi.cancelMerchant,
        showLoading: true,
        query: <String, dynamic>{
          'captcha': _decryptedSecret,
        },
      );
      // 有效判断, 成功与否 data 为空，所以这里使用 success
      if (_result2.result) {
        return true;
      }
      return false;
    } catch (error, stackTrace) {
      Logger().debug(
        'cancelMerchant',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  ///企业注销
  Future<bool> cancelConfirm(String captcha) async {
    try {
      // 取消入驻
      final _result2 = await ApiClient().postResult<String>(
        path: SettleInApi.cancelConfirm,
        showLoading: true,
        query: <String, dynamic>{
          'captcha': captcha,
        },
      );
      // 有效判断, 成功与否 data 为空，所以这里使用 success
      if (_result2.result) {
        return true;
      }
      return false;
    } catch (error, stackTrace) {
      Logger().debug(
        'cancelConfirm',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }
}
