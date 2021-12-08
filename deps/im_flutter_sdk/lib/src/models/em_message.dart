// ignore_for_file: constant_identifier_names

import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../im_flutter_sdk.dart';
import '../em_sdk_method.dart';
import '../tools/em_extension.dart';
import '../tools/em_log.dart';
import 'em_error.dart';

/// 消息类型
enum EMMessageChatType {
  /// 单聊消息
  Chat,

  /// 群聊消息
  GroupChat,

  /// 聊天室消息
  ChatRoom,
}

/// 消息方向
enum EMMessageDirection {
  /// 发送的消息
  SEND,

  /// 接收的消息
  RECEIVE,
}

/// 消息状态
enum EMMessageStatus {
  /// 创建
  CREATE,

  /// 发送中
  PROGRESS,

  /// 发送成功
  SUCCESS,

  /// 发送失败
  FAIL,
}

/// 附件状态
enum EMDownloadStatus {
  /// 下载未开始
  PENDING,

  /// 下载中
  DOWNLOADING,

  /// 下载成功
  SUCCESS,

  /// 下载失败
  FAILED,
}

/// body类型
enum EMMessageBodyType {
  /// 文字消息
  TXT,

  /// 图片消息
  IMAGE,

  /// 视频消息
  VIDEO,

  /// 位置消息
  LOCATION,

  /// 音频消息
  VOICE,

  /// 文件消息
  FILE,

  /// CMD消息
  CMD,

  /// CUSTOM消息
  CUSTOM,
}

/// 消息状态监听类
abstract class EMMessageStatusListener {
  /// 消息进度
  void onProgress(int progress) {}

  /// 消息发送失败
  void onError(EMError error) {}

  /// 消息发送成功
  void onSuccess() {}

  /// 消息已读
  void onReadAck() {}

  /// 消息已送达
  void onDeliveryAck() {}

  /// 消息状态发生改变
  void onStatusChanged() {}
}

/// 消息回调管理器类
@immutable
class MessageCallBackManager {
  /// 通道前缀
  static const _channelPrefix = 'com.easemob.im';

  /// 通道实例
  static const MethodChannel _channel =
      MethodChannel('$_channelPrefix/em_message', JSONMethodCodec());

  /// 单例
  static MessageCallBackManager? _singleton;

  /// 单例
  factory MessageCallBackManager() {
    _singleton ??= MessageCallBackManager._();
    return _singleton!;
  }

  /// 构造
  MessageCallBackManager._() {
    Future<dynamic> _emMessageCallBackCall(MethodCall call) async {
      EMLog.v('MessageCallBackManager: ${call.toString()}');
      final argMap =
          (call.arguments ?? <String, dynamic>{}) as Map<String, dynamic>;
      final localTime = (argMap['localTime'] ?? 0) as int?;
      final msg = cacheMessageMap[localTime.toString()];
      if (msg != null) {
        if (call.method == EMSDKMethod.onMessageProgressUpdate) {
          return msg._onMessageProgressChanged(argMap);
        } else if (call.method == EMSDKMethod.onMessageError) {
          return msg._onMessageError(argMap);
        } else if (call.method == EMSDKMethod.onMessageSuccess) {
          return msg._onMessageSuccess(argMap);
        } else if (call.method == EMSDKMethod.onMessageReadAck) {
          return msg._onMessageReadAck(argMap);
        } else if (call.method == EMSDKMethod.onMessageDeliveryAck) {
          return msg._onMessageDeliveryAck(argMap);
        } else if (call.method == EMSDKMethod.onMessageStatusChanged) {
          return msg._onMessageStatusChanged(argMap);
        }
      }
    }

    _channel.setMethodCallHandler(_emMessageCallBackCall);
  }

  /// 缓存的消息map
  final cacheMessageMap = <String, EMMessage>{};

  /// 添加消息
  void addMessage(EMMessage message) {
    if (message.status != EMMessageStatus.SUCCESS) {
      cacheMessageMap[message.localTime.toString()] = message;
    }
  }

  /// 移除消息
  void removeMessage(EMMessage message) {
    cacheMessageMap.remove(message.localTime.toString());
  }
}

/// 消息类
class EMMessage {
  /// 构造
  EMMessage({
    String? msgId,
    this.conversationId,
    this.from,
    this.to,
    int? localTime,
    int? serverTime,
    this.hasDeliverAck = false,
    this.hasReadAck = false,
    this.hasRead = false,
    this.chatType = EMMessageChatType.Chat,
    this.direction = EMMessageDirection.SEND,
    this.status = EMMessageStatus.CREATE,
    this.attributes = const <String, dynamic>{},
    this.body,
  })  : msgId = msgId ??
            DateTime.now().millisecondsSinceEpoch.toString() +
                Random().nextInt(99999).toString(),
        progress = 0,
        localTime = localTime ?? DateTime.now().millisecondsSinceEpoch,
        serverTime = serverTime ?? DateTime.now().millisecondsSinceEpoch;

  /// 消息id
  String msgId;

  /// 本地消息id
  // String msgLocalId = DateTime.now().millisecondsSinceEpoch.toString() +
  //     Random().nextInt(99999).toString();

  /// 消息所属会话id
  String? conversationId;

  /// 消息发送方
  String? from;

  /// 消息接收方
  String? to;

  /// 发送进度 0-100
  int progress;

  /// 消息本地时间，毫秒
  int localTime;

  /// 消息的服务器时间，毫秒
  int serverTime;

  /// 消息是否收到已送达回执
  bool hasDeliverAck;

  /// 消息是否发送/收到已读回执
  bool hasReadAck;

  /// 是否已读
  bool hasRead;

  /// 消息类型
  EMMessageChatType chatType;

  /// 消息方向
  EMMessageDirection direction;

  /// 消息状态
  EMMessageStatus status;

  /// 消息扩展
  Map<String, dynamic> attributes;

  /// 消息实体
  EMMessageBody? body;

  /// 消息发送方是否当前登录用户
  bool get isFromMe =>
      from != null &&
      EMClient().currentUsername != null &&
      from == EMClient().currentUsername;

  /// 消息接收方是否当前登录用户
  bool get isToMe =>
      to != null &&
      EMClient().currentUsername != null &&
      to == EMClient().currentUsername;

  /// 构造接收的消息
  EMMessage.createReceiveMessage({
    String? msgId,
    this.conversationId,
    this.from,
    this.to,
    int? localTime,
    int? serverTime,
    this.hasDeliverAck = false,
    this.hasReadAck = false,
    this.hasRead = false,
    this.chatType = EMMessageChatType.Chat,
    this.direction = EMMessageDirection.RECEIVE,
    this.status = EMMessageStatus.CREATE,
    this.attributes = const <String, dynamic>{},
    required this.body,
  })  : msgId = msgId ??
            DateTime.now().millisecondsSinceEpoch.toString() +
                Random().nextInt(99999).toString(),
        progress = 100,
        localTime = localTime ?? DateTime.now().millisecondsSinceEpoch,
        serverTime = serverTime ?? DateTime.now().millisecondsSinceEpoch;

  /// 构造发送的消息
  EMMessage.createSendMessage({
    String? msgId,
    required this.to,
    int? localTime,
    int? serverTime,
    this.hasDeliverAck = false,
    this.hasReadAck = false,
    this.hasRead = true,
    this.chatType = EMMessageChatType.Chat,
    this.direction = EMMessageDirection.SEND,
    this.status = EMMessageStatus.CREATE,
    this.attributes = const <String, dynamic>{},
    required this.body,
  })  : msgId = msgId ??
            DateTime.now().millisecondsSinceEpoch.toString() +
                Random().nextInt(99999).toString(),
        from = EMClient().currentUsername,
        conversationId = to,
        progress = 0,
        localTime = localTime ?? DateTime.now().millisecondsSinceEpoch,
        serverTime = serverTime ?? DateTime.now().millisecondsSinceEpoch;

  /// 移除消息
  void dispose() {
    removeMessageStatusListener();
  }

  /// 发送消息错误回调
  Future<void> _onMessageError(Map<String, dynamic>? map) async {
    if (map != null) {
      EMLog.v('发送失败 -- $map');
      final _msg = EMMessage.fromJson(map['message'] as Map<String, dynamic>?);
      msgId = _msg.msgId;
      status = _msg.status;
      body = _msg.body;
      _listener
          ?.onError(EMError.fromJson(map['error'] as Map<String, dynamic>?));
    }
  }

  /// 发送消息进度回调
  Future<void> _onMessageProgressChanged(Map<String, dynamic>? map) async {
    if (map != null) {
      EMLog.v('发送 -- msg_id: $msgId ${map['progress']}');
      progress = (map['progress'] ?? 0) as int;
      _listener?.onProgress(progress);
    }
  }

  /// 发送消息成功回调
  Future<void> _onMessageSuccess(Map<String, dynamic>? map) async {
    if (map != null) {
      EMLog.v('发送成功 -- ${toString()}');
      progress = 100;
      final _msg = EMMessage.fromJson(map['message'] as Map<String, dynamic>?);
      msgId = _msg.msgId;
      status = _msg.status;
      body = _msg.body;
      _listener?.onSuccess();
    }
  }

  /// 发送消息已读回调
  Future<void> _onMessageReadAck(Map<String, dynamic>? map) async {
    if (map != null) {
      EMLog.v('消息已读 -- msg_id: $msgId');
      final _msg = EMMessage.fromJson(map);
      hasReadAck = _msg.hasReadAck;
      _listener?.onReadAck();
    }
  }

  /// 发送消息已送达回调
  Future<void> _onMessageDeliveryAck(Map<String, dynamic>? map) async {
    final _msg = EMMessage.fromJson(map);
    hasDeliverAck = _msg.hasDeliverAck;
    _listener?.onDeliveryAck();
  }

  /// 发送消息状态回调
  Future<void> _onMessageStatusChanged(Map<String, dynamic>? map) async {
    final _msg = EMMessage.fromJson(map);
    status = _msg.status;
    progress = status == EMMessageStatus.SUCCESS ? 100 : progress;
    _listener?.onStatusChanged();
  }

  /// 构造发送的文字消息
  EMMessage.createTxtSendMessage({
    required String username,
    String content = "",
    EMMessageChatType chatType = EMMessageChatType.Chat,
  }) : this.createSendMessage(
          to: username,
          chatType: chatType,
          body: EMTextMessageBody(content: content),
        );

  /// 构造发送的文件消息
  EMMessage.createFileSendMessage({
    required String username,
    required String filePath,
    EMMessageChatType chatType = EMMessageChatType.Chat,
    String displayName = '',
  }) : this.createSendMessage(
          to: username,
          chatType: chatType,
          body: EMFileMessageBody(
            localPath: filePath,
            displayName: displayName,
          ),
        );

  /// 构造发送的图片消息
  EMMessage.createImageSendMessage({
    required String username,
    required String filePath,
    String displayName = '',
    String thumbnailLocalPath = '',
    bool sendOriginalImage = false,
    double width = 0,
    double height = 0,
    EMMessageChatType chatType = EMMessageChatType.Chat,
  }) : this.createSendMessage(
          to: username,
          chatType: chatType,
          body: EMImageMessageBody(
            localPath: filePath,
            displayName: displayName,
            thumbnailLocalPath: thumbnailLocalPath,
            sendOriginalImage: sendOriginalImage,
            width: width,
            height: height,
          ),
        );

  /// 构造发送的视频消息
  EMMessage.createVideoSendMessage({
    required String username,
    required String filePath,
    String displayName = '',
    int duration = 0,
    String thumbnailLocalPath = '',
    double width = 0,
    double height = 0,
    EMMessageChatType chatType = EMMessageChatType.Chat,
  }) : this.createSendMessage(
          to: username,
          chatType: chatType,
          body: EMVideoMessageBody(
            localPath: filePath,
            displayName: displayName,
            duration: duration,
            thumbnailLocalPath: thumbnailLocalPath,
            width: width,
            height: height,
          ),
        );

  /// 构造发送的音频消息
  EMMessage.createVoiceSendMessage({
    required String username,
    required String filePath,
    int duration = 0,
    String displayName = '',
    EMMessageChatType chatType = EMMessageChatType.Chat,
  }) : this.createSendMessage(
          to: username,
          chatType: chatType,
          body: EMVoiceMessageBody(
            localPath: filePath,
            duration: duration,
            displayName: displayName,
          ),
        );

  /// 构造发送的位置消息
  EMMessage.createLocationSendMessage({
    required String username,
    required double latitude,
    required double longitude,
    String address = '',
    EMMessageChatType chatType = EMMessageChatType.Chat,
  }) : this.createSendMessage(
          to: username,
          chatType: chatType,
          body: EMLocationMessageBody(
            latitude: latitude,
            longitude: longitude,
            address: address,
          ),
        );

  /// 构造发送的cmd消息
  EMMessage.createCmdSendMessage({
    required String username,
    required String action,
    EMMessageChatType chatType = EMMessageChatType.Chat,
  }) : this.createSendMessage(
          chatType: chatType,
          to: username,
          body: EMCmdMessageBody(action: action),
        );

  /// 构造发送的自定义消息
  EMMessage.createCustomSendMessage({
    required String username,
    required String event,
    Map<String, dynamic>? params,
    EMMessageChatType chatType = EMMessageChatType.Chat,
  }) : this.createSendMessage(
          chatType: chatType,
          to: username,
          body: EMCustomMessageBody(event: event, params: params),
        );

  /// 消息状态监听器
  static EMMessageStatusListener? _listener;

  /// 设置消息监听器
  void addMessageStatusListener(EMMessageStatusListener listener) {
    removeMessageStatusListener();
    _listener = listener;
    MessageCallBackManager().addMessage(this);
  }

  /// 移除消息监听器
  void removeMessageStatusListener() {
    _listener = null;
    MessageCallBackManager().removeMessage(this);
  }

  /// 序列化为 [Map]
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['from'] = from;
    data['to'] = to;
    data['body'] = body?.toJson();
    data['attributes'] = attributes;
    data['direction'] = direction == EMMessageDirection.SEND ? 'send' : 'rec';
    data['hasRead'] = hasRead;
    data['hasReadAck'] = hasReadAck;
    data['hasDeliverAck'] = hasDeliverAck;
    data['msgId'] = msgId;
    data['conversationId'] = conversationId ?? to;
    data['chatType'] = chatTypeToInt(chatType);
    data['localTime'] = localTime;
    data['serverTime'] = serverTime;
    data['status'] = _chatStatusToInt(status);
    return data;
  }

  /// 序列化为 [EMMessage]
  factory EMMessage.fromJson(Map<String, dynamic>? map) {
    final _from = map?['from'] as String?;
    final _status = _chatStatusFromInt((map?['status'] ?? 0) as int);
    final _msg = EMMessage(
      to: map?['to'] as String?,
      from: _from,
      body: _bodyFromMap(map?['body'] as Map<String, dynamic>?),
      attributes:
          (map?['attributes'] ?? <String, dynamic>{}) as Map<String, dynamic>,
      direction: map?['direction'] == 'send'
          ? EMMessageDirection.SEND
          : EMMessageDirection.RECEIVE,
      hasRead: map?.boolValue('hasRead') ?? false,
      hasReadAck: map?.boolValue('hasReadAck') ?? false,
      hasDeliverAck: map?.boolValue('hasDeliverAck') ?? false,
      msgId: map?['msgId'] as String?,
      conversationId: map?['conversationId'] as String?,
      chatType: chatTypeFromInt((map?['chatType'] ?? 0) as int),
      localTime:
          (map?['localTime'] ?? DateTime.now().millisecondsSinceEpoch) as int,
      serverTime:
          (map?['serverTime'] ?? DateTime.now().millisecondsSinceEpoch) as int,
      status: _status,
    )..progress = _status == EMMessageStatus.SUCCESS ? 100 : 0;
    return _msg;
  }

  /// 消息类型 [EMMessageChatType] 转 [int]
  static int chatTypeToInt(EMMessageChatType type) {
    if (type == EMMessageChatType.ChatRoom) {
      return 2;
    } else if (type == EMMessageChatType.GroupChat) {
      return 1;
    } else {
      return 0;
    }
  }

  /// 消息类型 [int] 转 [EMMessageChatType]
  static EMMessageChatType chatTypeFromInt(int type) {
    if (type == 2) {
      return EMMessageChatType.ChatRoom;
    } else if (type == 1) {
      return EMMessageChatType.GroupChat;
    } else {
      return EMMessageChatType.Chat;
    }
  }

  /// 消息状态类型 [EMMessageStatus] 转 [int]
  static int _chatStatusToInt(EMMessageStatus status) {
    if (status == EMMessageStatus.FAIL) {
      return 3;
    } else if (status == EMMessageStatus.SUCCESS) {
      return 2;
    } else if (status == EMMessageStatus.PROGRESS) {
      return 1;
    } else {
      return 0;
    }
  }

  /// 消息状态类型 [int] 转 [EMMessageStatus]
  static EMMessageStatus _chatStatusFromInt(int status) {
    if (status == 3) {
      return EMMessageStatus.FAIL;
    } else if (status == 2) {
      return EMMessageStatus.SUCCESS;
    } else if (status == 1) {
      return EMMessageStatus.PROGRESS;
    } else {
      return EMMessageStatus.CREATE;
    }
  }

  /// 消息实体 [Map] 转 [EMMessageBody]
  static EMMessageBody? _bodyFromMap(Map<String, dynamic>? map) {
    EMMessageBody? body;
    if (map != null) {
      switch (map['type']) {
        case 'txt':
          body = EMTextMessageBody.fromJson(map);
          break;
        case 'loc':
          body = EMLocationMessageBody.fromJson(map);
          break;
        case 'cmd':
          body = EMCmdMessageBody.fromJson(map);
          break;
        case 'custom':
          body = EMCustomMessageBody.fromJson(map);
          break;
        case 'file':
          body = EMFileMessageBody.fromJson(map);
          break;
        case 'img':
          body = EMImageMessageBody.fromJson(map);
          break;
        case 'video':
          body = EMVideoMessageBody.fromJson(map);
          break;
        case 'voice':
          body = EMVoiceMessageBody.fromJson(map);
          break;
        default:
          break;
      }
    }
    return body;
  }

  @override
  String toString() => toJson().toString();
}

/// 消息实体虚类
abstract class EMMessageBody {
  /// 构造
  EMMessageBody({required this.type});

  /// 序列化为 [Map]
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type'] = EMMessageBody.bodyTypeToTypeStr(type);
    return data;
  }

  /// 序列化为 [EMMessageBody]
  EMMessageBody.fromJson(this.type);

  ///
  @override
  String toString() => toJson().toString();

  /// 消息实体类型
  EMMessageBodyType type;

  /// 消息实体类型 [EMMessageBodyType] 转 [String]
  static String bodyTypeToTypeStr(EMMessageBodyType type) {
    switch (type) {
      case EMMessageBodyType.TXT:
        return 'txt';
      case EMMessageBodyType.LOCATION:
        return 'loc';
      case EMMessageBodyType.CMD:
        return 'cmd';
      case EMMessageBodyType.CUSTOM:
        return 'custom';
      case EMMessageBodyType.FILE:
        return 'file';
      case EMMessageBodyType.IMAGE:
        return 'img';
      case EMMessageBodyType.VIDEO:
        return 'video';
      case EMMessageBodyType.VOICE:
        return 'voice';
    }
  }
}

/// 文本消息类
class EMTextMessageBody extends EMMessageBody {
  /// 构造
  EMTextMessageBody({
    this.content,
  }) : super(type: EMMessageBodyType.TXT);

  /// 序列化为 [EMTextMessageBody]
  EMTextMessageBody.fromJson(Map<String, dynamic>? map)
      : super.fromJson(EMMessageBodyType.TXT) {
    if (map != null) {
      content = (map['content'] ?? '') as String;
    }
  }

  /// 序列化为 [Map]
  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = super.toJson();
    data['content'] = content;
    return data;
  }

  /// 文本
  String? content;
}

/// 位置消息类
class EMLocationMessageBody extends EMMessageBody {
  /// 构造
  EMLocationMessageBody({
    this.latitude,
    this.longitude,
    this.address,
  }) : super(type: EMMessageBodyType.LOCATION);

  /// 序列化为 [EMLocationMessageBody]
  EMLocationMessageBody.fromJson(Map<String, dynamic>? map)
      : super.fromJson(EMMessageBodyType.LOCATION) {
    if (map != null) {
      address = map['address'] as String?;
      latitude = map['latitude'] as double?;
      longitude = map['longitude'] as double?;
    }
  }

  /// 序列化为 [Map]
  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = super.toJson();
    data['address'] = address;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    return data;
  }

  /// 地址
  String? address;

  /// 纬度
  double? latitude;

  /// 经纬度
  double? longitude;
}

/// 文件消息类
class EMFileMessageBody extends EMMessageBody {
  /// 构造
  EMFileMessageBody({
    this.localPath,
    this.displayName,
    EMMessageBodyType type = EMMessageBodyType.FILE,
  }) : super(type: type);

  /// 序列化为 [EMFileMessageBody]
  EMFileMessageBody.fromJson(Map<String, dynamic>? map,
      {EMMessageBodyType type = EMMessageBodyType.FILE})
      : super.fromJson(type) {
    if (map != null) {
      secret = map['secret'] as String?;
      remotePath = map['remotePath'] as String?;
      fileSize = map['fileSize'] as int?;
      localPath = map['localPath'] as String?;
      displayName = map['displayName'] as String?;
      fileStatus = EMFileMessageBody.downloadStatusFromInt(
        (map['fileStatus'] ?? 3) as int,
      );
    }
  }

  /// 序列化为 [Map]
  @override
  Map<String, dynamic> toJson() {
    final data = super.toJson();
    data['secret'] = secret;
    data['remotePath'] = remotePath;
    data['fileSize'] = fileSize ?? 0;
    data['localPath'] = localPath;
    data['displayName'] = displayName ?? '';
    data['fileStatus'] = EMFileMessageBody.downloadStatusToInt(
        fileStatus ?? EMDownloadStatus.PENDING);
    return data;
  }

  /// 本地路径
  String? localPath;

  /// 秘钥
  String? secret;

  /// 远端路径
  String? remotePath;

  /// 下载状态
  EMDownloadStatus? fileStatus;

  /// 文件大小
  int? fileSize;

  /// 文件名称
  String? displayName;

  /// 下载状态 [EMDownloadStatus] 转 [int]
  static int downloadStatusToInt(EMDownloadStatus status) {
    if (status == EMDownloadStatus.DOWNLOADING) {
      return 0;
    } else if (status == EMDownloadStatus.SUCCESS) {
      return 1;
    } else if (status == EMDownloadStatus.FAILED) {
      return 2;
    } else {
      return 3;
    }
  }

  /// 下载状态 [int] 转 [EMDownloadStatus]
  static EMDownloadStatus downloadStatusFromInt(int status) {
    if (status == 0) {
      return EMDownloadStatus.DOWNLOADING;
    } else if (status == 1) {
      return EMDownloadStatus.SUCCESS;
    } else if (status == 2) {
      return EMDownloadStatus.FAILED;
    } else {
      return EMDownloadStatus.PENDING;
    }
  }
}

/// 图片消息类，继承自文件消息类
class EMImageMessageBody extends EMFileMessageBody {
  /// 构造
  EMImageMessageBody({
    String? localPath,
    String? displayName,
    this.thumbnailLocalPath,
    this.sendOriginalImage = false,
    this.width,
    this.height,
  }) : super(
          localPath: localPath,
          displayName: displayName,
          type: EMMessageBodyType.IMAGE,
        );

  /// 序列化为 [EMImageMessageBody]
  EMImageMessageBody.fromJson(Map<String, dynamic>? map)
      : super.fromJson(map, type: EMMessageBodyType.IMAGE) {
    if (map != null) {
      thumbnailLocalPath = map['thumbnailLocalPath'] as String?;
      thumbnailRemotePath = map['thumbnailRemotePath'] as String?;
      thumbnailSecret = map['thumbnailSecret'] as String?;
      sendOriginalImage = map.boolValue('sendOriginalImage');
      height = ((map['height'] as num?) ?? 0).toDouble();
      width = ((map['width'] as num?) ?? 0).toDouble();
      thumbnailStatus = EMFileMessageBody.downloadStatusFromInt(
        (map['thumbnailStatus'] ?? 3) as int,
      );
    }
  }

  /// 序列化为 [Map]
  @override
  Map<String, dynamic> toJson() {
    final data = super.toJson();
    data['thumbnailLocalPath'] = thumbnailLocalPath;
    data['thumbnailRemotePath'] = thumbnailRemotePath;
    data['thumbnailSecret'] = thumbnailSecret;
    data['sendOriginalImage'] = sendOriginalImage;
    data['height'] = height;
    data['width'] = width;
    data['thumbnailStatus'] = EMFileMessageBody.downloadStatusToInt(
        thumbnailStatus ?? EMDownloadStatus.PENDING);
    return data;
  }

  /// 是否是原图
  bool? sendOriginalImage;

  /// 缩略图本地地址
  String? thumbnailLocalPath;

  /// 缩略图服务器地址
  String? thumbnailRemotePath;

  /// 缩略图秘钥
  String? thumbnailSecret;

  /// 缩略图下载状态
  EMDownloadStatus? thumbnailStatus;

  /// 缩略图宽
  double? width;

  /// 缩略图高
  double? height;
}

/// 视频消息类，继承自文件消息类
class EMVideoMessageBody extends EMFileMessageBody {
  /// 构造
  EMVideoMessageBody({
    String? localPath,
    String? displayName,
    this.duration,
    this.thumbnailLocalPath,
    this.height,
    this.width,
  }) : super(
          localPath: localPath,
          displayName: displayName,
          type: EMMessageBodyType.VIDEO,
        );

  /// 序列化为 [EMVideoMessageBody]
  EMVideoMessageBody.fromJson(Map<String, dynamic>? map)
      : super.fromJson(map, type: EMMessageBodyType.VIDEO) {
    if (map != null) {
      duration = map['duration'] as int?;
      thumbnailLocalPath = map['thumbnailLocalPath'] as String?;
      thumbnailRemotePath = map['thumbnailRemotePath'] as String?;
      thumbnailSecret = map['thumbnailSecret'] as String?;
      height = ((map['height'] as num?) ?? 0).toDouble();
      width = ((map['width'] as num?) ?? 0).toDouble();
      thumbnailStatus = EMFileMessageBody.downloadStatusFromInt(
        (map['thumbnailStatus'] ?? 3) as int,
      );
    }
  }

  /// 序列化为 [Map]
  @override
  Map<String, dynamic> toJson() {
    final data = super.toJson();
    data['duration'] = duration;
    data['thumbnailLocalPath'] = thumbnailLocalPath;
    data['thumbnailRemotePath'] = thumbnailRemotePath;
    data['thumbnailSecret'] = thumbnailSecret;
    data['height'] = height;
    data['width'] = width;
    data['thumbnailStatus'] = EMFileMessageBody.downloadStatusToInt(
        thumbnailStatus ?? EMDownloadStatus.PENDING);
    return data;
  }

  /// 时长。秒
  int? duration;

  /// 缩略图本地地址
  String? thumbnailLocalPath;

  /// 缩略图服务器地址
  String? thumbnailRemotePath;

  /// 缩略图秘钥
  String? thumbnailSecret;

  /// 缩略图下载状态
  EMDownloadStatus? thumbnailStatus;

  /// 缩略图宽
  double? width;

  /// 缩略图高
  double? height;
}

/// 语音消息类，继承自文件消息类
class EMVoiceMessageBody extends EMFileMessageBody {
  /// 构造
  EMVoiceMessageBody({
    String? localPath,
    String? displayName,
    this.duration,
  }) : super(
          localPath: localPath,
          displayName: displayName,
          type: EMMessageBodyType.VOICE,
        );

  /// 序列化为 [EMVoiceMessageBody]
  EMVoiceMessageBody.fromJson(Map<String, dynamic>? map)
      : super.fromJson(map, type: EMMessageBodyType.VOICE) {
    if (map != null) {
      duration = map['duration'] as int?;
    }
  }

  /// 序列化为 [Map]
  @override
  Map<String, dynamic> toJson() {
    final data = super.toJson();
    data['duration'] = duration;
    return data;
  }

  /// 时长, 秒
  int? duration;
}

/// 自命令消息类，继承自文本消息类
class EMCmdMessageBody extends EMMessageBody {
  /// 构造
  EMCmdMessageBody({required this.action, this.deliverOnlineOnly = false})
      : super(type: EMMessageBodyType.CMD);

  /// 序列化为 [EMCmdMessageBody]
  EMCmdMessageBody.fromJson(Map<String, dynamic>? map)
      : super.fromJson(EMMessageBodyType.CMD) {
    if (map != null) {
      action = map['action'] as String?;
      deliverOnlineOnly = map['deliverOnlineOnly'] as bool?;
    }
  }

  /// 序列化为 [Map]
  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = super.toJson();
    data['action'] = action;
    data['deliverOnlineOnly'] = deliverOnlineOnly;
    return data;
  }

  /// cmd 标识
  String? action;

  /// 只投在线
  bool? deliverOnlineOnly;
}

/// 自定义消息类，继承自文本消息类
class EMCustomMessageBody extends EMMessageBody {
  /// 构造
  EMCustomMessageBody({this.event, this.params})
      : super(type: EMMessageBodyType.CUSTOM);

  /// 序列化为 [EMCustomMessageBody]
  EMCustomMessageBody.fromJson(Map<String, dynamic>? map)
      : super.fromJson(EMMessageBodyType.CUSTOM) {
    if (map != null) {
      event = map['event'] as String?;
      params = (map['params'] as Map<String, dynamic>?)?.cast<String, dynamic>();
    }
  }

  /// 序列化为 [Map]
  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = super.toJson();
    data['event'] = event;
    data['params'] = params;
    return data;
  }

  /// 自定义事件key
  String? event;

  /// 附加参数
  Map<String, dynamic>? params;
}
