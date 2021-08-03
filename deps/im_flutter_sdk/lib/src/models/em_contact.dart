import 'package:flutter/foundation.dart';

import 'em_user_info.dart';

/// 好友类
@immutable
class EMContact {
  /// 构造
  const EMContact({this.userInfo, this.markName});

  /// 序列化为 [EMContact]
  factory EMContact.fromJson(Map<String, dynamic>? map) {
    if (map == null) return const EMContact();
    return EMContact(userInfo: EMUserInfo.fromJson(map));
  }

  /// 序列化为 [Map]
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['data'] = userInfo?.toJson();
    return data;
  }

  /// 用户属性
  final EMUserInfo? userInfo;

  /// 备注名称
  final String? markName;

  /// 备注名称
  String? getMarkName() => markName ?? userInfo?.nickName ?? userInfo?.userId;
}
