// ignore_for_file: constant_identifier_names

import 'dart:ui';

import 'package:flutter/foundation.dart';

import '../tools/em_extension.dart';

/// 群组类型
enum EMGroupStyle {
  /// 私有群，只有群主能邀请他人进群，被邀请人会收到邀请信息，同意后可入群；
  PrivateOnlyOwnerInvite,

  /// 私有群，所有人都可以邀请他人进群，被邀请人会收到邀请信息，同意后可入群；
  PrivateMemberCanInvite,

  /// 公开群，可以通过获取公开群列表api取的，申请加入时需要管理员以上权限用户同意；
  PublicJoinNeedApproval,

  /// 公开群，可以通过获取公开群列表api取的，可以直接进入；
  PublicOpenJoin,
}

/// 群组权限类型
enum EMGroupPermissionType {
  /// 无
  None,

  /// 成员
  Member,

  /// 管理员
  Admin,

  /// 所有者
  Owner,
}

/// 群组属性类
@immutable
class EMGroup {
  /// 构造
  const EMGroup({
    this.groupId,
    this.name,
    this.desc,
    this.owner,
    this.announcement,
    this.memberCount = 0,
    this.memberList,
    this.adminList,
    this.blackList,
    this.muteList,
    this.sharedFileList,
    this.noticeEnable = true,
    this.messageBlocked = false,
    this.isAllMemberMuted = false,
    this.options,
    this.permissionType = EMGroupPermissionType.Member,
  });

  /// id
  final String? groupId;

  /// 名称
  final String? name;

  /// 描述
  final String? desc;

  /// 所有人id
  final String? owner;

  /// 公告
  final String? announcement;

  /// 人数
  final int memberCount;

  /// 人员id列表
  final List<String>? memberList;

  /// 管理人员id列表
  final List<String>? adminList;

  /// 黑名单人员id列表
  final List<String>? blackList;

  /// 禁言人员id列表
  final List<String>? muteList;

  /// 分享文件id列表
  /// TODO: EMGroupSharedFile
  final List<String>? sharedFileList;

  /// 是否开启推送
  final bool noticeEnable;

  /// 是否屏蔽群消息
  final bool messageBlocked;

  /// 是否全体禁言
  final bool isAllMemberMuted;

  /// 配置
  final EMGroupOptions? options;

  /// 权限
  final EMGroupPermissionType permissionType;

  /// 序列化为 [EMGroup]
  factory EMGroup.fromJson(Map<String, dynamic>? map) {
    if (map == null) return const EMGroup();
    return EMGroup(
      groupId: map.stringValue('groupId'),
      name: map.stringValue('name'),
      desc: map.stringValue('desc'),
      owner: map.stringValue('owner'),
      announcement: map.stringValue('announcement'),
      memberCount: map.intValue('memberCount') ?? 0,
      memberList: (map['memberList'] as List<dynamic>?)?.cast<String>(),
      adminList: (map['adminList'] as List<dynamic>?)?.cast<String>(),
      blackList: (map['blackList'] as List<dynamic>?)?.cast<String>(),
      muteList: (map['muteList'] as List<dynamic>?)?.cast<String>(),
      sharedFileList: (map['sharedFileList'] as List<dynamic>?)?.cast<String>(),
      noticeEnable: map.boolValue('noticeEnable'),
      messageBlocked: map.boolValue('messageBlocked'),
      isAllMemberMuted: map.boolValue('isAllMemberMuted'),
      options: EMGroupOptions.fromJson(map['options'] as Map<String, dynamic>?),
      permissionType:
          EMGroup.permissionTypeFromInt(map.intValue('permissionType') ?? -1),
    );
  }

  /// 序列化为 [Map]
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = groupId;
    data['name'] = name;
    data['desc'] = desc;
    data['owner'] = owner;
    data['announcement'] = announcement;
    data['memberCount'] = memberCount;
    data['memberList'] = memberList;
    data['adminList'] = adminList;
    data['blackList'] = blackList;
    data['muteList'] = muteList;
    data['sharedFileList'] = sharedFileList;
    data['noticeEnable'] = noticeEnable;
    data['messageBlocked'] = messageBlocked;
    data['isAllMemberMuted'] = isAllMemberMuted;
    data['options'] = options?.toJson();
    data['permissionType'] = EMGroup.permissionTypeToInt(permissionType);
    return data;
  }

  /// 拷贝
  EMGroup copyWith({
    String? groupId,
    String? name,
    String? desc,
    String? owner,
    String? announcement,
    int? memberCount,
    List<String>? memberList,
    List<String>? adminList,
    List<String>? blackList,
    List<String>? muteList,
    List<String>? sharedFileList,
    bool? noticeEnable,
    bool? messageBlocked,
    bool? isAllMemberMuted,
    EMGroupOptions? options,
    EMGroupPermissionType? permissionType,
  }) =>
      EMGroup(
        groupId: groupId ?? this.groupId,
        name: name ?? this.name,
        desc: desc ?? this.desc,
        owner: owner ?? this.owner,
        announcement: announcement ?? this.announcement,
        memberCount: memberCount ?? this.memberCount,
        memberList: memberList ?? this.memberList,
        adminList: adminList ?? this.adminList,
        blackList: blackList ?? this.blackList,
        muteList: muteList ?? this.muteList,
        sharedFileList: sharedFileList ?? this.sharedFileList,
        noticeEnable: noticeEnable ?? this.noticeEnable,
        messageBlocked: messageBlocked ?? this.messageBlocked,
        isAllMemberMuted: isAllMemberMuted ?? this.isAllMemberMuted,
        options: options ?? this.options,
        permissionType: permissionType ?? this.permissionType,
      );

  /// 合并
  EMGroup merge(EMGroup? other) => copyWith(
        groupId: other?.groupId,
        name: other?.name,
        desc: other?.desc,
        owner: other?.owner,
        announcement: other?.announcement,
        memberCount: other?.memberCount,
        memberList: other?.memberList,
        adminList: other?.adminList,
        blackList: other?.blackList,
        muteList: other?.muteList,
        sharedFileList: other?.sharedFileList,
        noticeEnable: other?.noticeEnable,
        messageBlocked: other?.messageBlocked,
        isAllMemberMuted: other?.isAllMemberMuted,
        options: other?.options,
        permissionType: other?.permissionType,
      );

  /// 打印
  void debugLog() => debugPrint('EMGroup: ${toString()}');

  @override
  String toString() => toJson().toString();

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      groupId,
      name,
      desc,
      owner,
      announcement,
      memberCount,
      memberList,
      adminList,
      blackList,
      muteList,
      sharedFileList,
      noticeEnable,
      messageBlocked,
      isAllMemberMuted,
      options,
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
    return other is EMGroup &&
        other.groupId == groupId &&
        other.name == name &&
        other.desc == desc &&
        other.owner == owner &&
        other.announcement == announcement &&
        other.memberCount == memberCount &&
        other.memberList == memberList &&
        other.adminList == adminList &&
        other.blackList == blackList &&
        other.muteList == muteList &&
        other.sharedFileList == sharedFileList &&
        other.noticeEnable == noticeEnable &&
        other.messageBlocked == messageBlocked &&
        other.isAllMemberMuted == isAllMemberMuted &&
        other.options == options &&
        other.permissionType == permissionType;
  }

  /// 群组权限类型转换 [int] to [EMGroupPermissionType]
  static EMGroupPermissionType permissionTypeFromInt(int type) {
    switch (type) {
      case -1:
        return EMGroupPermissionType.None;
      case 0:
        return EMGroupPermissionType.Member;
      case 1:
        return EMGroupPermissionType.Admin;
      case 2:
        return EMGroupPermissionType.Owner;
      default:
        return EMGroupPermissionType.Member;
    }
  }

  /// 群组权限类型转换 [EMGroupPermissionType] to [int]
  static int permissionTypeToInt(EMGroupPermissionType type) {
    switch (type) {
      case EMGroupPermissionType.None:
        return -1;
      case EMGroupPermissionType.Member:
        return 0;
      case EMGroupPermissionType.Admin:
        return 1;
      case EMGroupPermissionType.Owner:
        return 2;
      default:
        return -1;
    }
  }
}

/// 群组配置类
@immutable
class EMGroupOptions {
  /// 构造
  const EMGroupOptions({
    this.style = EMGroupStyle.PrivateOnlyOwnerInvite,
    this.maxCount = 200,
    this.inviteNeedConfirm = false,
    this.ext,
  });

  /// 类型
  final EMGroupStyle style;

  /// 最大人员数量
  final int maxCount;

  /// 邀请成员是否需要确认
  final bool inviteNeedConfirm;

  /// 扩展
  final String? ext;

  /// 序列化为 [EMGroupOptions]
  factory EMGroupOptions.fromJson(Map<String, dynamic>? map) {
    if (map == null) return const EMGroupOptions();
    return EMGroupOptions(
      style: EMGroupOptions.styleTypeFromInt(map.intValue('style') ?? 0),
      maxCount: map.intValue('maxCount') ?? 200,
      inviteNeedConfirm: map.boolValue('inviteNeedConfirm'),
      ext: map.stringValue('ext'),
    );
  }

  /// 序列化为 [Map]
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['style'] = EMGroupOptions.styleTypeToInt(style);
    data['maxCount'] = maxCount;
    data['inviteNeedConfirm'] = inviteNeedConfirm;
    data['ext'] = ext;
    return data;
  }

  /// 拷贝
  EMGroupOptions copyWith({
    EMGroupStyle? style,
    int? maxCount,
    bool? inviteNeedConfirm,
    String? ext,
  }) =>
      EMGroupOptions(
        style: style ?? this.style,
        maxCount: maxCount ?? this.maxCount,
        inviteNeedConfirm: inviteNeedConfirm ?? this.inviteNeedConfirm,
        ext: ext ?? this.ext,
      );

  /// 合并
  EMGroupOptions merge(EMGroupOptions? other) => copyWith(
        style: other?.style,
        maxCount: other?.maxCount,
        inviteNeedConfirm: other?.inviteNeedConfirm,
        ext: other?.ext,
      );

  /// 打印
  void debugLog() => debugPrint('EMGroupOptions: ${toString()}');

  @override
  String toString() => toJson().toString();

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      style,
      maxCount,
      inviteNeedConfirm,
      ext,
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
    return other is EMGroupOptions &&
        other.style == style &&
        other.maxCount == maxCount &&
        other.inviteNeedConfirm == inviteNeedConfirm &&
        other.ext == ext;
  }

  /// 群组类型转换 [int] to [EMGroupStyle]
  static EMGroupStyle styleTypeFromInt(int type) {
    switch (type) {
      case 0:
        return EMGroupStyle.PrivateOnlyOwnerInvite;
      case 1:
        return EMGroupStyle.PrivateMemberCanInvite;
      case 2:
        return EMGroupStyle.PublicJoinNeedApproval;
      case 3:
        return EMGroupStyle.PublicOpenJoin;
      default:
        return EMGroupStyle.PrivateOnlyOwnerInvite;
    }
  }

  /// 群组类型转换 [EMGroupStyle] to [int]
  static int styleTypeToInt(EMGroupStyle type) {
    switch (type) {
      case EMGroupStyle.PrivateOnlyOwnerInvite:
        return 0;
      case EMGroupStyle.PrivateMemberCanInvite:
        return 1;
      case EMGroupStyle.PublicJoinNeedApproval:
        return 2;
      case EMGroupStyle.PublicOpenJoin:
        return 3;
      default:
        return 0;
    }
  }
}

/// 群组分享文件类
@immutable
class EMGroupSharedFile {
  /// 构造
  const EMGroupSharedFile({
    this.fileId,
    this.fileName,
    this.fileOwner,
    this.createTime,
    this.fileSize,
  });

  /// id
  final String? fileId;

  /// 名称
  final String? fileName;

  /// 所有者id
  final String? fileOwner;

  /// 创建时间
  final int? createTime;

  /// 文件大小
  final int? fileSize;

  /// 序列化为 [EMGroupSharedFile]
  factory EMGroupSharedFile.fromJson(Map<String, dynamic>? map) {
    if (map == null) return const EMGroupSharedFile();
    return EMGroupSharedFile(
      fileId: map.stringValue('fileId'),
      fileName: map.stringValue('fileName'),
      fileOwner: map.stringValue('fileOwner'),
      createTime: map.intValue('createTime'),
      fileSize: map.intValue('fileSize'),
    );
  }

  /// 序列化为 [Map]
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['fileId'] = fileId;
    data['fileName'] = fileName;
    data['fileOwner'] = fileOwner;
    data['createTime'] = createTime;
    data['fileSize'] = fileSize ?? 0;
    return data;
  }

  /// 拷贝
  EMGroupSharedFile copyWith({
    String? fileId,
    String? fileName,
    String? fileOwner,
    int? createTime,
    int? fileSize,
  }) =>
      EMGroupSharedFile(
        fileId: fileId ?? this.fileId,
        fileName: fileName ?? this.fileName,
        fileOwner: fileOwner ?? this.fileOwner,
        createTime: createTime ?? this.createTime,
        fileSize: fileSize ?? this.fileSize,
      );

  /// 合并
  EMGroupSharedFile merge(EMGroupSharedFile? other) => copyWith(
        fileId: other?.fileId,
        fileName: other?.fileName,
        fileOwner: other?.fileOwner,
        createTime: other?.createTime,
        fileSize: other?.fileSize,
      );

  /// 打印
  void debugLog() => debugPrint('EMGroupSharedFile: ${toString()}');

  @override
  String toString() => toJson().toString();

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      fileName,
      fileOwner,
      createTime,
      fileSize,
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
    return other is EMGroupSharedFile &&
        other.fileName == fileName &&
        other.fileOwner == fileOwner &&
        other.createTime == createTime &&
        other.fileSize == fileSize;
  }
}
