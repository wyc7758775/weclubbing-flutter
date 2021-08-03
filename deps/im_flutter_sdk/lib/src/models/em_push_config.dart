// ignore_for_file: constant_identifier_names
// ignore_for_file: avoid_positional_boolean_parameters
// ignore_for_file: parameter_assignments

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../em_sdk_method.dart';
import '../tools/em_extension.dart';
import '../tools/em_log.dart';
import 'em_error.dart';
import 'em_group.dart';

/// 推送展示样式
enum EMImPushStyle {
  /// 展示简单消息
  Simple,

  /// 展示消息内容
  Summary,
}

/// 推动设置
@immutable
class EMImPushConfig {
  /// 免打扰群组
  static final List<String> noDisturbGroups = [];

  /// 是否免打扰
  static bool noDisturb = false;

  /// 免打扰结束时间
  static int? noDisturbEndHour;

  /// 免打扰开始时间
  static int? noDisturbStartHour;

  /// 推动展示样式
  static EMImPushStyle pushStyle = EMImPushStyle.Summary;

  /// 单例
  static EMImPushConfig? _singleton;

  /// 单例
  factory EMImPushConfig() {
    _singleton ??= const EMImPushConfig._();
    return _singleton!;
  }

  /// 构造
  const EMImPushConfig._();

  /// 序列化为 [EMImPushConfig]
  factory EMImPushConfig.fromJson(Map<String, dynamic>? map) {
    EMImPushConfig.noDisturb = (map?['noDisturb'] ?? false) as bool;
    EMImPushConfig.noDisturbEndHour = map?['noDisturbEndHour'] as int?;
    EMImPushConfig.noDisturbStartHour = map?['noDisturbStartHour'] as int?;
    EMImPushConfig.pushStyle = (map?['pushStyle'] ?? false) as bool
        ? EMImPushStyle.Simple
        : EMImPushStyle.Summary;
    return EMImPushConfig();
  }

  ///
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['noDisturb'] = EMImPushConfig.noDisturb;
    data['noDisturbEndHour'] = EMImPushConfig.noDisturbEndHour;
    data['noDisturbStartHour'] = EMImPushConfig.noDisturbStartHour;
    data['pushStyle'] = pushStyle == EMImPushStyle.Simple;
    return data;
  }
}

/// 扩展推送设置
extension EMPushConfigExtension on EMImPushConfig {
  /// 通道实例
  static const MethodChannel _channel =
      MethodChannel('com.easemob.im/em_push_manager', JSONMethodCodec());

  /// 设置是否免打扰[isNoDisturb], [startTime], [endTime]
  Future<bool> setNoDisturb(
    bool isNoDisturb, [
    int startTime = 0,
    int endTime = 24,
  ]) async {
    if (startTime < 0) startTime = 0;
    if (endTime > 24) endTime = 24;
    final req = <String, dynamic>{
      'noDisturb': isNoDisturb,
      'startTime': startTime,
      'endTime': endTime
    };
    final result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.imPushNoDisturb, req);
    EMError.hasErrorFromResult(result);
    final success = result?.boolValue(EMSDKMethod.imPushNoDisturb) ?? false;
    if (success) {
      EMImPushConfig.noDisturb = isNoDisturb;
      EMImPushConfig.noDisturbStartHour = startTime;
      EMImPushConfig.noDisturbEndHour = endTime;
    }
    return success;
  }

  /// 设置消息推送显示样式[pushStyle]
  Future<bool> setPushStyle(EMImPushStyle pushStyle) async {
    EMLog.v('setPushStyle: $pushStyle');
    final req = <String, dynamic>{
      'pushStyle': pushStyle == EMImPushStyle.Simple ? 0 : 1
    };
    final result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.updateImPushStyle, req);
    EMError.hasErrorFromResult(result);
    final success = result?.boolValue(EMSDKMethod.updateImPushStyle) ?? false;
    if (success) {
      pushStyle = pushStyle;
    }
    return success;
  }

  /// 通过群id[groupId]设置群组是否免打扰[isNoDisturb]
  Future<EMGroup?> setGroupToDisturb(
    String groupId,
    bool isNoDisturb,
  ) async {
    final req = <String, dynamic>{
      'noDisturb': isNoDisturb,
      'group_id': groupId
    };
    EMLog.v('setGroupToDisturb: $req');
    final result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.updateGroupPushService, req);
    EMError.hasErrorFromResult(result);
    EMGroup? group;
    if (result != null && result[EMSDKMethod.updateGroupPushService] != null) {
      group = EMGroup.fromJson(
          result[EMSDKMethod.updateGroupPushService] as Map<String, dynamic>);
      if (group.groupId != null) {
        EMImPushConfig.noDisturbGroups.removeWhere((e) => e == group!.groupId);
        if (isNoDisturb) {
          EMImPushConfig.noDisturbGroups.add(group.groupId!);
        }
      }
    }
    return group;
  }

  /// 获取免打扰群组列表
  Future<List<String>> noDisturbGroupsFromServer() async {
    final result = await _channel
        .invokeMethod<Map<String, dynamic>>(EMSDKMethod.getNoDisturbGroups);
    EMError.hasErrorFromResult(result);
    if (result != null && result[EMSDKMethod.getNoDisturbGroups] != null) {
      EMImPushConfig.noDisturbGroups.clear();
      EMImPushConfig.noDisturbGroups.addAll(
          (result[EMSDKMethod.getNoDisturbGroups] as List).cast<String>());
    }
    return EMImPushConfig.noDisturbGroups;
  }
}
