import 'dart:async';

import 'package:flutter/services.dart';

import 'em_chat_manager.dart';
import 'em_chat_room_manager.dart';
import 'em_contact_manager.dart';
import 'em_group_manager.dart';
import 'em_listeners.dart';
import 'em_push_manager.dart';
import 'em_sdk_method.dart';
import 'em_user_info_manager.dart';
import 'models/em_device_info.dart';
import 'models/em_error.dart';
import 'models/em_options.dart';
import 'tools/em_extension.dart';
import 'tools/em_log.dart';

/// 客户端类
class EMClient {
  /// 通道前缀
  static const _channelPrefix = 'com.easemob.im';

  /// 通道实例
  static const MethodChannel _channel =
      MethodChannel('$_channelPrefix/em_client', JSONMethodCodec());

  /// 单例
  static EMClient? _singleton;

  /// 单例
  factory EMClient() {
    _singleton ??= EMClient._();
    return _singleton!;
  }

  /// 构造
  EMClient._() {
    Future<void> _emClientCall(MethodCall call) async {
      EMLog.v('EMClient: ${call.toString()}');
      final argMap =
          (call.arguments ?? <String, dynamic>{}) as Map<String, dynamic>;
      if (call.method == EMSDKMethod.onConnected) {
        return _onConnected();
      } else if (call.method == EMSDKMethod.onDisconnected) {
        return _onDisconnected(argMap);
      } else if (call.method == EMSDKMethod.onMultiDeviceEvent) {
        return _onMultiDeviceEvent(argMap);
      }
    }

    _channel.setMethodCallHandler(_emClientCall);
  }

  /// 管理器实例
  EMChatManager get chatManager => _chatManager;
  final _chatManager = EMChatManager();

  /// 好友管理器实例
  EMContactManager get contactManager => _contactManager;
  final _contactManager = EMContactManager();

  /// 聊天室管理器实例
  EMChatRoomManager get chatRoomManager => _chatRoomManager;
  final _chatRoomManager = EMChatRoomManager();

  /// 群组管理器实例
  EMGroupManager get groupManager => _groupManager;

  final _groupManager = EMGroupManager();

  /// 推送管理器实例
  EMPushManager get pushManager => _pushManager;

  final _pushManager = EMPushManager();

  /// 用户信息管理器实例
  EMUserInfoManager get userInfoManager => _userInfoManager;

  final _userInfoManager = EMUserInfoManager();

  /// 版本号
  String get sdkVersion => _sdkVersion;
  final String _sdkVersion = '1.0.0';

  /// 是否连接服务器
  bool get connected => _connected;
  bool _connected = false;

  /// 配置
  EMOptions? get options => _options;
  EMOptions? _options;

  /// 登录验证令牌
  String? get accessToken => _accessToken;
  String? _accessToken;

  /// 当前用户名称
  String? get currentUsername => _currentUsername;
  String? _currentUsername;

  /// 是否已登录
  bool get isLoginBefore => _isLoginBefore;
  bool _isLoginBefore = false;

  /// 连接监听集合
  final _connectionListeners = <EMConnectionListener>[];

  /// 多设备监听集合
  final _multiDeviceListeners = <EMMultiDeviceListener>[];

  /// 初始化SDK
  ///
  /// 参数
  ///
  /// [options] 配置
  ///
  Future<void> init(EMOptions options) async {
    EMLog.v('init: ${options.toString()}');
    _options = options;
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.init, options.toJson());
    EMLog.v('init result: $_result');
    EMError.hasErrorFromResult(_result);
    final _map = _result?[EMSDKMethod.init] as Map<String, dynamic>?;
    if (_map != null) {
      _currentUsername = _map.stringValue('currentUsername');
      _isLoginBefore = _map.boolValue('isLoginBefore');
    }
  }

  /// 注册环信id
  /// 需要在环信后台的console中设置为开放注册才能通过sdk注册，否则只能使用rest api注册。
  ///
  /// 参数
  ///
  /// [username] 用户名(环信id)
  /// [password] 密码
  ///
  /// 返回
  ///
  /// 注册成功的环信 [String] id
  ///
  Future<String> createAccount(String username, String password) async {
    final _req = <String, dynamic>{'username': username, 'password': password};
    EMLog.v('createAccount: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.createAccount, _req);
    EMLog.v('createAccount result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result?.stringValue(EMSDKMethod.createAccount) ?? '';
  }

  /// 登录
  ///
  /// 参数
  /// [username] 用户名(环信id)
  /// [pwdOrToken] 密码或token
  ///
  /// 返回
  ///
  /// 登录成功的 [String] id(环信id)
  ///
  Future<String> login(String username, String pwdOrToken,
      {bool isPassword = true}) async {
    if (_isLoginBefore && _currentUsername != null) {
      return _currentUsername!;
    }
    final _req = <String, dynamic>{
      'username': username,
      'pwdOrToken': pwdOrToken,
      'isPassword': isPassword,
    };
    EMLog.v('login: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.login, _req);
    EMLog.v('login result: $_result');
    if (_result != null &&
        _result[EMSDKMethod.login] != null &&
        _result[EMSDKMethod.login]['token'] != null &&
        _result[EMSDKMethod.login]['username'] != null) {
      _currentUsername = _result[EMSDKMethod.login]['username'] as String?;
      _accessToken = _result[EMSDKMethod.login]['token'] as String?;
      _isLoginBefore = true;
      return _currentUsername!;
    }
    EMError.hasErrorFromResult(_result);
    return '';
  }

  /// 退出登录
  ///
  /// 参数
  ///
  /// [unbindToken] 是否解除deviceToken绑定
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<bool> logout({bool unbindToken = true}) async {
    final _req = <String, dynamic>{'unbindToken': unbindToken};
    EMLog.v('logout: _req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.logout, _req);
    EMLog.v('logout result: $_result');
    EMError.hasErrorFromResult(_result);
    _clear();
    return _result != null && _result.boolValue(EMSDKMethod.logout);
  }

  /// 修改appKey
  ///
  /// 参数
  ///
  /// [appKey] 新的appKey
  ///
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<bool> changeAppKey(String appKey) async {
    final _req = <String, dynamic>{'appKey': appKey};
    EMLog.v('changeAppKey: _req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.changeAppKey, _req);
    EMLog.v('changeAppKey result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null && _result.boolValue(EMSDKMethod.changeAppKey);
  }

  /// 是否登录过
  ///
  /// 返回
  ///
  /// [bool] 是否登录过
  ///
  Future<bool> isLoggedInBefore() async {
    EMLog.v('isLoggedInBefore');
    final _result = await _channel
        .invokeMethod<Map<String, dynamic>>(EMSDKMethod.isLoggedInBefore);
    EMLog.v('changeAppKey result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null && _result.boolValue(EMSDKMethod.isLoggedInBefore);
  }

  /// 上传日志到环信, 不对外暴露
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<bool> uploadLog() async {
    EMLog.v('uploadLog');
    final _result = await _channel
        .invokeMethod<Map<String, dynamic>>(EMSDKMethod.uploadLog);
    EMLog.v('uploadLog result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null && _result.boolValue(EMSDKMethod.uploadLog);
  }

  /// 压缩环信日志
  ///
  /// 返回
  ///
  /// [String] 日志路径
  ///
  Future<String> compressLogs() async {
    EMLog.v('compressLogs');
    final _result = await _channel
        .invokeMethod<Map<String, dynamic>>(EMSDKMethod.compressLogs);
    EMLog.v('compressLogs result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result?.stringValue(EMSDKMethod.compressLogs) ?? '';
  }

  /// 根据设备ID，将该设备下线,
  /// 账号和密码 [username]/[password] 设备ID[resource].

  /// 下线账号下的设备id
  ///
  /// 参数
  ///
  /// [username] 用户名(环信id)
  /// [password] 密码
  /// [resource] 设备ID
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<bool> kickDevice({
    required String username,
    required String password,
    required String resource,
  }) async {
    final req = <String, dynamic>{
      'username': username,
      'password': password,
      'resource': resource,
    };
    EMLog.v('kickDevice: req($req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.kickDevice, req);
    EMLog.v('kickDevice result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null && _result.boolValue(EMSDKMethod.kickDevice);
  }

  /// 下线账号下的所有设备
  ///
  /// 参数
  ///
  /// [username] 用户名(环信id)
  /// [password] 密码
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<bool> kickAllDevices({
    required String username,
    required String password,
  }) async {
    final req = <String, dynamic>{'username': username, 'password': password};
    EMLog.v('kickAllDevices: req($req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.kickAllDevices, req);
    EMLog.v('kickAllDevices result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null && _result.boolValue(EMSDKMethod.kickAllDevices);
  }

  /// 获取当前登录用户的用户名
  ///
  /// 返回
  ///
  /// 登录成功的 [String] id(环信id)
  ///
  Future<String> getCurrentUser() async {
    EMLog.v('getCurrentUser');
    final _result =
        await _channel.invokeMethod<Map<String, dynamic>>(EMSDKMethod.login);
    EMLog.v('getCurrentUser result: $_result');
    EMError.hasErrorFromResult(_result);
    if (_result != null) {
      _currentUsername = _result.stringValue(EMSDKMethod.compressLogs);
    }
    return _currentUsername ?? '';
  }

  /// 获取账号名下登陆的在线设备列表
  ///
  /// 参数
  ///
  /// [username] 用户名(环信id)
  /// [password] 密码
  ///
  /// 返回
  ///
  /// [List] of [EMDeviceInfo] 在线设备列表
  ///
  Future<List<EMDeviceInfo>> getLoggedInDevicesFromServer(
      {required String username, required String password}) async {
    final req = <String, dynamic>{'username': username, 'password': password};
    EMLog.v('getLoggedInDevicesFromServer: req($req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.getLoggedInDevicesFromServer, req);
    EMLog.v('getLoggedInDevicesFromServer result: $_result');
    EMError.hasErrorFromResult(_result);
    final list = <EMDeviceInfo>[];
    if (_result != null) {
      for (final v in (_result[EMSDKMethod.getLoggedInDevicesFromServer] ??
          <dynamic>[]) as List) {
        list.add(EMDeviceInfo.fromJson(v as Map<String, dynamic>?));
      }
    }
    return list;
  }

  /// 添加多设备监听
  ///
  /// 参数
  ///
  /// [listener] 监听接口
  ///
  void addMultiDeviceListener(EMMultiDeviceListener listener) {
    _multiDeviceListeners.add(listener);
  }

  /// 移除多设备监听
  ///
  /// 参数
  ///
  /// [listener] 监听接口
  ///
  void removeMultiDeviceListener(EMMultiDeviceListener listener) {
    _multiDeviceListeners.remove(listener);
  }

  /// 添加连接监听
  ///
  /// 参数
  ///
  /// [listener] 监听接口
  ///
  void addConnectionListener(EMConnectionListener listener) {
    _connectionListeners.add(listener);
  }

  /// 移除连接监听
  ///
  /// 参数
  ///
  /// [listener] 监听接口
  ///
  void removeConnectionListener(EMConnectionListener listener) {
    _connectionListeners.remove(listener);
  }

  /// 连接监听回调
  Future<void> _onConnected() async {
    EMLog.v('onConnected');
    _connected = true;
    for (final listener in _connectionListeners) {
      listener.onConnected();
    }
  }

  /// 断线监听回调
  ///
  /// 参数
  ///
  /// [map] 结果
  ///
  Future<void> _onDisconnected(Map<String, dynamic>? map) async {
    EMLog.v('onDisconnected result: $map');
    _connected = false;
    for (final listener in _connectionListeners) {
      listener.onDisconnected(map?.intValue('errorCode') ?? 0);
    }
  }

  /// 多设备监听回调
  ///
  /// 参数
  ///
  /// [map] 结果
  ///
  Future<void> _onMultiDeviceEvent(Map<String, dynamic>? map) async {
    EMLog.v('onMultiDeviceEvent result: $map');
    final event = map?.intValue('event');
    if (event != null && event > -1) {
      final t = convertIntToEMMultiDeviceEvent(event);
      for (final listener in _multiDeviceListeners) {
        if (event >= 10) {
          listener.onMultiDeviceGroupEvent(
            t,
            map!.stringValue('target') ?? '',
            ((map['userNames'] as List<String>?) ?? <String>[]).cast<String>(),
          );
        } else {
          listener.onMultiDeviceContactEvent(
            t,
            map!.stringValue('target') ?? '',
            map.stringValue('ext') ?? '',
          );
        }
      }
    }
  }

  /// 数字整型转换为多设备事件类型 [int] to [EMMultiDeviceEvent]
  ///
  /// 参数
  ///
  /// [type] 多设备数字整型
  ///
  /// 返回
  ///
  /// [EMMultiDeviceEvent] 多设备事件类型
  ///
  EMMultiDeviceEvent convertIntToEMMultiDeviceEvent([int type = -1]) {
    switch (type) {
      case -1:
        return EMMultiDeviceEvent.UNKNOW;
      case 2:
        return EMMultiDeviceEvent.CONTACT_REMOVE;
      case 3:
        return EMMultiDeviceEvent.CONTACT_ACCEPT;
      case 4:
        return EMMultiDeviceEvent.CONTACT_DECLINE;
      case 5:
        return EMMultiDeviceEvent.CONTACT_BAN;
      case 6:
        return EMMultiDeviceEvent.CONTACT_ALLOW;
      case 10:
        return EMMultiDeviceEvent.GROUP_CREATE;
      case 11:
        return EMMultiDeviceEvent.GROUP_DESTROY;
      case 12:
        return EMMultiDeviceEvent.GROUP_JOIN;
      case 13:
        return EMMultiDeviceEvent.GROUP_LEAVE;
      case 14:
        return EMMultiDeviceEvent.GROUP_APPLY;
      case 15:
        return EMMultiDeviceEvent.GROUP_APPLY_ACCEPT;
      case 16:
        return EMMultiDeviceEvent.GROUP_APPLY_DECLINE;
      case 17:
        return EMMultiDeviceEvent.GROUP_INVITE;
      case 18:
        return EMMultiDeviceEvent.GROUP_INVITE_ACCEPT;
      case 19:
        return EMMultiDeviceEvent.GROUP_INVITE_DECLINE;
      case 20:
        return EMMultiDeviceEvent.GROUP_KICK;
      case 21:
        return EMMultiDeviceEvent.GROUP_BAN;
      case 22:
        return EMMultiDeviceEvent.GROUP_ALLOW;
      case 23:
        return EMMultiDeviceEvent.GROUP_BLOCK;
      case 24:
        return EMMultiDeviceEvent.GROUP_UNBLOCK;
      case 25:
        return EMMultiDeviceEvent.GROUP_ASSIGN_OWNER;
      case 26:
        return EMMultiDeviceEvent.GROUP_ADD_ADMIN;
      case 27:
        return EMMultiDeviceEvent.GROUP_REMOVE_ADMIN;
      case 28:
        return EMMultiDeviceEvent.GROUP_ADD_MUTE;
      case 29:
        return EMMultiDeviceEvent.GROUP_REMOVE_MUTE;
      default:
        return EMMultiDeviceEvent.UNKNOW;
    }
  }

  /// 清除
  void _clear() {
    _options = null;
    _connected = false;
    _accessToken = null;
    _currentUsername = null;
    _isLoginBefore = false;
    _connectionListeners.clear();
    _multiDeviceListeners.clear();
    _userInfoManager.clear();
  }
}
