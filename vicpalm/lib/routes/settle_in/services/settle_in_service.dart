import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/dc/dc.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/constants/urls.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_item.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_services_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/merchant_edit_request.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/settle_merchant_info_audit_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/step_pay_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/api_keys.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 数据层服务
mixin SettleInService {
  /// app控制器
  final _appController = Get.find<AppController>();

  /// 获取资费列表
  /// wzj 2021/11/9 19:15
  ///
  /// 参数：
  ///
  /// 结果：
  ///
  /// * [List] - 如果为null则返回空的实体
  ///
  Future<List<FeeItem>> getFeeList() async {
    try {
      final result = await ApiClient().getResult<List<FeeItem>>(
          path: SettleInApi.feeList, showLoading: true);
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(
        'getFeeList',
        error: e,
      );
    }
    return [];
  }

  /// 获取资费详情
  /// ly 2021/16/9 19:15
  ///
  /// 参数：
  ///
  /// 结果：
  ///
  /// *
  ///
  Future<FeePayInfoEntity> getFeePayInfo(
    String merchantType,
    String promoterCode,
    String ticketCode,
    List<FeePayServicesEntity> services,
  ) async {
    final Map<String, dynamic> params = <String, dynamic>{};
    params["merchantType"] = merchantType;
    params["promoterCode"] = promoterCode;
    params["ticketCode"] = ticketCode;
    params["services"] = const JsonEncoder().convert(services);
    final feeInfo = FeePayInfoEntity();
    try {
      final result = await ApiClient().getResult<FeePayInfoEntity>(
        path: SettleInApi.feeInfo,
        query: params,
      );
      if (result.data != null && result.data!.xList != null) {
        if (result.resultCode ==
            "biz.user.merchant.pay.batch.checkin.fee.info.error") {
          DSToast.show(text: result.message);
        }
        return result.data!;
      } else {
        DSToast.show(text: result.message);
      }
    } catch (e) {
      Logger().debug(
        'getFeeList',
        error: e,
      );
    }
    return feeInfo;
  }

  ///获取企业编辑状态
  Future<SettleMerchantInfoAuditEntity> getInfoAuditEvent() async {
    try {
      final result = await ApiClient().getResult<SettleMerchantInfoAuditEntity>(
          path: SettleInApi.infoAudit, showLoading: true);
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(
        'getInfoAuditEvent',
        error: e,
      );
    }
    return SettleMerchantInfoAuditEntity();
  }

  ///获取企业编辑状态
  Future<bool> merchantEditData(Map<String, dynamic> request) async {
    try {
      final result = await ApiClient().postResult<dynamic>(
          query: request,
          path: SettleInApi.merchantEditData,
          showLoading: true);
      if (result.result) {
        return true;
      }
    } catch (e) {
      Logger().debug(
        'merchantEditData',
        error: e,
      );
    }
    return false;
  }

  ///获取分布支付信息
  Future<StepPayInfoEntity> merchantPayStepInfo() async {
    try {
      final result = await ApiClient().getResult<StepPayInfoEntity>(
          path: SettleInApi.batchStepInfo, showLoading: true);
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(
        'getInfoAuditEvent',
        error: e,
      );
    }
    return StepPayInfoEntity();
  }

  ///取消支付
  Future<bool> canCelPayStepInfo() async {
    try {
      final result = await ApiClient().postResult<dynamic>(
          path: SettleInApi.batchCancel, showLoading: true);
      if (result.result) {
        return true;
      }
    } catch (e) {
      Logger().debug(
        'getInfoAuditEvent',
        error: e,
      );
    }
    return false;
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
        query: <String, dynamic>{
          'captcha': _decryptedSecret,
        },
      );
      // 有效判断, 成功与否 data 为空，所以这里使用 success
      if (!_result2.success) {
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
}
