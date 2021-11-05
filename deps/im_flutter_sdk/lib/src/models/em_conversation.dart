// ignore_for_file: constant_identifier_names

import 'package:flutter/services.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';
import 'package:im_flutter_sdk/src/models/em_error.dart';
import 'package:im_flutter_sdk/src/models/em_message.dart';

import '../em_sdk_method.dart';
import '../tools/em_extension.dart';

/// 消息类型
enum EMConversationType {
  /// 单聊消息
  Chat,

  /// 群聊消息
  GroupChat,

  /// 聊天室消息
  ChatRoom,
}

/// 搜索方向
enum EMMessageSearchDirection {
  /// 上
  Up,

  /// 下
  Down
}

/// 消息属性
class EMConversation {
  /// 构造
  EMConversation();

  /// 构造
  EMConversation._private();

  /// 序列化为 [EMConversation]
  factory EMConversation.fromJson(Map<String, dynamic>? map) {
    if (map == null) return EMConversation();
    final ext = (map['ext'] ?? <String, dynamic>{}) as Map<String, dynamic>;
    String? name;
    if (ext['con_name'] != null) {
      name = (ext['con_name'] ?? '') as String;
      ext.remove('con_name');
    }

    return EMConversation._private()
      ..type = typeFromInt((map['type'] ?? 0) as int)
      ..id = map['con_id'] as String?
      .._unreadCount = (map['unreadCount'] ?? 0) as int
      .._ext = ext
      .._name = name ?? ''
      .._latestMessage = map['latestMessage'] != null
          ? EMMessage.fromJson(map['latestMessage'] as Map<String, dynamic>?)
          : null
      .._lastReceivedMessage = map['lastReceivedMessage'] != null
          ? EMMessage.fromJson(
              map['lastReceivedMessage'] as Map<String, dynamic>?)
          : null;
  }

  /// 序列化为 [Map]
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['type'] = typeToInt(type);
    data['con_id'] = id;
    return data;
  }

  ///
  String? id;

  ///
  EMConversationType type = EMConversationType.Chat;

  int _unreadCount = 0;
  Map<String, dynamic>? _ext;
  String? _name;
  EMMessage? _latestMessage;
  EMMessage? _lastReceivedMessage;

  ///
  static int typeToInt(EMConversationType type) {
    switch (type) {
      case EMConversationType.Chat:
        return 0;
      case EMConversationType.GroupChat:
        return 1;
      case EMConversationType.ChatRoom:
        return 2;
      default:
        return 0;
    }
  }

  ///
  static EMConversationType typeFromInt(int type) {
    switch (type) {
      case 0:
        return EMConversationType.Chat;
      case 1:
        return EMConversationType.GroupChat;
      case 2:
        return EMConversationType.ChatRoom;
      default:
        return EMConversationType.Chat;
    }
  }
}

/// [EMConversation] 扩展
extension EMConversationExtension on EMConversation {
  static const MethodChannel _emConversationChannel =
      MethodChannel('com.easemob.im/em_conversation', JSONMethodCodec());

  /// 未读消息数量
  int get unreadCount {
    return _unreadCount;
  }

  /// 最新消息
  EMMessage? get latestMessage {
    return _latestMessage;
  }

  /// 最后收到的消息
  EMMessage? get lastReceivedMessage {
    return _lastReceivedMessage;
  }

  /// 名称
  String get name {
    if (_name != null && _name!.isNotEmpty) {
      return _name!;
    } else {
      return id ?? '';
    }
  }

  set name(String name) {
    _name = name;
    _syncNameToNative();
  }

  ///
  Map<String, dynamic>? get ext => _ext;

  ///
  set ext(Map<String, dynamic>? map) {
    _ext = map;
    _syncExtToNative();
  }

  Future<void> _syncNameToNative() async {
    final req = toJson();
    req['con_name'] = _name ?? '';
    await _emConversationChannel.invokeMethod<void>(
        EMSDKMethod.syncConversationName, req);
  }

  Future<void> _syncExtToNative() async {
    final req = toJson();
    req['ext'] = _ext ?? '';
    await _emConversationChannel.invokeMethod<void>(
        EMSDKMethod.syncConversationExt, req);
  }

  /// 根据消息id设置消息已读，如果消息不属于当前会话则设置无效
  Future<bool> markMessageAsRead(String messageId) async {
    final req = toJson();
    req['msg_id'] = messageId;
    final result = await _emConversationChannel
        .invokeMethod<Map<String, dynamic>>(EMSDKMethod.markMessageAsRead, req);
    EMError.hasErrorFromResult(result);
    return result != null && result.boolValue(EMSDKMethod.markMessageAsRead);
  }

  /// 设置当前会话中所有消息为已读
  Future<void> markAllMessagesAsRead() async {
    final result =
        await _emConversationChannel.invokeMethod<Map<String, dynamic>>(
            EMSDKMethod.markAllMessagesAsRead, toJson());
    EMError.hasErrorFromResult(result);
  }

  /// 插入消息，插入的消息会根据消息时间插入到对应的位置
  Future<bool> insertMessage(EMMessage message) async {
    final req = toJson();
    req['msg'] = message.toJson();
    final result = await _emConversationChannel
        .invokeMethod<Map<String, dynamic>>(EMSDKMethod.insertMessage, req);
    EMError.hasErrorFromResult(result);
    return result != null && result.boolValue(EMSDKMethod.insertMessage);
  }

  /// 添加消息，添加的消息会添加到最后一条消息的位置
  Future<bool> appendMessage(EMMessage message) async {
    final req = toJson();
    req['msg'] = message.toJson();
    final result = await _emConversationChannel
        .invokeMethod<Map<String, dynamic>>(EMSDKMethod.appendMessage, req);
    return result != null && result.boolValue(EMSDKMethod.appendMessage);
  }

  /// 更新消息
  Future<bool> updateMessage(EMMessage message) async {
    final req = toJson();
    req['msg'] = message.toJson();
    final result =
        await _emConversationChannel.invokeMethod<Map<String, dynamic>>(
            EMSDKMethod.updateConversationMessage, req);
    EMError.hasErrorFromResult(result);
    return result != null &&
        result.boolValue(EMSDKMethod.updateConversationMessage);
  }

  /// 根据消息id [messageId] 删除消息
  Future<bool> deleteMessage(String messageId) async {
    final req = toJson();
    req['msg_id'] = messageId;
    final result = await _emConversationChannel
        .invokeMethod<Map<String, dynamic>>(EMSDKMethod.removeMessage, req);
    EMError.hasErrorFromResult(result);
    return result != null && result.boolValue(EMSDKMethod.removeMessage);
  }

  /// 删除当前会话中所有消息
  Future<bool> deleteAllMessages() async {
    final result =
        await _emConversationChannel.invokeMethod<Map<String, dynamic>>(
            EMSDKMethod.clearAllMessages, toJson());
    EMError.hasErrorFromResult(result);
    return result != null && result.boolValue(EMSDKMethod.clearAllMessages);
  }

  /// 根据消息id获取消息，如果消息id不属于当前会话，则无法获取到
  Future<EMMessage?> loadMessage(String messageId) async {
    final req = toJson();
    req['msg_id'] = messageId;
    final result = await _emConversationChannel
        .invokeMethod<Map<String, dynamic>>(EMSDKMethod.loadMsgWithId, req);
    EMError.hasErrorFromResult(result);
    if (result != null) {
      return EMMessage.fromJson(
          result[EMSDKMethod.loadMsgWithId] as Map<String, dynamic>?);
    }
  }

  /// 根据类型获取当前会话汇总的消息
  Future<List<EMMessage>> loadMessagesWithMsgType({
    required EMMessageBodyType type,
    int timestamp = -1,
    int count = 20,
    String? sender,
    EMMessageSearchDirection direction = EMMessageSearchDirection.Up,
  }) async {
    final req = toJson();
    req['type'] = EMMessageBody.bodyTypeToTypeStr(type);
    req['timestamp'] = timestamp;
    req['count'] = count;
    req['sender'] = sender;
    req['direction'] = direction == EMMessageSearchDirection.Up ? "up" : "down";

    final result =
        await _emConversationChannel.invokeMethod<Map<String, dynamic>>(
            EMSDKMethod.loadMsgWithMsgType, req);
    EMError.hasErrorFromResult(result);

    final msgList = <EMMessage>[];
    if (result != null) {
      (result[EMSDKMethod.loadMsgWithMsgType] as List<Map<String, dynamic>>?)
          ?.map((element) {
        msgList.add(EMMessage.fromJson(element));
      });
    }
    return msgList;
  }

  /// 根据起始消息id获取消息
  Future<List<EMMessage>> loadMessages({
    String startMsgId = '',
    int loadCount = 20,
    EMMessageSearchDirection direction = EMMessageSearchDirection.Up,
  }) async {
    final _req = toJson();
    _req["startId"] = startMsgId;
    _req['count'] = loadCount;
    _req['direction'] =
        direction == EMMessageSearchDirection.Up ? "up" : "down";
    EMLog.v('loadMessages: req($_req)');
    final _result =
        await _emConversationChannel.invokeMethod<Map<String, dynamic>>(
            EMSDKMethod.loadMsgWithStartId, _req);
    EMLog.v('loadMessages : result($_result)');
    EMError.hasErrorFromResult(_result);
    final msgList = <EMMessage>[];
    if (_result != null) {
      for (final v in (_result[EMSDKMethod.loadMsgWithStartId] ?? <dynamic>[])
          as List<dynamic>) {
        msgList.add(EMMessage.fromJson(v as Map<String, dynamic>?));
      }
    }
    return msgList;
  }

  ///
  Future<List<EMMessage>> loadMessagesWithKeyword({
    required String keywords,
    int timestamp = -1,
    int count = 20,
    String? sender,
    EMMessageSearchDirection direction = EMMessageSearchDirection.Up,
  }) async {
    final req = toJson();
    req["keywords"] = keywords;
    req['count'] = count;
    req['sender'] = sender;
    req['timestamp'] = timestamp;
    req['direction'] = direction == EMMessageSearchDirection.Up ? "up" : "down";

    final result =
        await _emConversationChannel.invokeMethod<Map<String, dynamic>>(
            EMSDKMethod.loadMsgWithKeywords, req);

    EMError.hasErrorFromResult(result);

    final msgList = <EMMessage>[];
    if (result != null) {
      (result[EMSDKMethod.loadMsgWithKeywords] as List<Map<String, dynamic>>?)
          ?.map((element) {
        msgList.add(EMMessage.fromJson(element));
      });
    }
    return msgList;
  }

  ///
  Future<List<EMMessage>> loadMessagesFromTime({
    required int startTime,
    required int endTime,
    int count = 20,
  }) async {
    final req = toJson();
    req["startTime"] = startTime;
    req['endTime'] = endTime;
    req['count'] = count;

    final result = await _emConversationChannel
        .invokeMethod<Map<String, dynamic>>(EMSDKMethod.loadMsgWithTime, req);

    EMError.hasErrorFromResult(result);

    final msgList = <EMMessage>[];
    if (result != null) {
      (result[EMSDKMethod.loadMsgWithTime] as List<Map<String, dynamic>>?)
          ?.map((element) {
        msgList.add(EMMessage.fromJson(element));
      });
    }
    return msgList;
  }

  ///
  Future<EMUserInfo?> getUserInfo() async {
    if (type == EMConversationType.Chat && id != null) {
      final _result =
          await EMClient().userInfoManager.fetchUserInfoByUserId(<String>[id!]);
      if (_result != null && _result.isNotEmpty) {
        return _result.first;
      }
    }
  }

  ///
  Future<EMGroup?> getGroupInfo() async {
    if (type != EMConversationType.Chat && id != null) {
      return EMClient().groupManager.getGroup(id!);
    }
  }
}
