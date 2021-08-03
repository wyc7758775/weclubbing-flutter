import "dart:async";

import 'package:flutter/services.dart';

import 'em_sdk_method.dart';
import 'models/em_conversation.dart';
import 'models/em_cursor_result.dart';
import 'models/em_error.dart';
import 'models/em_message.dart';
import 'tools/em_extension.dart';
import 'tools/em_log.dart';

/// 聊天（消息）管理器类
class EMChatManager {
  /// 通道前缀
  static const _channelPrefix = 'com.easemob.im';

  /// 通道实例
  static const MethodChannel _channel =
      MethodChannel('$_channelPrefix/em_chat_manager', JSONMethodCodec());

  /// 单例
  static EMChatManager? _singleton;

  /// 单例
  factory EMChatManager() {
    _singleton ??= EMChatManager._();
    return _singleton!;
  }

  /// 构造
  EMChatManager._() {
    Future<void> _emChatManagerCall(MethodCall call) async {
      EMLog.v('EMChatManager: ${call.toString()}');
      final dynamic _argMap = call.arguments;
      if (call.method == EMSDKMethod.onMessagesReceived) {
        return _onMessagesReceived(_argMap as List?);
      } else if (call.method == EMSDKMethod.onCmdMessagesReceived) {
        return _onCmdMessagesReceived(_argMap as List?);
      } else if (call.method == EMSDKMethod.onMessagesRead) {
        return _onMessagesRead(_argMap as List?);
      } else if (call.method == EMSDKMethod.onMessagesDelivered) {
        return _onMessagesDelivered(_argMap as List?);
      } else if (call.method == EMSDKMethod.onMessagesRecalled) {
        return _onMessagesRecalled(_argMap as List?);
      } else if (call.method == EMSDKMethod.onConversationUpdate) {
        return _onConversationsUpdate(_argMap as Map<String, dynamic>?);
      } else if (call.method == EMSDKMethod.onConversationHasRead) {
        return _onConversationHasRead(_argMap as Map<String, dynamic>?);
      }
    }

    _channel.setMethodCallHandler(_emChatManagerCall);
  }

  /// 消息监听集合
  final _messageListeners = <EMChatManagerListener>[];

  /// 发送消息
  ///
  /// 参数
  ///
  /// [message] 消息
  ///
  /// 返回
  ///
  /// [message] 消息
  ///
  Future<EMMessage> sendMessage(EMMessage message) async {
    message.status = EMMessageStatus.PROGRESS;
    EMLog.v('sendMessage: ${message.toString()}');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.sendMessage, message.toJson());
    EMLog.v('sendMessage result: $_result');
    EMError.hasErrorFromResult(_result);
    final _msg = EMMessage.fromJson(
        _result?[EMSDKMethod.sendMessage] as Map<String, dynamic>?);
    message.from = _msg.from;
    message.to = _msg.to;
    message.status = _msg.status;
    return message;
  }

  /// 重发消息
  ///
  /// 参数
  ///
  /// [message] 消息
  ///
  /// 返回
  ///
  /// [message] 消息
  ///
  Future<EMMessage> resendMessage(EMMessage message) async {
    message.status = EMMessageStatus.PROGRESS;
    EMLog.v('resendMessage: ${message.toString()}');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.resendMessage, message.toJson());
    EMLog.v('resendMessage result: $_result');
    EMError.hasErrorFromResult(_result);
    final _msg = EMMessage.fromJson(
        _result?[EMSDKMethod.resendMessage] as Map<String, dynamic>?);
    message.from = _msg.from;
    message.to = _msg.to;
    message.status = _msg.status;
    return message;
  }

  /// 发送消息已读
  ///
  /// 参数
  ///
  /// [message] 消息
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<bool> ackMessageRead(EMMessage message) async {
    final _req = <String, dynamic>{"to": message.from, "msg_id": message.msgId};
    EMLog.v('ackMessageRead: req($_req), message(${message.toString()})');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.ackMessageRead, _req);
    EMLog.v('ackMessageRead result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null && _result.boolValue(EMSDKMethod.ackMessageRead);
  }

  /// 发送已读回执
  ///
  /// 参数
  ///
  /// [conversationId] 会话id
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<bool> ackConversationRead(String conversationId) async {
    final _req = <String, dynamic>{"con_id": conversationId};
    EMLog.v('ackConversationRead: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.ackConversationRead, _req);
    EMLog.v('ackConversationRead result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null &&
        _result.boolValue(EMSDKMethod.ackConversationRead);
  }

  /// 撤回发送的消息(增值服务), 默认时效为2分钟，超过2分钟无法撤回
  ///
  /// 参数
  ///
  /// [messageId] 消息id
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<bool> recallMessage(String messageId) async {
    final _req = <String, dynamic>{"msg_id": messageId};
    EMLog.v('recallMessage: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.recallMessage, _req);
    EMLog.v('recallMessage result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null && _result.boolValue(EMSDKMethod.recallMessage);
  }

  /// 通过[messageId]从db获取消息
  ///
  /// 参数
  ///
  /// [messageId] 消息id
  ///
  /// 返回
  ///
  /// [EMMessage] 消息
  ///
  Future<EMMessage> getMessage(String messageId) async {
    final _req = <String, dynamic>{"msg_id": messageId};
    EMLog.v('getMessage: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.getMessage, _req);
    EMLog.v('getMessage result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMMessage.fromJson(
        _result?[EMSDKMethod.getMessage] as Map<String, dynamic>?);
  }

  /// 获取会话
  ///
  /// 参数
  ///
  /// [conversationId] 会话id
  /// [type] 会话类型
  ///
  /// 返回
  ///
  /// [EMConversation] 会话
  ///
  Future<EMConversation> getConversation(
    String conversationId, {
    EMConversationType type = EMConversationType.Chat,
    bool createIfNeed = true,
  }) async {
    final _req = <String, dynamic>{
      "con_id": conversationId,
      "type": EMConversation.typeToInt(type),
      "createIfNeed": createIfNeed
    };
    EMLog.v('getConversation: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.getConversation, _req);
    EMLog.v('getConversation result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMConversation.fromJson(
        _result?[EMSDKMethod.getConversation] as Map<String, dynamic>?);
  }

  /// 将所有对话标记为已读
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<bool> markAllConversationsAsRead() async {
    EMLog.v('markAllConversationsAsRead');
    final _result = await _channel
        .invokeMethod<Map<String, dynamic>>(EMSDKMethod.markAllChatMsgAsRead);
    EMLog.v('markAllConversationsAsRead result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null &&
        _result.boolValue(EMSDKMethod.markAllChatMsgAsRead);
  }

  /// 获取未读消息的计数
  ///
  /// 返回
  ///
  /// [int] 未读消息数
  ///
  Future<int> getUnreadMessageCount() async {
    EMLog.v('getUnreadMessageCount');
    final _result = await _channel
        .invokeMethod<Map<String, dynamic>>(EMSDKMethod.getUnreadMessageCount);
    EMLog.v('getUnreadMessageCount result: $_result');
    EMError.hasErrorFromResult(_result);
    return (_result?[EMSDKMethod.getUnreadMessageCount] ?? 0) as int;
  }

  /// 更新消息
  ///
  /// 参数
  ///
  /// [message] 消息
  ///
  /// 返回
  ///
  /// [EMMessage] 消息
  ///
  Future<EMMessage> updateMessage(EMMessage message) async {
    final _req = <String, dynamic>{"message": message.toJson()};
    EMLog.v('updateMessage: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.updateChatMessage, _req);
    EMLog.v('updateMessage result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMMessage.fromJson(
        _result?[EMSDKMethod.updateChatMessage] as Map<String, dynamic>?);
  }

  /// 导入消息列表
  ///
  /// 参数
  ///
  /// [messages] 消息集合
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<bool> importMessages(List<EMMessage> messages) async {
    final list = <Map<String, dynamic>>[];
    for (final v in messages) {
      list.add(v.toJson());
    }
    final _req = <String, dynamic>{"messages": list};
    EMLog.v('importMessages: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.importMessages, _req);
    EMLog.v('importMessages result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null && _result.boolValue(EMSDKMethod.importMessages);
  }

  /// 下载附件
  ///
  /// 参数
  ///
  /// [message] 消息
  ///
  /// 返回
  ///
  /// [message] 消息
  ///
  Future<EMMessage> downloadAttachment(EMMessage message) async {
    EMLog.v('downloadAttachment');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.downloadAttachment, {"message": message.toJson()});
    EMLog.v('downloadAttachment result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMMessage.fromJson(
        _result?[EMSDKMethod.downloadAttachment] as Map<String, dynamic>?);
  }

  /// 下载缩略图
  ///
  /// 参数
  ///
  /// [message] 消息
  ///
  /// 返回
  ///
  /// [message] 消息
  ///
  Future<EMMessage> downloadThumbnail(EMMessage message) async {
    EMLog.v('downloadThumbnail');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.downloadThumbnail, {"message": message.toJson()});
    EMLog.v('downloadThumbnail result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMMessage.fromJson(
        _result?[EMSDKMethod.downloadThumbnail] as Map<String, dynamic>?);
  }

  /// 获取所有会话
  ///
  /// 返回
  ///
  /// [List] of [EMConversation] 会话列表
  ///
  Future<List<EMConversation>> loadAllConversations() async {
    EMLog.v('loadAllConversations');
    final _result = await _channel
        .invokeMethod<Map<String, dynamic>>(EMSDKMethod.loadAllConversations);
    EMLog.v('loadAllConversations result: $_result');
    EMError.hasErrorFromResult(_result);
    final list = <EMConversation>[];
    if (_result != null) {
      for (final v in (_result[EMSDKMethod.loadAllConversations] ?? <dynamic>[])
          as List) {
        list.add(EMConversation.fromJson(v as Map<String, dynamic>?));
      }
    }
    return list;
  }

  /// 从服务器获取会话
  ///
  /// 返回
  ///
  /// [List] of [EMConversation] 会话列表
  ///
  Future<List<EMConversation>> getConversationsFromServer() async {
    EMLog.v('getConversationsFromServer');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.getConversationsFromServer);
    EMLog.v('getConversationsFromServer result: $_result');
    EMError.hasErrorFromResult(_result);
    final list = <EMConversation>[];
    if (_result != null) {
      for (final v in (_result[EMSDKMethod.getConversationsFromServer] ??
          <dynamic>[]) as List) {
        list.add(EMConversation.fromJson(v as Map<String, dynamic>?));
      }
    }
    return list;
  }

  // 批量更新一组会话显示名称`Map`,`key`会话id, `value`对应名称,既conversation.name属性。
  // Future<bool> updateConversationsName(Map<String, String> nameMap) async {
  //   final _req = <String, dynamic>{"name_map": nameMap};
  //   final _result =
  //       await _channel.invokeMethod<Map<String, dynamic>(EMSDKMethod.updateConversationsName, _req);
  //   EMError.hasErrorFromResult(_result);
  //   return _result!=null && _result.boolValue(EMSDKMethod.updateConversationsName);
  // }

  /// 删除会话, 如果[deleteMessages]设置为true，则同时删除消息

  /// 从服务器获取会话
  ///
  /// 参数
  ///
  /// [conversationId] 会话id
  /// [deleteMessages] 是否删除会话消息
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<bool> deleteConversation(
    String conversationId, {
    bool deleteMessages = true,
  }) async {
    final _req = <String, dynamic>{
      "con_id": conversationId,
      "deleteMessages": deleteMessages
    };
    EMLog.v('deleteConversation: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.deleteConversation, _req);
    EMLog.v('deleteConversation result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null && _result.boolValue(EMSDKMethod.deleteConversation);
  }

  /// 在会话[conversationId]中提取历史消息，按[type]筛选
  /// 结果按每页[pageSize]分页，从[startMsgId]开始
  ///
  /// 参数
  ///
  /// [conversationId] 会话id
  /// [type] 会话类型
  /// [pageSize] 页数
  /// [startMsgId] 开始的消息id
  ///
  /// 返回
  ///
  /// [EMCursorResult] of [EMMessage] 结果
  ///
  Future<EMCursorResult<EMMessage>> fetchHistoryMessages(
    String conversationId, {
    EMConversationType type = EMConversationType.Chat,
    int pageSize = 20,
    String startMsgId = '',
  }) async {
    final _req = <String, dynamic>{};
    _req['con_id'] = conversationId;
    _req['type'] = EMConversation.typeToInt(type);
    _req['pageSize'] = pageSize;
    _req['startMsgId'] = startMsgId;
    EMLog.v('fetchHistoryMessages: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.fetchHistoryMessages, _req);
    EMLog.v('fetchHistoryMessages result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMCursorResult<EMMessage>.fromJson(
        _result?[EMSDKMethod.fetchHistoryMessages] as Map<String, dynamic>?,
        listItemFromJson: (dynamic value) =>
            EMMessage.fromJson(value as Map<String, dynamic>?));
  }

  /// 搜索包含[keywords]的消息
  ///
  /// 参数
  ///
  /// [keywords] 关键字
  /// [type] 会话类型
  /// [timeStamp] 起始时间
  /// [maxCount] 条数
  /// [from] 消息发送方id
  /// [direction] 方向
  ///
  /// 返回
  ///
  /// [List] of [EMMessage] 消息列表
  ///
  Future<List<EMMessage>> searchMsgFromDB(
    String keywords, [
    EMMessageChatType type = EMMessageChatType.Chat,
    int timeStamp = 0,
    int maxCount = 20,
    String from = '',
    EMMessageSearchDirection direction = EMMessageSearchDirection.Up,
  ]) async {
    final _req = <String, dynamic>{};
    _req['keywords'] = keywords;
    _req['type'] = EMMessage.chatTypeToInt(type);
    _req['timeStamp'] = timeStamp;
    _req['maxCount'] = maxCount;
    _req['from'] = from;
    _req['direction'] =
        direction == EMMessageSearchDirection.Up ? "up" : "down";
    EMLog.v('searchMsgFromDB: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.searchChatMsgFromDB, _req);
    EMLog.v('searchMsgFromDB result: $_result');
    EMError.hasErrorFromResult(_result);
    final list = <EMMessage>[];
    if (_result != null) {
      for (final v in (_result[EMSDKMethod.searchChatMsgFromDB] ?? <dynamic>[])
          as List) {
        list.add(EMMessage.fromJson(v as Map<String, dynamic>?));
      }
    }
    return list;
  }

  /// 添加消息监听 [listener]
  void addListener(EMChatManagerListener listener) {
    _messageListeners.add(listener);
  }

  /// 移除消息监听[listener]
  void removeListener(EMChatManagerListener listener) {
    _messageListeners.remove(listener);
  }

  /// 收到消息回调
  Future<void> _onMessagesReceived(List? messages) async {
    if (messages == null || messages.isEmpty) {
      return;
    }
    final messageList = <EMMessage>[];
    for (final message in messages) {
      messageList.add(EMMessage.fromJson(message as Map<String, dynamic>?));
    }
    for (final listener in _messageListeners) {
      listener.onMessagesReceived(messageList);
    }
  }

  /// 收到命令消息回调
  Future<void> _onCmdMessagesReceived(List? messages) async {
    if (messages == null || messages.isEmpty) {
      return;
    }
    final list = <EMMessage>[];
    for (final message in messages) {
      list.add(EMMessage.fromJson(message as Map<String, dynamic>?));
    }
    for (final listener in _messageListeners) {
      listener.onCmdMessagesReceived(list);
    }
  }

  /// 消息已读回调
  Future<void> _onMessagesRead(List? messages) async {
    if (messages == null || messages.isEmpty) {
      return;
    }
    final list = <EMMessage>[];
    for (final message in messages) {
      list.add(EMMessage.fromJson(message as Map<String, dynamic>?));
    }
    for (final listener in _messageListeners) {
      listener.onMessagesRead(list);
    }
  }

  /// 消息送达回调
  Future<void> _onMessagesDelivered(List? messages) async {
    if (messages == null || messages.isEmpty) {
      return;
    }
    final list = <EMMessage>[];
    for (final message in messages) {
      list.add(EMMessage.fromJson(message as Map<String, dynamic>?));
    }
    for (final listener in _messageListeners) {
      listener.onMessagesDelivered(list);
    }
  }

  /// 消息撤回回调
  Future<void> _onMessagesRecalled(List? messages) async {
    if (messages == null || messages.isEmpty) {
      return;
    }
    final list = <EMMessage>[];
    for (final message in messages) {
      list.add(EMMessage.fromJson(message as Map<String, dynamic>?));
    }
    for (final listener in _messageListeners) {
      listener.onMessagesRecalled(list);
    }
  }

  /// 会话更新回调
  Future<void> _onConversationsUpdate(Map<String, dynamic>? obj) async {
    for (final listener in _messageListeners) {
      listener.onConversationsUpdate();
    }
  }

  /// 会话已读回调
  Future<void> _onConversationHasRead(Map<String, dynamic>? obj) async {
    if (obj == null) {
      return;
    }
    for (final listener in _messageListeners) {
      final from = (obj['from'] ?? '') as String;
      final to = (obj['to'] ?? '') as String;
      listener.onConversationRead(from, to);
    }
  }
}

/// 聊天管理器回调类
abstract class EMChatManagerListener {
  /// 收到消息[messages]
  void onMessagesReceived(List<EMMessage> messages) {}

  /// 收到cmd消息[messages]
  void onCmdMessagesReceived(List<EMMessage> messages) {}

  /// 收到[messages]消息已读
  void onMessagesRead(List<EMMessage> messages) {}

  /// 收到[messages]消息已送达
  void onMessagesDelivered(List<EMMessage> messages) {}

  /// 收到[messages]消息被撤回
  void onMessagesRecalled(List<EMMessage> messages) {}

  /// 会话列表变化
  void onConversationsUpdate() {}

  /// 会话已读`from`是已读的发送方, `to`是已读的接收方
  void onConversationRead(String from, String to) {}
}
