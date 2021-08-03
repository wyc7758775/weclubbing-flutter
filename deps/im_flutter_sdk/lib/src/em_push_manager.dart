import 'dart:io';

import 'package:flutter/services.dart';

import 'em_sdk_method.dart';
import 'models/em_error.dart';
import 'models/em_push_config.dart';
import 'tools/em_extension.dart';
import 'tools/em_log.dart';

/// 推送管理器类
class EMPushManager {
  /// 通道前缀
  static const _channelPrefix = 'com.easemob.im';

  /// 通道实例
  static const MethodChannel _channel =
      MethodChannel('$_channelPrefix/em_push_manager', JSONMethodCodec());

  /// 单例
  static EMPushManager? _singleton;

  /// 单例
  factory EMPushManager() {
    _singleton ??= EMPushManager._();
    return _singleton!;
  }

  /// 构造
  EMPushManager._() {
    Future<void> _emPushManagerCall(MethodCall call) async {
      EMLog.v('EMPushManager: ${call.toString()}');
    }

    _channel.setMethodCallHandler(_emPushManagerCall);
  }

  /// 从本地获取ImPushConfig
  Future<EMImPushConfig> getImPushConfig() async {
    EMLog.v('getImPushConfig');
    final _result = await _channel
        .invokeMethod<Map<String, dynamic>>(EMSDKMethod.getImPushConfig);
    EMError.hasErrorFromResult(_result);
    EMLog.v('getImPushConfig result: $_result');
    return EMImPushConfig.fromJson(
        _result?[EMSDKMethod.getImPushConfig] as Map<String, dynamic>?);
  }

  /// 从服务器获取ImPushConfig
  Future<EMImPushConfig> getImPushConfigFromServer() async {
    EMLog.v('getImPushConfigFromServer');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.getImPushConfigFromServer);
    EMLog.v('getImPushConfigFromServer result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMImPushConfig.fromJson(
        _result?[EMSDKMethod.getImPushConfigFromServer]
            as Map<String, dynamic>?);
  }

  /// 更新当前用户的[nickname],这样离线消息推送的时候可以显示用户昵称而不是id，需要登录环信服务器成功后调用才生效
  Future<bool> updatePushNickname(String nickname) async {
    final _req = <String, dynamic>{'nickname': nickname};
    EMLog.v('updatePushNickname: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.updatePushNickname, _req);
    EMLog.v('updatePushNickname result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null && _result.boolValue(EMSDKMethod.updatePushNickname);
  }

  /// 上传华为推送token, 需要确保登录成功后再调用(可以是进入home页面后)
  Future<bool> updateHMSPushToken(String token) async {
    if (Platform.isAndroid) {
      final _req = <String, dynamic>{'token': token};
      EMLog.v('updateHMSPushToken: req($_req)');
      final _result = await _channel.invokeMethod<Map<String, dynamic>>(
          EMSDKMethod.updateHMSPushToken, _req);
      EMLog.v('updateHMSPushToken result: $_result');
      EMError.hasErrorFromResult(_result);
      return _result != null &&
          _result.boolValue(EMSDKMethod.updateHMSPushToken);
    }
    return true;
  }

  /// 上传FCM推送token, 需要确保登录成功后再调用(可以是进入home页面后)
  Future<bool> updateFCMPushToken(String token) async {
    if (Platform.isAndroid) {
      final _req = <String, dynamic>{'token': token};
      EMLog.v('updateFCMPushToken: req($_req)');
      final _result = await _channel.invokeMethod<Map<String, dynamic>>(
          EMSDKMethod.updateFCMPushToken, _req);
      EMLog.v('updateFCMPushToken result: $_result');
      EMError.hasErrorFromResult(_result);
      return _result != null &&
          _result.boolValue(EMSDKMethod.updateFCMPushToken);
    }
    return true;
  }

  /// 上传iOS推送deviceToken
  Future<bool> updateAPNsDeviceToken(String token) async {
    if (Platform.isIOS) {
      final _req = <String, dynamic>{'token': token};
      EMLog.v('updateAPNsDeviceToken: req($_req)');
      final _result = await _channel.invokeMethod<Map<String, dynamic>>(
          EMSDKMethod.updateAPNsPushToken, _req);
      EMLog.v('updateAPNsDeviceToken result: $_result');
      EMError.hasErrorFromResult(_result);
      return true;
    }
    return true;
  }
}
