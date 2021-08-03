import 'package:flutter/foundation.dart';

/// 设备属性
@immutable
class EMDeviceInfo {
  ///
  const EMDeviceInfo({
    this.resource,
    this.deviceUUID,
    this.deviceName,
  });

  /// 设备资源描述
  final String? resource;

  /// 设备的UUID
  final String? deviceUUID;

  /// 设备名称
  final String? deviceName;

  /// 序列化为 [EMDeviceInfo]
  factory EMDeviceInfo.fromJson(Map<String, dynamic>? map) {
    if (map == null) {
      return const EMDeviceInfo();
    }
    return EMDeviceInfo(
      resource: map['resource'] as String?,
      deviceUUID: map['deviceUUID'] as String?,
      deviceName: map['deviceName'] as String?,
    );
  }

  /// 序列化为 [Map]
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['resource'] = resource;
    data['deviceUUID'] = deviceUUID;
    data['deviceName'] = deviceName;
    return data;
  }

  /// 打印
  void debugLog() => debugPrint('EMDeviceInfo: ${toString()}');

  @override
  String toString() => toJson().toString();
}
