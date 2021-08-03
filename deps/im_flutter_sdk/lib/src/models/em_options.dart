import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../tools/em_extension.dart';

/// 配置类
@immutable
class EMOptions {
  /// 构造
  const EMOptions({
    this.appKey = '',
    this.autoLogin = true,
    this.debugModel = !kReleaseMode,
    this.acceptInvitationAlways = false,
    this.autoAcceptGroupInvitation = false,
    this.requireAck = true,
    this.requireDeliveryAck = false,
    this.deleteMessagesAsExitGroup = true,
    this.deleteMessagesAsExitChatRoom = true,
    this.chatRoomOwnerLeaveAllowed = true,
    this.sortMessageByServerTime = true,
    this.usingHttpsOnly = false,
    this.autoTransferMessageAttachments = true,
    this.autoDownloadThumbnail = true,
    this.pushConfig,
    // this.enableDNSConfig = true,
    // this.dnsUrl = '',
    // this.restServer = '',
    // this.imServer = '',
    // this.imPort = 0,
  });

  /// 环信 appKey, 必须设置。
  final String appKey;

  /// 是否自动登录，当为`true`时，首次登录成功后，您再次启动App时，sdk会在
  /// 初始化后自定为您登录上一次登录的账号。
  final bool autoLogin;

  /// 是否调试模式
  final bool debugModel;

  /// 自动同意好友申请，当设置为`true`时，
  /// 您在线时收到好友申请将自动同意,
  /// 如您不在线，等您上线后会自动同意。
  final bool acceptInvitationAlways;

  /// 是否自动同意群邀请，当设置为`true`时，
  /// 您在线时收到加群邀请会自动同意，
  /// 如您不在线，等您上线后会自动同意。
  final bool autoAcceptGroupInvitation;

  /// 是否允许发送已读回执,默认值为`ture`,
  /// 当为false时,当您通过EMChatManager调用sendMessageReadAck无效；
  final bool requireAck;

  /// 是否发送已送达回执，默认为`false`, 当为`ture`时，
  /// 您收到消息后会自动相对方发送已送达回执。
  /// 对方可以通过`onMessagesDelivered()`方法监听；
  final bool requireDeliveryAck;

  /// 退出群组时是否删除相应会话, 当为`true`时，
  /// 您离开群组后对应的群消息会被删除。
  final bool deleteMessagesAsExitGroup;

  /// 退出聊天室时是否删除相应会话, 当为`true`时，
  /// 您离开聊天室后对应的聊天室消息会被删除。
  final bool deleteMessagesAsExitChatRoom;

  /// 是否允许聊天室创建者退出聊天室，当为`true`时，
  /// 聊天室创建者可以退出聊天室。
  final bool chatRoomOwnerLeaveAllowed;

  /// 消息按照服务器时间排序, 当为`true`时，您从数据库中
  /// 获取的消息是按照服务器时间排序的，否则是按照消息的本地时间排序。
  final bool sortMessageByServerTime;

  /// 是否只是用 https
  final bool usingHttpsOnly;

  /// 是否开启服务器传输
  final bool autoTransferMessageAttachments;

  /// 是否自动下载缩略图
  final bool autoDownloadThumbnail;

  /// 推送配置
  final EMPushConfig? pushConfig;

  // /// 是否开启 DNS
  // final bool enableDNSConfig;
  //
  // /// DNS链接
  // final String dnsUrl;
  //
  // /// 服务器地址
  // final String restServer;
  //
  // /// IM服务器地址
  // final String imServer;
  //
  // /// IM服务器端口
  // final int imPort;

  /// 设置自定义server地址
  // const EMOptions.customServerInfo({
  //   required String customRestServer,
  //   required String customImServer,
  //   required int customImPort,
  //   this.appKey = '',
  //   this.autoLogin = true,
  //   this.debugModel = !kReleaseMode,
  //   this.acceptInvitationAlways = false,
  //   this.autoAcceptGroupInvitation = false,
  //   this.requireAck = true,
  //   this.requireDeliveryAck = false,
  //   this.deleteMessagesAsExitGroup = true,
  //   this.deleteMessagesAsExitChatRoom = true,
  //   this.chatRoomOwnerLeaveAllowed = true,
  //   this.sortMessageByServerTime = true,
  //   this.usingHttpsOnly = false,
  //   this.autoTransferMessageAttachments = true,
  //   this.autoDownloadThumbnail = true,
  //   this.pushConfig,
  //   this.dnsUrl = '',
  // })  : restServer = customRestServer,
  //       imServer = customImServer,
  //       imPort = customImPort,
  //       enableDNSConfig = false;

  /// 序列化为 [EMOptions]
  factory EMOptions.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return const EMOptions();
    }
    return EMOptions(
      appKey: json.stringValue('appKey') ?? '',
      autoLogin: json.boolValue('autoLogin'),
      debugModel: json.boolValue('debugModel'),
      requireAck: json.boolValue('requireAck'),
      requireDeliveryAck: json.boolValue('requireDeliveryAck'),
      sortMessageByServerTime: json.boolValue('sortMessageByServerTime'),
      acceptInvitationAlways: json.boolValue('acceptInvitationAlways'),
      autoAcceptGroupInvitation: json.boolValue('autoAcceptGroupInvitation'),
      deleteMessagesAsExitGroup: json.boolValue('deleteMessagesAsExitGroup'),
      deleteMessagesAsExitChatRoom:
          json.boolValue('deleteMessagesAsExitChatRoom'),
      autoDownloadThumbnail: json.boolValue('autoDownloadThumbnail'),
      chatRoomOwnerLeaveAllowed: json.boolValue('chatRoomOwnerLeaveAllowed'),
      autoTransferMessageAttachments:
          json.boolValue('autoTransferMessageAttachments'),
      usingHttpsOnly: json.boolValue('usingHttpsOnly'),
      pushConfig: json['pushConfig'] != null
          ? EMPushConfig.fromJson(json['pushConfig'] as Map<String, dynamic>?)
          : null,
      // enableDNSConfig: json.boolValue('enableDNSConfig'),
      // imServer: json.stringValue('imServer') ?? '',
      // restServer: (json['restServer'] ?? '') as String,
      // dnsUrl: json.stringValue('dnsUrl') ?? '',
      // imPort: json.intValue('imPort') ?? 0,
    );
  }

  /// 序列化为 [Map]
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['appKey'] = appKey;
    data['autoLogin'] = autoLogin;
    data['debugModel'] = debugModel;
    data['acceptInvitationAlways'] = acceptInvitationAlways;
    data['autoAcceptGroupInvitation'] = autoAcceptGroupInvitation;
    data['deleteMessagesAsExitGroup'] = deleteMessagesAsExitGroup;
    data['deleteMessagesAsExitChatRoom'] = deleteMessagesAsExitChatRoom;
    data['autoDownloadThumbnail'] = autoDownloadThumbnail;
    data['chatRoomOwnerLeaveAllowed'] = chatRoomOwnerLeaveAllowed;
    data['requireAck'] = requireAck;
    data['requireDeliveryAck'] = requireDeliveryAck;
    data['autoTransferMessageAttachments'] = autoTransferMessageAttachments;
    data['sortMessageByServerTime'] = sortMessageByServerTime;
    data['usingHttpsOnly'] = usingHttpsOnly;
    if (pushConfig != null) {
      data['pushConfig'] = pushConfig!.toJson();
    }
    // data['enableDNSConfig'] = enableDNSConfig;
    // data['dnsUrl'] = dnsUrl;
    // data['restServer'] = restServer;
    // data['imServer'] = imServer;
    // data['imPort'] = imPort;
    return data;
  }

  /// 拷贝
  EMOptions copyWith({
    String? appKey,
    bool? autoLogin,
    bool? debugModel,
    bool? acceptInvitationAlways,
    bool? autoAcceptGroupInvitation,
    bool? requireAck,
    bool? requireDeliveryAck,
    bool? deleteMessagesAsExitGroup,
    bool? deleteMessagesAsExitChatRoom,
    bool? chatRoomOwnerLeaveAllowed,
    bool? sortMessageByServerTime,
    bool? usingHttpsOnly,
    bool? autoTransferMessageAttachments,
    bool? autoDownloadThumbnail,
    EMPushConfig? pushConfig,
    // bool? enableDNSConfig,
    // String? dnsUrl,
    // String? restServer,
    // String? imServer,
    // int? imPort,
  }) =>
      EMOptions(
        appKey: appKey ?? this.appKey,
        autoLogin: autoLogin ?? this.autoLogin,
        debugModel: debugModel ?? this.debugModel,
        acceptInvitationAlways:
            acceptInvitationAlways ?? this.acceptInvitationAlways,
        autoAcceptGroupInvitation:
            autoAcceptGroupInvitation ?? this.autoAcceptGroupInvitation,
        requireAck: requireAck ?? this.requireAck,
        requireDeliveryAck: requireDeliveryAck ?? this.requireDeliveryAck,
        deleteMessagesAsExitGroup:
            deleteMessagesAsExitGroup ?? this.deleteMessagesAsExitGroup,
        deleteMessagesAsExitChatRoom:
            deleteMessagesAsExitChatRoom ?? this.deleteMessagesAsExitChatRoom,
        chatRoomOwnerLeaveAllowed:
            chatRoomOwnerLeaveAllowed ?? this.chatRoomOwnerLeaveAllowed,
        sortMessageByServerTime:
            sortMessageByServerTime ?? this.sortMessageByServerTime,
        usingHttpsOnly: usingHttpsOnly ?? this.usingHttpsOnly,
        autoTransferMessageAttachments: autoTransferMessageAttachments ??
            this.autoTransferMessageAttachments,
        autoDownloadThumbnail:
            autoDownloadThumbnail ?? this.autoDownloadThumbnail,
        pushConfig: pushConfig ?? this.pushConfig,
        // enableDNSConfig: enableDNSConfig ?? this.enableDNSConfig,
        // dnsUrl: dnsUrl ?? this.dnsUrl,
        // restServer: restServer ?? this.restServer,
        // imServer: imServer ?? this.imServer,
        // imPort: imPort ?? this.imPort,
      );

  /// 合并
  EMOptions merge(EMOptions? other) => copyWith(
        appKey: other?.appKey,
        autoLogin: other?.autoLogin,
        debugModel: other?.debugModel,
        acceptInvitationAlways: other?.acceptInvitationAlways,
        autoAcceptGroupInvitation: other?.autoAcceptGroupInvitation,
        requireAck: other?.requireAck,
        requireDeliveryAck: other?.requireDeliveryAck,
        deleteMessagesAsExitGroup: other?.deleteMessagesAsExitGroup,
        deleteMessagesAsExitChatRoom: other?.deleteMessagesAsExitChatRoom,
        chatRoomOwnerLeaveAllowed: other?.chatRoomOwnerLeaveAllowed,
        sortMessageByServerTime: other?.sortMessageByServerTime,
        usingHttpsOnly: other?.usingHttpsOnly,
        autoTransferMessageAttachments: other?.autoTransferMessageAttachments,
        autoDownloadThumbnail: other?.autoDownloadThumbnail,
        pushConfig: other?.pushConfig,
        // enableDNSConfig: other?.enableDNSConfig,
        // dnsUrl: other?.dnsUrl,
        // restServer: other?.restServer,
        // imServer: other?.imServer,
        // imPort: other?.imPort,
      );

  /// 打印
  void debugLog() => debugPrint('EMOptions: ${toString()}');

  @override
  String toString() => toJson().toString();

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      appKey,
      autoLogin,
      debugModel,
      acceptInvitationAlways,
      autoAcceptGroupInvitation,
      requireAck,
      requireDeliveryAck,
      deleteMessagesAsExitGroup,
      deleteMessagesAsExitChatRoom,
      chatRoomOwnerLeaveAllowed,
      sortMessageByServerTime,
      usingHttpsOnly,
      autoTransferMessageAttachments,
      autoDownloadThumbnail,
      pushConfig,
      // enableDNSConfig,
      // dnsUrl,
      // restServer,
      // imServer,
      // imPort,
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
    return other is EMOptions &&
        other.appKey == appKey &&
        other.autoLogin == autoLogin &&
        other.debugModel == debugModel &&
        other.acceptInvitationAlways == acceptInvitationAlways &&
        other.autoAcceptGroupInvitation == autoAcceptGroupInvitation &&
        other.requireAck == requireAck &&
        other.requireDeliveryAck == requireDeliveryAck &&
        other.deleteMessagesAsExitGroup == deleteMessagesAsExitGroup &&
        other.deleteMessagesAsExitChatRoom == deleteMessagesAsExitChatRoom &&
        other.chatRoomOwnerLeaveAllowed == chatRoomOwnerLeaveAllowed &&
        other.sortMessageByServerTime == sortMessageByServerTime &&
        other.usingHttpsOnly == usingHttpsOnly &&
        other.autoTransferMessageAttachments ==
            autoTransferMessageAttachments &&
        other.autoDownloadThumbnail == autoDownloadThumbnail &&
        other.pushConfig == pushConfig;
    // other.enableDNSConfig == enableDNSConfig &&
    // other.dnsUrl == dnsUrl &&
    // other.restServer == restServer &&
    // other.imServer == imServer &&
    // other.imPort == imPort;
  }
}

///
class EMPushConfig {
  ///
  String _mzAppId = '';

  ///
  String _mzAppKey = '';

  ///
  String _oppoAppKey = '';

  ///
  String _oppoAppSecret = '';

  ///
  String _miAppId = '';

  ///
  String _miAppKey = '';

  ///
  String _fcmId = '';

  ///
  String _apnsCertName = '';

  ///
  bool _enableMeiZuPush = false;

  ///
  bool _enableOppoPush = false;

  ///
  bool _enableMiPush = false;

  ///
  bool _enableFCM = false;

  ///
  bool _enableVivoPush = false;

  ///
  bool _enableHWPush = false;

  ///
  bool _enableAPNS = false;

  /// 开启魅族推送, `appId`是推送用AppId, `appKey`是推送用AppKey。申请流程请访问
  /// `http://docs-im.easemob.com/im/android/push/thirdpartypush`
  void enableMeiZuPush(String appId, String appKey) {
    _enableMeiZuPush = true;
    _mzAppId = appId;
    _mzAppKey = appKey;
  }

  /// 开启Oppo推送，`appkey`是Oppo的appkey，`secret`是Oppo的secret。申请流程访问
  /// `http://docs-im.easemob.com/im/android/push/thirdpartypush`
  void enableOppPush(String appKey, String secret) {
    _enableOppoPush = true;
    _oppoAppKey = appKey;
    _oppoAppSecret = secret;
  }

  /// 开启小米推送, `appId`是推送用AppId, `appKey`是推送用AppKey。申请流程请访问
  /// `http://docs-im.easemob.com/im/android/push/thirdpartypush`
  void enableMiPush(String appId, String appKey) {
    _enableMiPush = true;
    _miAppId = appId;
    _miAppKey = appKey;
  }

  ///
  void enableFCM(String appId) {
    _enableFCM = true;
    _fcmId = appId;
  }

  ///
  void enableVivoPush() {
    _enableVivoPush = true;
  }

  /// 华为推送，具体流程请访问
  /// `http://docs-im.easemob.com/im/android/push/thirdpartypush`
  void enableHWPush() {
    _enableHWPush = true;
  }

  /// 开启苹果推送，具体申请证书和上传流程请参考文档
  /// `http://docs-im.easemob.com/im/ios/apns/deploy`
  void enableAPNs(String certName) {
    _enableAPNS = true;
    _apnsCertName = certName;
  }

  ///
  EMPushConfig();

  ///
  EMPushConfig._private();

  ///
  factory EMPushConfig.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return EMPushConfig();
    }
    return EMPushConfig._private()
      .._mzAppId = (json['mzAppId'] ?? '') as String
      .._mzAppKey = (json['mzAppKey'] ?? '') as String
      .._oppoAppKey = (json['oppoAppKey'] ?? '') as String
      .._oppoAppSecret = (json['oppoAppSecret'] ?? '') as String
      .._miAppId = (json['miAppId'] ?? '') as String
      .._miAppKey = (json['miAppKey'] ?? '') as String
      .._fcmId = (json['fcmId'] ?? '') as String
      .._apnsCertName = (json['apnsCertName'] ?? '') as String
      .._enableMeiZuPush = json.boolValue('enableMeiZuPush')
      .._enableOppoPush = json.boolValue('enableOppoPush')
      .._enableMiPush = json.boolValue('enableMiPush')
      .._enableFCM = json.boolValue('enableFCM')
      .._enableVivoPush = json.boolValue('enableVivoPush')
      .._enableHWPush = json.boolValue('enableHWPush')
      .._enableAPNS = json.boolValue('enableAPNS');
  }

  ///
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['mzAppId'] = _mzAppId;
    data['mzAppKey'] = _mzAppKey;
    data['oppoAppKey'] = _oppoAppKey;
    data['oppoAppSecret'] = _oppoAppSecret;
    data['miAppId'] = _miAppId;
    data['miAppKey'] = _miAppKey;
    data['fcmId'] = _fcmId;
    data['apnsCertName'] = _apnsCertName;
    data['enableMeiZuPush'] = _enableMeiZuPush;
    data['enableOppoPush'] = _enableOppoPush;
    data['enableMiPush'] = _enableMiPush;
    data['enableFCM'] = _enableFCM;
    data['enableHWPush'] = _enableHWPush;
    data['enableVivoPush'] = _enableVivoPush;
    data['enableAPNS'] = _enableAPNS;
    return data;
  }

  ///
  @override
  String toString() {
    return toJson().toString();
  }
}
