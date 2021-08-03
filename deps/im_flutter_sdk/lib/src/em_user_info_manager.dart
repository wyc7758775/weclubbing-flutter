import 'dart:async';
import 'package:flutter/services.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';
import 'em_sdk_method.dart';
import 'models/em_error.dart';
import 'models/em_user_info.dart';

/// 用户属性管理器类
class EMUserInfoManager {
  /// 通道前缀
  static const _channelPrefix = 'com.easemob.im';

  /// 通道实例
  static const MethodChannel _channel =
      MethodChannel('$_channelPrefix/em_userInfo_manager', JSONMethodCodec());

  /// 单例
  static EMUserInfoManager? _singleton;

  /// 单例
  factory EMUserInfoManager() {
    _singleton ??= EMUserInfoManager._();
    if (_singleton == null) {}
    return _singleton!;
  }

  /// 构造
  EMUserInfoManager._() {
    Future<void> _emUserInfoManagerCall(MethodCall call) async {
      EMLog.v('EMUserInfoManager: ${call.toString()}');
    }

    _channel.setMethodCallHandler(_emUserInfoManagerCall);
  }

  /// 当前用户属性
  EMUserInfo? get currentUserInfo => _currentUserInfo;
  EMUserInfo? _currentUserInfo;

  /// 缓存的用户map
  final _users = <String, EMUserInfo>{};

  /// 设置自己的所有用户属性
  ///
  /// 参数
  ///
  /// [userInfo] 用户属性
  ///
  /// 返回
  ///
  /// [EMUserInfo] 用户属性
  ///
  Future<EMUserInfo> updateOwnInfo(EMUserInfo userInfo) async {
    assert(EMClient().currentUsername != null &&
        userInfo.userId != null &&
        userInfo.userId == EMClient().currentUsername);
    final _req = <String, dynamic>{'userInfo': userInfo.toJson()};
    EMLog.v('updateOwnInfo: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.updateOwnInfo, _req);
    EMLog.v('updateOwnInfo result: $_result');
    EMError.hasErrorFromResult(_result);
    final _userInfo = EMUserInfo.fromJson(
        _result?[EMSDKMethod.updateOwnInfo] as Map<String, dynamic>?);
    if (_userInfo.userId != null) {
      _users[_userInfo.userId!] = _userInfo;
      _currentUserInfo = _userInfo;
    }
    return _userInfo;
  }

  /// 设置自己的指定用户属性
  ///
  /// 参数
  ///
  /// [type] 用户属性键
  /// [userInfoValue] 用户属性值
  ///
  /// 返回
  ///
  /// [EMUserInfo] 用户属性
  ///
  Future<EMUserInfo> updateOwnInfoByAttribute(
      EMUserInfoType type, String userInfoValue) async {
    final _req = <String, dynamic>{
      'userInfoType': _userInfoTypeToInt(type),
      'userInfoValue': userInfoValue
    };
    EMLog.v('updateOwnInfoByAttribute: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.updateOwnInfoByAttribute, _req);
    EMLog.v('updateOwnInfoByAttribute result: $_result');
    EMError.hasErrorFromResult(_result);
    final _userInfo = EMUserInfo.fromJson(
            _result?[EMSDKMethod.updateOwnInfoByAttribute]
                as Map<String, dynamic>?)
        .copyWith(expireTime: DateTime.now().millisecondsSinceEpoch);
    if (_userInfo.userId != null) {
      _users[_userInfo.userId!] = _userInfo;
      _currentUserInfo = _userInfo;
    }
    return _userInfo;
  }

  /// 获取当前用户属性
  ///
  /// 参数
  ///
  /// [expireTime] 过期时间，秒
  ///
  /// 返回
  ///
  /// [EMUserInfo] 用户属性，可为空
  ///
  Future<EMUserInfo> fetchOwnInfo({int expireTime = 60}) async {
    EMLog.v('fetchOwnInfo: expireTime($expireTime)');
    const _default = EMUserInfo();
    final _currentUsername = EMClient().currentUsername;
    if (_currentUsername == null) {
      return _default;
    }
    final _result =
        await fetchUserInfoByUserId([_currentUsername], expireTime: expireTime);
    return _currentUserInfo = _result.isNotEmpty ? _result.first : _default;
  }

  /// 根据用户ID获取用户属性
  ///
  /// 参数
  ///
  /// [userIds] 用户ID集合
  /// [expireTime] 过期时间，秒
  ///
  /// 返回
  ///
  /// [List] of [EMUserInfo] 用户属性Map
  ///
  Future<List<EMUserInfo>> fetchUserInfoByUserId(List<String> userIds,
      {int expireTime = 60}) async {
    // 从 [_users] 筛选出不存在或者已过期的id集合
    final _reqIds = userIds
        .where((id) =>
            !_users.containsKey(id) ||
            (_users[id] != null &&
                DateTime.now().millisecondsSinceEpoch - _users[id]!.expireTime >
                    expireTime * 1000))
        .toList();

    EMLog.v(
        'fetchUserInfoByUserId: userIds($userIds), expireTime:($expireTime), reqIds($_reqIds}');

    // 返回结果
    final _list = <EMUserInfo>[];

    // 筛选集合为空，则不用请求
    if (_reqIds.isEmpty) {
      for (final id in userIds) {
        _list.add(_users[id] ?? const EMUserInfo());
      }
      return _list;
    }

    final _req = <String, dynamic>{'userIds': _reqIds};
    EMLog.v('fetchUserInfoByUserId: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.fetchUserInfoByUserId, _req);
    EMLog.v('fetchUserInfoByUserId result: $_result');

    EMError.hasErrorFromResult(_result);
    final _resultMap = (_result?[EMSDKMethod.fetchUserInfoByUserId]
            as Map<String, dynamic>?) ??
        <String, dynamic>{};
    for (final id in userIds) {
      late EMUserInfo _user;
      if (_resultMap.containsKey(id) && _resultMap[id] != null) {
        _user = EMUserInfo.fromJson(_resultMap[id] as Map<String, dynamic>?);
      } else {
        _user = _users[id] ?? EMUserInfo(userId: id);
      }
      _user = _user.copyWith(expireTime: DateTime.now().millisecondsSinceEpoch);
      _list.add(_user);
    }
    return _list;
  }

  /// 根据用户ID获取用户指定属性
  ///
  /// 参数
  ///
  /// [userIds] 用户ID集合
  /// [types] 属性类型集合
  /// [expireTime] 过期时间，秒
  ///
  /// 返回
  ///
  /// [List] of [EMUserInfo] 用户属性Map
  ///
  Future<List<EMUserInfo>> fetchUserInfoByAttribute(
      List<String> userIds, List<EMUserInfoType> types,
      {int expireTime = 60}) async {
    // 属性类型数字整形集合
    final _userInfoTypes = <int>[];
    for (final t in types) {
      _userInfoTypes.add(_userInfoTypeToInt(t));
    }

    // 从 [_users] 筛选出不存在或者已过期的id集合
    final _reqIds = userIds
        .where((id) =>
            !_users.containsKey(id) ||
            (_users[id] != null &&
                DateTime.now().millisecondsSinceEpoch - _users[id]!.expireTime >
                    expireTime * 1000))
        .toList();

    EMLog.v(
        'fetchUserInfoByAttribute: userIds($userIds), types:($types), expireTime:($expireTime), reqIds($_reqIds}');

    // 返回结果
    final _list = <EMUserInfo>[];

    // 筛选集合为空，则不用请求
    if (_reqIds.isEmpty) {
      for (final id in userIds) {
        _list.add(_users[id] ?? const EMUserInfo());
      }
      return _list;
    }

    final _req = <String, dynamic>{
      'userIds': _reqIds,
      'userInfoTypes': _userInfoTypes
    };
    EMLog.v('fetchUserInfoByAttribute: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.fetchUserInfoByAttribute, _req);
    EMLog.v('fetchUserInfoByAttribute result: $_result');

    EMError.hasErrorFromResult(_result);
    final _resultMap = (_result?[EMSDKMethod.fetchUserInfoByAttribute]
            as Map<String, dynamic>?) ??
        <String, dynamic>{};
    for (final id in userIds) {
      late EMUserInfo _user;
      if (_resultMap.containsKey(id) && _resultMap[id] != null) {
        _user = EMUserInfo.fromJson(_resultMap[id] as Map<String, dynamic>?);
      } else {
        _user = _users[id] ?? EMUserInfo(userId: id);
      }
      _user = _user.copyWith(expireTime: DateTime.now().millisecondsSinceEpoch);
      _list.add(_user);
    }
    return _list;
  }

  /// 整型转换为用户属性类型 [int] to [EMUserInfoType]
  ///
  /// 参数
  ///
  /// [type] 数字整形
  ///
  /// 返回
  ///
  /// [EMUserInfoType] 用户属性类型
  ///
  static EMUserInfoType userInfoTypeFromInt(int type) {
    switch (type) {
      case 0:
        return EMUserInfoType.EMUserInfoTypeNickName;
      case 1:
        return EMUserInfoType.EMUserInfoTypeAvatarURL;
      case 2:
        return EMUserInfoType.EMUserInfoTypePhoneNumber;
      case 3:
        return EMUserInfoType.EMUserInfoTypeEmail;
      case 4:
        return EMUserInfoType.EMUserInfoTypeGender;
      case 5:
        return EMUserInfoType.EMUserInfoTypeSignature;
      case 6:
        return EMUserInfoType.EMUserInfoTypeBirth;
      case 100:
        return EMUserInfoType.EMUserInfoTypeExt;
      default:
        return EMUserInfoType.EMUserInfoTypeNickName;
    }
  }

  /// 用户属性类型转换为整型 [EMUserInfoType] to [int]
  ///
  /// 参数
  ///
  /// [type] 用户属性类型
  ///
  /// 返回
  ///
  /// [int] 数字整形
  ///
  static int _userInfoTypeToInt(EMUserInfoType type) {
    switch (type) {
      case EMUserInfoType.EMUserInfoTypeNickName:
        return 0;
      case EMUserInfoType.EMUserInfoTypeAvatarURL:
        return 1;
      case EMUserInfoType.EMUserInfoTypePhoneNumber:
        return 2;
      case EMUserInfoType.EMUserInfoTypeEmail:
        return 3;
      case EMUserInfoType.EMUserInfoTypeGender:
        return 4;
      case EMUserInfoType.EMUserInfoTypeSignature:
        return 5;
      case EMUserInfoType.EMUserInfoTypeBirth:
        return 6;
      case EMUserInfoType.EMUserInfoTypeExt:
        return 100;
      default:
        return 0;
    }
  }

  /// 清除
  void clear() {
    _users.clear();
  }
}
