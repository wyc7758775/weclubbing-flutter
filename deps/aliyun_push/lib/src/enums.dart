// ignore_for_file: constant_identifier_names

///// 标签
/// 目标类型可选值：
/// 1：本设备
/// 2：本设备绑定的账号
/// 3：别名
/// 目标类型可选值（SDK版本V2.3.5及以上版本）：
/// CloudPushService.DEVICE_TARGET：本设备
/// CloudPushService.ACCOUNT_TARGET：本账号
/// CloudPushService.ALIAS_TARGET：别名
enum AliyunPushTarget {
  /// 本设备
  DEVICE_TARGET,

  /// 本账号
  ACCOUNT_TARGET,

  /// 别名
  ALIAS_TARGET
}
