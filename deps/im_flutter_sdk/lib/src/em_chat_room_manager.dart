import "dart:async";

import 'package:flutter/services.dart';

import "em_listeners.dart";
import 'em_sdk_method.dart';
import 'models/em_chat_room.dart';
import 'models/em_cursor_result.dart';
import 'models/em_error.dart';
import 'models/em_page_result.dart';
import 'tools/em_extension.dart';
import 'tools/em_log.dart';

/// 聊天室管理类
class EMChatRoomManager {
  /// 通道前缀
  static const _channelPrefix = 'com.easemob.im';

  /// 通道实例
  static const MethodChannel _channel =
      MethodChannel('$_channelPrefix/em_chat_room_manager', JSONMethodCodec());

  /// 单例
  static EMChatRoomManager? _singleton;

  /// 单例
  factory EMChatRoomManager() {
    _singleton ??= EMChatRoomManager._();
    return _singleton!;
  }

  /// 构造
  EMChatRoomManager._() {
    Future<void> _onChatRoomChange(Map<String, dynamic>? map) async {
      if (map == null) {
        return;
      }
      final _type = map.stringValue('type');
      if (_type == null) {
        return;
      }
      final _roomId = map.stringValue('roomId') ?? '';
      final _roomName = map.stringValue('roomName') ?? '';
      final _participant = map.stringValue('participant') ?? '';
      final _mutes = (map['mutes'] ?? <dynamic>[]) as List;
      final _expireTime = map.stringValue('expireTime') ?? '';
      final _admin = map.stringValue('admin') ?? '';
      final _newOwner = map.stringValue('newOwner') ?? '';
      final _oldOwner = map.stringValue('oldOwner') ?? '';
      final _announcement = map.stringValue('announcement') ?? '';
      for (final _listener in _chatRoomEventListeners) {
        switch (_type) {
          case EMChatRoomEvent.ON_CHAT_ROOM_DESTROYED:
            _listener.onChatRoomDestroyed(_roomId, _roomName);
            break;
          case EMChatRoomEvent.ON_MEMBER_JOINED:
            _listener.onMemberJoined(_roomId, _participant);
            break;
          case EMChatRoomEvent.ON_MEMBER_EXITED:
            _listener.onMemberExited(_roomId, _roomName, _participant);
            break;
          case EMChatRoomEvent.ON_REMOVED_FROM_CHAT_ROOM:
            _listener.onRemovedFromChatRoom(_roomId, _roomName, _participant);
            break;
          case EMChatRoomEvent.ON_MUTE_LIST_ADDED:
            _listener.onMuteListAdded(_roomId, _mutes, _expireTime);
            break;
          case EMChatRoomEvent.ON_MUTE_LIST_REMOVED:
            _listener.onMuteListRemoved(_roomId, _mutes);
            break;
          case EMChatRoomEvent.ON_ADMIN_ADDED:
            _listener.onAdminAdded(_roomId, _admin);
            break;
          case EMChatRoomEvent.ON_ADMIN_REMOVED:
            _listener.onAdminRemoved(_roomId, _admin);
            break;
          case EMChatRoomEvent.ON_OWNER_CHANGED:
            _listener.onOwnerChanged(_roomId, _newOwner, _oldOwner);
            break;
          case EMChatRoomEvent.ON_ANNOUNCEMENT_CHANGED:
            _listener.onAnnouncementChanged(_roomId, _announcement);
            break;
        }
      }
    }

    Future<void> _emChatRoomCall(MethodCall call) async {
      EMLog.v('EMChatRoomManager: ${call.toString()}');
      final _argMap =
          (call.arguments ?? <String, dynamic>{}) as Map<String, dynamic>;
      if (call.method == EMSDKMethod.chatRoomChange) {
        return _onChatRoomChange(_argMap);
      }
    }

    _channel.setMethodCallHandler(_emChatRoomCall);
  }

  /// 加入聊天室
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  ///
  /// 返回
  ///
  /// [EMChatRoom] 聊天室属性
  ///
  Future<EMChatRoom> joinChatRoom(String roomId) async {
    final _req = <String, dynamic>{"roomId": roomId};
    EMLog.v('joinChatRoom: _req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.joinChatRoom, _req);
    EMLog.v('joinChatRoom result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMChatRoom.fromJson(
        _result?[EMSDKMethod.joinChatRoom] as Map<String, dynamic>?);
  }

  /// 离开聊天室
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<bool> leaveChatRoom(String roomId) async {
    final _req = <String, dynamic>{"roomId": roomId};
    EMLog.v('leaveChatRoom: _req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.leaveChatRoom, _req);
    EMLog.v('leaveChatRoom result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null && _result.boolValue(EMSDKMethod.leaveChatRoom);
  }

  /// 创建聊天室，聊天室最大人数上限10000。只有特定用户有权限创建聊天室
  ///
  /// 参数
  ///
  /// [subject] 名称
  /// [desc] 描述
  /// [welcomeMsg] 邀请成员加入聊天室的消息
  /// [maxUserCount] 允许加入聊天室的最大成员数
  /// [members] 邀请加入聊天室的成员列表
  ///
  /// 返回
  ///
  /// [EMChatRoom] 聊天室属性
  ///
  Future<EMChatRoom> createChatRoom(
    String subject, {
    String? desc,
    String? welcomeMsg,
    int maxUserCount = 300,
    List<String>? members,
  }) async {
    final _req = <String, dynamic>{};
    _req['subject'] = subject;
    _req['desc'] = desc;
    _req['welcomeMsg'] = welcomeMsg;
    _req['maxUserCount'] = maxUserCount;
    _req['members'] = members ?? [];
    EMLog.v('createChatRoom: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.createChatRoom, _req);
    EMLog.v('createChatRoom result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMChatRoom.fromJson(
        _result?[EMSDKMethod.createChatRoom] as Map<String, dynamic>?);
  }

  /// 销毁聊天室，需要owner权限
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<bool> destroyChatRoom(String roomId) async {
    final _req = <String, dynamic>{"roomId": roomId};
    EMLog.v('destroyChatRoom: _req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.destroyChatRoom, _req);
    EMLog.v('destroyChatRoom result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null && _result.boolValue(EMSDKMethod.destroyChatRoom);
  }

  /// 获取所有聊天室
  ///
  /// 返回
  ///
  /// [List] of [EMChatRoom]
  ///
  Future<List<EMChatRoom>> getAllChatRooms() async {
    EMLog.v('getAllChatRooms');
    final _result = await _channel
        .invokeMethod<Map<String, dynamic>>(EMSDKMethod.getAllChatRooms);
    EMLog.v('getAllChatRooms result: $_result');
    EMError.hasErrorFromResult(_result);
    final _list = <EMChatRoom>[];
    if (_result != null) {
      for (final v
          in (_result[EMSDKMethod.getAllChatRooms] ?? <dynamic>[]) as List) {
        _list.add(EMChatRoom.fromJson(v as Map<String, dynamic>?));
      }
    }
    return _list;
  }

  /// 获取聊天室列表
  ///
  /// 参数
  ///
  /// [pageNum] 页码
  /// [pageSize] 页数
  ///
  /// 返回
  ///
  /// [EMPageResult] of [EMChatRoom]
  ///
  Future<EMPageResult<EMChatRoom>> fetchPublicChatRoomsFromServer({
    int pageNum = 1,
    int pageSize = 200,
  }) async {
    EMLog.v(
        'fetchPublicChatRoomsFromServer: pageNum($pageNum), pageSize($pageSize)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.fetchPublicChatRoomsFromServer,
        {"pageNum": pageNum, "pageSize": pageSize});
    EMLog.v('fetchPublicChatRoomsFromServer result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMPageResult<EMChatRoom>.fromJson(
        _result?[EMSDKMethod.fetchPublicChatRoomsFromServer]
            as Map<String, dynamic>?,
        listItemFromJson: (dynamic map) =>
            EMChatRoom.fromJson(map as Map<String, dynamic>?));
  }

  /// 获取聊天室详情
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  ///
  /// 返回
  ///
  /// [EMChatRoom] 聊天室属性
  ///
  Future<EMChatRoom> fetchChatRoomFromServer(String roomId) async {
    EMLog.v('fetchChatRoomFromServer: roomId($roomId)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.fetchChatRoomFromServer, {"roomId": roomId});
    EMLog.v('fetchChatRoomFromServer result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMChatRoom.fromJson(
        _result?[EMSDKMethod.fetchChatRoomFromServer] as Map<String, dynamic>?);
  }

  /// 从本地获取聊天室
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  ///
  /// 返回
  ///
  /// [EMChatRoom] 聊天室属性
  ///
  Future<EMChatRoom> getChatRoomFromLocal(String roomId) async {
    EMLog.v('getChatRoomFromLocal: roomId($roomId)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.getChatRoomFromLocal, {"roomId": roomId});
    EMError.hasErrorFromResult(_result);
    EMLog.v('fetchChatRoomFromServer result: $_result');
    return EMChatRoom.fromJson(
        _result?[EMSDKMethod.getChatRoomFromLocal] as Map<String, dynamic>?);
  }

  /// 修改聊天室名称，需要owner权限
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  /// [subject] 聊天室名称
  ///
  /// 返回
  ///
  /// [EMChatRoom] 聊天室属性
  ///
  Future<EMChatRoom> changeChatRoomSubject(
      String roomId, String subject) async {
    final _req = <String, dynamic>{"roomId": roomId, "subject": subject};
    EMLog.v('changeChatRoomSubject: _req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.changeChatRoomSubject, _req);
    EMLog.v('changeChatRoomSubject result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMChatRoom.fromJson(
        _result?[EMSDKMethod.changeChatRoomSubject] as Map<String, dynamic>?);
  }

  /// 修改聊天室描述信息，需要owner权限
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  /// [description] 聊天室描述
  ///
  /// 返回
  ///
  /// [EMChatRoom] 聊天室属性
  ///
  Future<EMChatRoom> changeChatRoomDescription(
      String roomId, String description) async {
    final _req = <String, dynamic>{
      "roomId": roomId,
      "description": description
    };
    EMLog.v('changeChatRoomDescription: _req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.changeChatRoomDescription, _req);
    EMLog.v('changeChatRoomDescription result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMChatRoom.fromJson(_result?[EMSDKMethod.changeChatRoomDescription]
        as Map<String, dynamic>?);
  }

  /// 禁止聊天室成员发言，需要聊天室拥有者或者管理员权限
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  /// [muteMembers] 禁言的用户列表
  /// [duration] 禁言的时间，单位是毫秒
  ///
  /// 返回
  ///
  /// [EMChatRoom] 聊天室属性
  ///
  Future<EMChatRoom> muteChatRoomMembers(
    String roomId,
    List muteMembers, {
    int duration = -1,
  }) async {
    final _req = <String, dynamic>{
      "roomId": roomId,
      "muteMembers": muteMembers,
      "duration": duration
    };
    EMLog.v('muteChatRoomMembers: _req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.muteChatRoomMembers, _req);
    EMLog.v('muteChatRoomMembers result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMChatRoom.fromJson(
        _result?[EMSDKMethod.muteChatRoomMembers] as Map<String, dynamic>?);
  }

  /// 取消禁言，需要聊天室拥有者或者管理员权限
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  /// [unMuteMembers] 取消禁言的用户列表
  ///
  /// 返回
  ///
  /// [EMChatRoom] 聊天室属性
  ///
  Future<EMChatRoom> unMuteChatRoomMembers(
      String roomId, List unMuteMembers) async {
    final _req = <String, dynamic>{
      "roomId": roomId,
      "unMuteMembers": unMuteMembers
    };
    EMLog.v('unMuteChatRoomMembers: _req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.unMuteChatRoomMembers, _req);
    EMLog.v('unMuteChatRoomMembers result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMChatRoom.fromJson(
        _result?[EMSDKMethod.unMuteChatRoomMembers] as Map<String, dynamic>?);
  }

  /// 获取聊天室的禁言列表，需要拥有者或者管理员权限
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  /// [pageNum] 页码
  /// [pageSize] 页数
  ///
  /// 返回
  ///
  /// [List] of [String] 用户id列表
  ///
  Future<List<String>> fetchChatRoomMuteList(
    String roomId, {
    int pageNum = 1,
    int pageSize = 200,
  }) async {
    final _req = <String, dynamic>{
      "roomId": roomId,
      "pageNum": pageNum,
      "pageSize": pageSize
    };
    EMLog.v('fetchChatRoomMuteList: _req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.fetchChatRoomMuteList, _req);
    EMLog.v('fetchChatRoomMuteList result: $_result');
    EMError.hasErrorFromResult(_result);
    var _list = <String>[];
    if (_result != null) {
      _list = (_result[EMSDKMethod.fetchChatRoomMuteList] as List?)
              ?.cast<String>() ??
          [];
    }
    return _list;
  }

  /// 禁言所有成员
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  ///
  /// 返回
  ///
  /// [EMChatRoom] 聊天室属性
  ///
  Future<EMChatRoom> muteChatRoomAllMembers(String roomId) async {
    final _req = <String, dynamic>{'roomId': roomId};
    EMLog.v('muteChatRoomAllMembers: _req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.muteChatRoomAllMembers, _req);
    EMLog.v('muteChatRoomAllMembers result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMChatRoom.fromJson(
        _result?[EMSDKMethod.muteChatRoomAllMembers] as Map<String, dynamic>?);
  }

  /// 解除所有成员禁言
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  ///
  /// 返回
  ///
  /// [EMChatRoom] 聊天室属性
  ///
  Future<EMChatRoom> unMuteChatRoomAllMembers(String roomId) async {
    final _req = <String, dynamic>{'roomId': roomId};
    EMLog.v('unMuteChatRoomAllMembers: _req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.unMuteChatRoomAllMembers, _req);
    EMLog.v('unMuteChatRoomAllMembers result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMChatRoom.fromJson(_result?[EMSDKMethod.unMuteChatRoomAllMembers]
        as Map<String, dynamic>?);
  }

  /// 添加用户到白名单
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  /// [members] 用户列表
  ///
  /// 返回
  ///
  /// [EMChatRoom] 聊天室属性
  ///
  Future<EMChatRoom> addToChatRoomWhiteList(String roomId, List members) async {
    final _req = <String, dynamic>{"roomId": roomId, "members": members};
    EMLog.v('addToChatRoomWhiteList: _req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.addToChatRoomWhiteList, _req);
    EMLog.v('addToChatRoomWhiteList result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMChatRoom.fromJson(
        _result?[EMSDKMethod.addToChatRoomWhiteList] as Map<String, dynamic>?);
  }

  /// 将用户从白名单移除
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  /// [members] 用户列表
  ///
  /// 返回
  ///
  /// [EMChatRoom] 聊天室属性
  ///
  Future<EMChatRoom> removeFromChatRoomWhiteList(
      String roomId, List members) async {
    final _req = <String, dynamic>{"roomId": roomId, "members": members};
    EMLog.v('removeFromChatRoomWhiteList: _req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.removeFromChatRoomWhiteList, _req);
    EMLog.v('removeFromChatRoomWhiteList result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMChatRoom.fromJson(_result?[EMSDKMethod.removeFromChatRoomWhiteList]
        as Map<String, dynamic>?);
  }

  /// 检查自己是否在白名单中
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  ///
  /// 返回
  ///
  /// [bool] 是否在白名单中
  ///
  Future<bool> checkIfInChatRoomWhiteList(String roomId) async {
    final _req = <String, dynamic>{'roomId': roomId};
    EMLog.v('checkIfInChatRoomWhiteList: _req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.checkIfInChatRoomWhiteList, _req);
    EMLog.v('checkIfInChatRoomWhiteList result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null &&
        _result.boolValue(EMSDKMethod.checkIfInChatRoomWhiteList);
  }

  /// 从服务器获取白名单成员列表
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  ///
  /// 返回
  ///
  /// [List] of [String] 用户id列表
  ///
  Future<List<String>> fetchChatRoomWhiteList(String roomId) async {
    final _req = <String, dynamic>{"roomId": roomId};
    EMLog.v('fetchChatRoomWhiteList: _req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.fetchChatRoomWhiteList, _req);
    EMLog.v('fetchChatRoomWhiteList result: $_result');
    EMError.hasErrorFromResult(_result);
    var list = <String>[];
    if (_result != null) {
      list = (_result[EMSDKMethod.fetchChatRoomWhiteList] as List?)
              ?.cast<String>() ??
          [];
    }
    return list;
  }

  /// 为聊天室添加管理员，需要拥有者权限
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  /// [admin] 用户id
  ///
  /// 返回
  ///
  /// [EMChatRoom] 聊天室属性
  ///
  Future<EMChatRoom> addChatRoomAdmin(String roomId, String admin) async {
    final _req = <String, dynamic>{"roomId": roomId, "admin": admin};
    EMLog.v('addChatRoomAdmin: _req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.addChatRoomAdmin, _req);
    EMLog.v('addChatRoomAdmin result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMChatRoom.fromJson(
        _result?[EMSDKMethod.addToChatRoomWhiteList] as Map<String, dynamic>?);
  }

  /// 删除聊天室管理员，需要拥有着权限
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  /// [admin] 用户id
  ///
  /// 返回
  ///
  /// [EMChatRoom] 聊天室属性
  ///
  Future<EMChatRoom> removeChatRoomAdmin(String roomId, String admin) async {
    final _req = <String, dynamic>{"roomId": roomId, "admin": admin};
    EMLog.v('removeChatRoomAdmin: _req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.removeChatRoomAdmin, _req);
    EMError.hasErrorFromResult(_result);
    EMLog.v('removeChatRoomAdmin result: $_result');
    return EMChatRoom.fromJson(
        _result?[EMSDKMethod.addToChatRoomWhiteList] as Map<String, dynamic>?);
  }

  /// 获取聊天室成员列表
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  /// [cursor] 游标
  /// [pageSize] 页数
  ///
  /// 返回
  ///
  /// [EMCursorResult] of [EMChatRoom]
  ///
  Future<EMCursorResult<EMChatRoom>> fetchChatRoomMembers(
    String roomId, {
    String cursor = '',
    int pageSize = 200,
  }) async {
    final _req = <String, dynamic>{
      "roomId": roomId,
      "cursor": cursor,
      "pageSize": pageSize
    };
    EMLog.v('fetchChatRoomMembers: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.fetchChatRoomMembers, _req);
    EMLog.v('fetchChatRoomMembers result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMCursorResult<EMChatRoom>.fromJson(
        _result?[EMSDKMethod.fetchChatRoomMembers] as Map<String, dynamic>?,
        listItemFromJson: (dynamic value) =>
            EMChatRoom.fromJson(value as Map<String, dynamic>?));
  }

  /// 删除聊天室成员，需要拥有者或者管理员权限
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  /// [members] 成员列表
  ///
  /// 返回
  ///
  /// [EMChatRoom] 聊天室属性
  ///
  Future<EMChatRoom> removeChatRoomMembers(
      String roomId, List<String> members) async {
    final _req = <String, dynamic>{"roomId": roomId, "members": members};
    EMLog.v('removeChatRoomMembers: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.removeChatRoomMembers, _req);
    EMLog.v('removeChatRoomMembers result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMChatRoom.fromJson(
        _result?[EMSDKMethod.addToChatRoomWhiteList] as Map<String, dynamic>?);
  }

  /// 添加成员到黑名单，禁止成员继续加入聊天室，需要拥有者或者管理员权限
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  /// [members] 成员列表
  ///
  /// 返回
  ///
  /// [EMChatRoom] 聊天室属性
  ///
  Future<EMChatRoom> blockChatRoomMembers(String roomId, List members) async {
    final _req = <String, dynamic>{"roomId": roomId, "members": members};
    EMLog.v('blockChatRoomMembers: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.blockChatRoomMembers, _req);
    EMLog.v('blockChatRoomMembers result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMChatRoom.fromJson(
        _result?[EMSDKMethod.addToChatRoomWhiteList] as Map<String, dynamic>?);
  }

  /// 将成员从黑名单种移除，需要拥有者或者管理员权限
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  /// [members] 成员列表
  ///
  /// 返回
  ///
  /// [EMChatRoom] 聊天室属性
  ///
  Future<EMChatRoom> unBlockChatRoomMembers(String roomId, List members) async {
    final _req = <String, dynamic>{"roomId": roomId, "members": members};
    EMLog.v('unBlockChatRoomMembers: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.unBlockChatRoomMembers, _req);
    EMLog.v('unBlockChatRoomMembers result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMChatRoom.fromJson(
        _result?[EMSDKMethod.addToChatRoomWhiteList] as Map<String, dynamic>?);
  }

  /// 获取群组黑名单列表，分页显示，需要拥有者或者管理员权限
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  /// [pageNum] 页码
  /// [pageSize] 页数
  ///
  /// 返回
  /// [List] of [String]
  ///
  Future<List<String>> fetchChatRoomBlockList(
    String roomId, [
    int pageNum = 1,
    int pageSize = 200,
  ]) async {
    final _req = <String, dynamic>{
      "roomId": roomId,
      "pageNum": pageNum,
      "pageSize": pageSize
    };
    EMLog.v('fetchChatRoomBlockList: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.fetchChatRoomBlockList, _req);
    EMLog.v('fetchChatRoomBlockList result: $_result');
    EMError.hasErrorFromResult(_result);
    var _list = <String>[];
    if (_result != null) {
      _list = (_result[EMSDKMethod.fetchChatRoomBlockList] as List?)
              ?.cast<String>() ??
          [];
    }
    return _list;
  }

  /// 获取聊天室公告
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  ///
  /// 返回
  ///
  /// [String] 聊天室属性
  ///
  Future<String> fetchChatRoomAnnouncement(String roomId) async {
    final _req = <String, dynamic>{"roomId": roomId};
    EMLog.v('fetchChatRoomAnnouncement: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.fetchChatRoomAnnouncement, _req);
    EMLog.v('fetchChatRoomAnnouncement result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result?.stringValue(EMSDKMethod.fetchChatRoomAnnouncement) ?? '';
  }

  /// 更新聊天室公告
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  /// [announcement] 聊天室公告
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<bool> updateChatRoomAnnouncement(
      String roomId, String announcement) async {
    final _req = <String, dynamic>{
      "roomId": roomId,
      "announcement": announcement
    };
    EMLog.v('updateChatRoomAnnouncement: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.updateChatRoomAnnouncement, _req);
    EMLog.v('updateChatRoomAnnouncement result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null &&
        _result.boolValue(EMSDKMethod.updateChatRoomAnnouncement);
  }

  /// 转移聊天室的所有权，需要聊天室拥有者权限 [roomId] .[newOwner]
  ///
  /// 参数
  ///
  /// [roomId] 聊天室id
  /// [newOwner] 用户id
  ///
  /// 返回
  ///
  /// [EMChatRoom] 聊天室属性
  ///
  Future<EMChatRoom> changeChatRoomOwner(String roomId, String newOwner) async {
    final _req = <String, dynamic>{"roomId": roomId, "newOwner": newOwner};
    EMLog.v('changeChatRoomOwner: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.changeChatRoomOwner, _req);
    EMLog.v('changeChatRoomOwner result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMChatRoom.fromJson(
        _result?[EMSDKMethod.addToChatRoomWhiteList] as Map<String, dynamic>?);
  }

  /// 聊天室监听集合
  final _chatRoomEventListeners = <EMChatRoomEventListener>[];

  /// 添加聊天室监听器
  void addChatRoomChangeListener(EMChatRoomEventListener listener) {
    _chatRoomEventListeners.add(listener);
  }

  /// 移除聊天室监听器
  void removeChatRoomListener(EMChatRoomEventListener listener) {
    _chatRoomEventListeners.remove(listener);
  }
}
