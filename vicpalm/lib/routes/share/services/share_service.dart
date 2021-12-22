import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/my_card_api.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/daily_poster/wechat_appId_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/constants/api_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/promote_api.dart';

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

  /// 保存请求参数, 参数随便添加
  ///
  /// * [userId] 类型: [String], 必填, 接收用户ID
  /// * [scene] 类型: [String], 必填, 场景
  /// * [page] 类型: [String], 必填, 页面
  ///
  /// * [appId] 类型: [String], 选填, appId
  /// * [size] 类型: [String], 选填, 尺寸
  ///
  /// * [loading] 类型: [bool], 选填, 是否显示loading
  Future<String?> getWxmlQrcodeMap({
    required String userId,
    required String scene,
    required String page,
    required String merchantCode,
    String? appId,
    String? size,
    bool? loading,
  }) async {
    try {
      final _result = await ApiClient().getResult<String>(
        path: PromoteApi.getWxmlQrcodeMapUrl,
        showLoading: loading ?? false,
        query: <String, dynamic>{
          "userId": userId,
          "scene": scene,
          "page": page,
          "appId": appId,
          "merchantCode": merchantCode,
          "size": size,
        },
      );

      if (_result.isDataValid) {
        return _result.data;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getWxmlQrcodeMap',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }
}
