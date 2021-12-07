// ignore_for_file: constant_identifier_names

import 'dart:ui';

import 'package:flutter/foundation.dart';

import '../tools/em_extension.dart';

/// 聊天室权限类型
enum EMChatRoomPermissionType {
  /// 无权限
  None,

  /// 成员
  Member,

  /// 管理员
  Admin,

  /// 群主
  Owner,
}

/// 聊天室类
@immutable
class EMChatRoom {
  /// 构造
  const EMChatRoom({
    this.roomId,
    this.name,
    this.desc,
    this.description,
    this.owner,
    this.announcement,
    this.memberCount = 0,
    this.maxUsers = 0,
    this.adminList,
    this.memberList,
    this.blockList,
    this.muteList,
    this.isAllMemberMuted = false,
    this.permissionType = EMChatRoomPermissionType.None,
  });

  /// 聊天室id
  final String? roomId;

  /// 聊天室名称
  final String? name;

  /// 聊天室描述
  final String? desc;

  /// 聊天室描述
  final String? description;

  /// 房主
  final String? owner;

  /// 公告
  final String? announcement;

  /// 当前人数
  final int memberCount;

  /// 最大人数
  final int maxUsers;

  /// 管理员列表
  final List<String>? adminList;

  /// 成员列表
  final List<String>? memberList;

  /// 黑名单列表
  final List<String>? blockList;

  /// 禁言列表
  final List<String>? muteList;

  /// 是否全员禁言
  final bool isAllMemberMuted;

  /// 在聊天室中的角色
  final EMChatRoomPermissionType permissionType;

  /// 序列化为 [EMChatRoom]
  factory EMChatRoom.fromJson(Map<String, dynamic>? map) {
    final _adminList =  map?['adminList'] as List<dynamic>?;
    final _memberList =  map?['memberList'] as List<dynamic>?;
    final _blockList =  map?['blockList'] as List<dynamic>?;
    final _muteList =  map?['muteList'] as List<dynamic>?;
    return EMChatRoom(
      roomId: map?['roomId'] as String?,
      name: map?['name'] as String?,
      desc: map?['desc'] as String?,
      description: map?['description'] as String?,
      owner: map?['owner'] as String?,
      memberCount: (map?['memberCount'] ?? 0) as int,
      maxUsers: (map?['maxUsers'] ?? 0) as int,
      adminList: _adminList != null ? _adminList.cast<String>() : null,
      memberList: _memberList != null ? _memberList.cast<String>() : null,
      blockList: _blockList != null ? _blockList.cast<String>() : null,
      muteList: _muteList != null ? _muteList.cast<String>() : null,
      announcement: map?['announcement'] as String?,
      permissionType: EMChatRoom.permissionTypeFromInt(
          (map?['permissionType'] ?? -1) as int),
      isAllMemberMuted: map?.boolValue('isAllMemberMuted') ?? false,
    );
  }

  /// 序列化为 [Map]
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['roomId'] = roomId;
    data['name'] = name;
    data['desc'] = desc;
    data['description'] = description;
    data['owner'] = owner;
    data['memberCount'] = memberCount;
    data['maxUsers'] = maxUsers;
    data['adminList'] = adminList;
    data['memberList'] = memberList;
    data['blockList'] = blockList;
    data['muteList'] = muteList;
    data['announcement'] = announcement;
    data['permissionType'] = EMChatRoom.permissionTypeToInt(permissionType);
    data['isAllMemberMuted'] = isAllMemberMuted;
    return data;
  }

  /// 拷贝
  EMChatRoom copyWith({
    String? roomId,
    String? name,
    String? desc,
    String? description,
    String? owner,
    String? announcement,
    int? memberCount,
    int? maxUsers,
    List<String>? adminList,
    List<String>? memberList,
    List<String>? blockList,
    List<String>? muteList,
    bool? isAllMemberMuted,
    EMChatRoomPermissionType? permissionType,
  }) =>
      EMChatRoom(
        roomId: roomId ?? this.roomId,
        name: name ?? this.name,
        desc: desc ?? this.desc,
        description: description ?? this.description,
        owner: owner ?? this.owner,
        announcement: announcement ?? this.announcement,
        memberCount: memberCount ?? this.memberCount,
        maxUsers: maxUsers ?? this.maxUsers,
        adminList: adminList ?? this.adminList,
        memberList: memberList ?? this.memberList,
        blockList: blockList ?? this.blockList,
        muteList: muteList ?? this.muteList,
        isAllMemberMuted: isAllMemberMuted ?? this.isAllMemberMuted,
        permissionType: permissionType ?? this.permissionType,
      );

  /// 合并
  EMChatRoom merge(EMChatRoom? other) => copyWith(
        roomId: other?.roomId,
        name: other?.name,
        desc: other?.desc,
        description: other?.description,
        owner: other?.owner,
        announcement: other?.announcement,
        memberCount: other?.memberCount,
        maxUsers: other?.maxUsers,
        adminList: other?.adminList,
        memberList: other?.memberList,
        blockList: other?.blockList,
        muteList: other?.muteList,
        isAllMemberMuted: other?.isAllMemberMuted,
        permissionType: other?.permissionType,
      );

  /// 打印
  void debugLog() => debugPrint('EMChatRoom: ${toString()}');

  @override
  String toString() => toJson().toString();

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      roomId,
      name,
      desc,
      description,
      owner,
      announcement,
      memberCount,
      maxUsers,
      adminList,
      memberList,
      blockList,
      muteList,
      isAllMemberMuted,
      permissionType,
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
    return other is EMChatRoom &&
        other.roomId == roomId &&
        other.name == name &&
        other.desc == desc &&
        other.description == description &&
        other.owner == owner &&
        other.announcement == announcement &&
        other.memberCount == memberCount &&
        other.maxUsers == maxUsers &&
        other.adminList == adminList &&
        other.memberList == memberList &&
        other.blockList == blockList &&
        other.muteList == muteList &&
        other.isAllMemberMuted == isAllMemberMuted &&
        other.permissionType == permissionType;
  }

  /// 权限类型，[int] 转 [EMChatRoomPermissionType]
  static EMChatRoomPermissionType permissionTypeFromInt(int type) {
    switch (type) {
      case -1:
        return EMChatRoomPermissionType.None;
      case 0:
        return EMChatRoomPermissionType.Member;
      case 1:
        return EMChatRoomPermissionType.Admin;
      case 2:
        return EMChatRoomPermissionType.Owner;
      default:
        return EMChatRoomPermissionType.None;
    }
  }

  /// 权限类型，[EMChatRoomPermissionType] 转 [int]
  static int permissionTypeToInt(EMChatRoomPermissionType type) {
    switch (type) {
      case EMChatRoomPermissionType.None:
        return -1;
      case EMChatRoomPermissionType.Member:
        return 0;
      case EMChatRoomPermissionType.Admin:
        return 1;
      case EMChatRoomPermissionType.Owner:
        return 2;
      default:
        return -1;
    }
  }
}
