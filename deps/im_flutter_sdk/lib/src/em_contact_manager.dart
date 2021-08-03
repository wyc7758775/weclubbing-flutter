// ignore_for_file: constant_identifier_names

import 'dart:async';

import 'package:flutter/services.dart';

import 'em_listeners.dart';
import 'em_sdk_method.dart';
import 'models/em_error.dart';
import 'tools/em_extension.dart';
import 'tools/em_log.dart';

/// 好友管理器类
class EMContactManager {
  /// 通道前缀
  static const _channelPrefix = 'com.easemob.im';

  /// 通道实例
  static const MethodChannel _channel =
      MethodChannel('$_channelPrefix/em_contact_manager', JSONMethodCodec());

  /// 单例
  static EMContactManager? _singleton;

  /// 单例
  factory EMContactManager() {
    _singleton ??= EMContactManager._();
    return _singleton!;
  }

  /// 构造
  EMContactManager._() {
    Future<void> _emContactManagerCall(MethodCall call) async {
      EMLog.v('EMContactManager: ${call.toString()}');
      final argMap =
          (call.arguments ?? <String, dynamic>{}) as Map<String, dynamic>;
      if (call.method == EMSDKMethod.onContactChanged) {
        return _onContactChanged(argMap);
      }
    }

    _channel.setMethodCallHandler(_emContactManagerCall);
  }

  /// 好友监听事件集合
  final _contactChangeEventListeners = <EMContactEventListener>[];

  /// 本地缓存的黑名单列表，在从服务器获取黑名单后有值
  final blackList = <String>[];

  /// 好友改变回调
  Future<void> _onContactChanged(Map<String, dynamic>? map) async {
    if (map == null) {
      return;
    }
    final type = (map['type'] ?? '') as String;
    final username = (map['username'] ?? '') as String;
    final reason = (map['reason'] ?? '') as String;
    for (final listener in _contactChangeEventListeners) {
      switch (type) {
        case EMContactChangeEvent.CONTACT_ADD:
          listener.onContactAdded(username);
          break;
        case EMContactChangeEvent.CONTACT_DELETE:
          listener.onContactDeleted(username);
          break;
        case EMContactChangeEvent.INVITED:
          listener.onContactInvited(username, reason);
          break;
        case EMContactChangeEvent.INVITATION_ACCEPTED:
          listener.onFriendRequestAccepted(username);
          break;
        case EMContactChangeEvent.INVITATION_DECLINED:
          listener.onFriendRequestDeclined(username);
          break;
        default:
      }
    }
  }

  /// 从服务器获取所有的好友
  ///
  /// 结果
  ///
  /// [List] of [String] 好友id列表
  ///
  Future<List<String>> getAllContactsFromServer() async {
    EMLog.v('getAllContactsFromServer');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.getAllContactsFromServer);
    EMLog.v('getAllContactsFromServer result: $_result');
    EMError.hasErrorFromResult(_result);
    final _contacts = <String>[];
    if (_result != null) {
      for (final v in (_result[EMSDKMethod.getAllContactsFromServer] ??
          <dynamic>[]) as List<dynamic>) {
        if (v != null && v is String) {
          _contacts.add(v);
        }
      }
    }
    return _contacts;
  }

  /// 从本地获取所有的好友
  ///
  /// 结果
  ///
  /// [List] of [String] 好友id列表
  ///
  Future<List<String>> getContactsFromLocal() async {
    EMLog.v('getContacts');
    final _result = await _channel
        .invokeMethod<Map<String, dynamic>>(EMSDKMethod.getContactsFromLocal);
    EMError.hasErrorFromResult(_result);
    EMLog.v('getContacts result: $_result');
    final _contacts = <String>[];
    if (_result != null) {
      for (final v in (_result[EMSDKMethod.getContactsFromLocal] ?? <dynamic>[])
          as List<dynamic>) {
        if (v != null && v is String) {
          _contacts.add(v);
        }
      }
    }
    return _contacts;
  }

  /// 添加好友
  ///
  /// 参数
  ///
  /// [username] 用户id
  /// [reason] 原因
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<bool> addContact(String username, {String reason = ''}) async {
    final _req = <String, dynamic>{'username': username, 'reason': reason};
    EMLog.v('addContact: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.addContact, _req);
    EMLog.v('addContact result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null && _result.boolValue(EMSDKMethod.addContact);
  }

  /// 删除好友
  ///
  /// 参数
  ///
  /// [username] 用户id
  /// [keepConversation] true 保留会话和消息  false 不保留, 默认为 false
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<bool> deleteContact(String username,
      {bool keepConversation = false}) async {
    final _req = <String, dynamic>{
      'username': username,
      'keepConversation': keepConversation
    };
    EMLog.v('deleteContact: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.deleteContact, _req);
    EMLog.v('deleteContact result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null && _result.boolValue(EMSDKMethod.deleteContact);
  }

  /// 接受加好友的邀请
  ///
  /// 参数
  ///
  /// [username] 用户id
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<bool> acceptInvitation(String username) async {
    final _req = <String, dynamic>{'username': username};
    EMLog.v('acceptInvitation: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.acceptInvitation, _req);
    EMLog.v('acceptInvitation result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null && _result.boolValue(EMSDKMethod.acceptInvitation);
  }

  /// 拒绝加好友的邀请
  ///
  /// 参数
  ///
  /// [username] 用户id
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<bool> declineInvitation(String username) async {
    final _req = <String, dynamic>{'username': username};
    EMLog.v('declineInvitation: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.declineInvitation, _req);
    EMLog.v('declineInvitation result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null && _result.boolValue(EMSDKMethod.declineInvitation);
  }

  /// 从服务器获取黑名单中的用户的ID
  ///
  /// 返回
  ///
  /// [List] of [String] 好友id列表
  ///
  Future<List<String>> getBlackListFromServer() async {
    EMLog.v('getBlackListFromServer');
    final _result = await _channel
        .invokeMethod<Map<String, dynamic>>(EMSDKMethod.getBlackListFromServer);
    EMError.hasErrorFromResult(_result);
    EMLog.v('getBlackListFromServer result: $_result');
    final _contacts = <String>[];
    if (_result != null) {
      for (final v in (_result[EMSDKMethod.getBlackListFromServer] ??
          <dynamic>[]) as List<dynamic>) {
        if (v != null && v is String) {
          _contacts.add(v);
        }
      }
    }
    return _contacts;
  }

  /// 把指定用户加入到黑名单中
  ///
  /// 参数
  ///
  /// [username] 用户id
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<bool> addUserToBlackList(String username) async {
    final _req = <String, dynamic>{'username': username};
    EMLog.v('addUserToBlackList: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.addUserToBlackList, _req);
    EMLog.v('addUserToBlackList result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null && _result.boolValue(EMSDKMethod.addUserToBlackList);
  }

  /// 把用户从黑名单中移除
  ///
  /// 参数
  ///
  /// [username] 用户id
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<bool> removeUserFromBlackList(String username) async {
    final _req = <String, dynamic>{'username': username};
    EMLog.v('removeUserFromBlackList: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.removeUserFromBlackList, _req);
    EMLog.v('removeUserFromBlackList result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null &&
        _result.boolValue(EMSDKMethod.removeUserFromBlackList);
  }

  /// 从服务器获取登录用户在其他设备上登录的ID
  ///
  /// 返回
  ///
  /// [List] of [String] id列表
  ///
  Future<List<String>> getSelfIdsOnOtherPlatform() async {
    EMLog.v('getSelfIdsOnOtherPlatform');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.getSelfIdsOnOtherPlatform);
    EMLog.v('getSelfIdsOnOtherPlatform result: $_result');
    EMError.hasErrorFromResult(_result);
    var list = <String>[];
    if (_result != null) {
      list = (_result[EMSDKMethod.getSelfIdsOnOtherPlatform] as List?)
              ?.cast<String>() ??
          [];
    }
    return list;
  }

  /// 设置好友监听器 [contactListener]
  void addContactListener(EMContactEventListener contactListener) {
    _contactChangeEventListeners.add(contactListener);
  }

  /// 移除好友监听器  [contactListener]
  void removeContactListener(EMContactEventListener contactListener) {
    _contactChangeEventListeners.remove(contactListener);
  }
}

/// 好友改变事件
class EMContactChangeEvent {
  /// 好友添加
  static const String CONTACT_ADD = 'onContactAdded';

  /// 好友删除
  static const String CONTACT_DELETE = 'onContactDeleted';

  /// 好友申请
  static const String INVITED = 'onContactInvited';

  /// 好友申请通过
  static const String INVITATION_ACCEPTED = 'onFriendRequestAccepted';

  /// 好友申请拒绝
  static const String INVITATION_DECLINED = 'onFriendRequestDeclined';
}
