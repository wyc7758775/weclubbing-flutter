import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/my_card_api.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/daily_poster/wechat_appId_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/constants/api_keys.dart';

/// 数据层服务
mixin ShareService {
  ///
  Future<String> getBatchId(Map<String, dynamic> params) async {
    try {
      final result = await ApiClient().postResult<String>(
          path: ShareApi.getBatchId, query: params, showLoading: true);
      if (result.data != null) {
        return result.data!;
      }
    } catch (e) {
      Logger().debug(
        'getBatchId',
        error: e,
      );
    }
    return "";
  }

  /// 获取当前企业的小程序的AppId
  /// @key: 'merchantCode' 类型
  /// @value: 更新上面类型，填写code
  /// @type: 'wxml'
  Future<WechatAppIdEntity?> getWechatAppId({
    required String key,
    required String value,
    required String type,
  }) async {
    try {
      final _result = await ApiClient().getResult<WechatAppIdEntity>(
        path: MyCardApi.getWechatAppId,
        query: <String, String>{
          "key": key,
          "value": value,
          "type": type,
        },
      );

      if (_result.data != null) {
        return _result.data!;
      }
    } catch (error) {
      Logger().debug(
        'getWechatAppId',
        error: error,
      );
    }
  }
}
