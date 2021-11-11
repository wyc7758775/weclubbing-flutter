// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';

/// 用户属性类型
enum EMUserInfoType {
  /// 昵称
  EMUserInfoTypeNickName,

  /// 头像
  EMUserInfoTypeAvatarURL,

  /// 手机
  EMUserInfoTypePhoneNumber,

  /// 邮箱
  EMUserInfoTypeEmail,

  /// 性别
  EMUserInfoTypeGender,

  /// 签名
  EMUserInfoTypeSignature,

  /// 生日
  EMUserInfoTypeBirth,

  /// 扩展
  EMUserInfoTypeExt,
}

/// 用户属性
@immutable
class EMUserInfo {
  /// 构造
  const EMUserInfo({
    this.userId,
    this.nickName,
    this.avatarUrl,
    this.email,
    this.phoneNumber,
    this.gender = 0,
    this.signature,
    this.birth,
    this.ext,
    this.expireTime = 0,
    this.selected = false,
  });

  /// 用户环信Id
  final String? userId;

  /// 用户昵称，建议最大64字节
  final String? nickName;

  /// 用户头像地址，建议最大256字节
  final String? avatarUrl;

  /// 用户邮箱地址，建议最大64字节
  final String? email;

  /// 用户联系方式，建议最大32字节
  final String? phoneNumber;

  /// 用户性别，默认为0隐藏，1表示男，2表示女，其它为非法
  final int gender;

  /// 用户签名，建议最大256字节
  final String? signature;

  /// 用户生日，建议最大64字节
  final String? birth;

  /// 扩展字段
  final String? ext;

  /// 过期时间
  final int expireTime;

  /// 选中状态
  final bool selected;

  /// 序列化为 [EMUserInfo]
  factory EMUserInfo.fromJson(Map<String, dynamic>? map) {
    return EMUserInfo(
      userId: map?['userId'] as String?,
      nickName: map?['nickName'] as String?,
      avatarUrl: map?['avatarUrl'] as String?,
      email: map?['email'] as String?,
      phoneNumber: map?['phoneNumber'] as String?,
      gender: (map?['gender'] ?? 0) as int,
      signature: map?['signature'] as String?,
      birth: map?['birth'] as String?,
      ext: map?['ext'] as String?,
      expireTime: (map?['expireTime'] ?? 0) as int,
    );
  }

  /// 序列化为 [Map]
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'userId': userId,
      'nickName': nickName,
      'avatarUrl': avatarUrl,
      'email': email,
      'phoneNumber': phoneNumber,
      'gender': gender,
      'signature': signature,
      'birth': birth,
      'ext': ext,
      'expireTime': expireTime,
    };
  }

  /// 拷贝
  EMUserInfo copyWith({
    String? userId,
    String? nickName,
    String? avatarUrl,
    String? email,
    String? phoneNumber,
    int? gender,
    String? signature,
    String? birth,
    String? ext,
    int? expireTime,
  }) =>
      EMUserInfo(
        userId: userId ?? this.userId,
        nickName: nickName ?? this.nickName,
        avatarUrl: avatarUrl ?? this.avatarUrl,
        email: email ?? this.email,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        gender: gender ?? this.gender,
        signature: signature ?? this.signature,
        birth: birth ?? this.birth,
        ext: ext ?? this.ext,
        expireTime: expireTime ?? this.expireTime,
      );

  /// 合并
  EMUserInfo merge(EMUserInfo? other) => copyWith(
        userId: other?.userId,
        nickName: other?.nickName,
        avatarUrl: other?.avatarUrl,
        email: other?.email,
        phoneNumber: other?.phoneNumber,
        gender: other?.gender,
        signature: other?.signature,
        birth: other?.birth,
        ext: other?.ext,
        expireTime: other?.expireTime,
      );

  /// 打印
  void debugLog() => debugPrint('EMUserInfo: ${toString()}');

  @override
  String toString() => toJson().toString();

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      userId,
      nickName,
      avatarUrl,
      email,
      phoneNumber,
      gender,
      signature,
      birth,
      ext,
      expireTime,
    ];
    return hashList(values);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is EMUserInfo &&
        other.userId == userId &&
        other.nickName == nickName &&
        other.avatarUrl == avatarUrl &&
        other.email == email &&
        other.phoneNumber == phoneNumber &&
        other.gender == gender &&
        other.signature == signature &&
        other.birth == birth &&
        other.ext == ext &&
        other.expireTime == expireTime;
  }
}
