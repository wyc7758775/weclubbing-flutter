import 'dart:async';

import 'package:flutter/services.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';

import 'em_listeners.dart';
import 'em_sdk_method.dart';
import 'models/em_cursor_result.dart';
import 'models/em_error.dart';
import 'models/em_group.dart';
import 'tools/em_extension.dart';

/// 群组管理器类
class EMGroupManager {
  /// 通道前缀
  static const _channelPrefix = 'com.easemob.im';

  /// 通道实例
  static const MethodChannel _channel =
      MethodChannel('$_channelPrefix/em_group_manager', JSONMethodCodec());

  /// 单例
  static EMGroupManager? _singleton;

  /// 单例
  factory EMGroupManager() {
    _singleton ??= EMGroupManager._();
    return _singleton!;
  }

  /// 构造
  EMGroupManager._() {
    Future<void> _emGroupManagerCall(MethodCall call) async {
      EMLog.v('EMGroupManager: ${call.toString()}');
      final argMap =
          (call.arguments ?? <String, dynamic>{}) as Map<String, dynamic>;
      if (call.method == EMSDKMethod.onGroupChanged) {
        return _onGroupChanged(argMap);
      }
    }

    _channel.setMethodCallHandler(_emGroupManagerCall);
  }

  final _groupChangeListeners = <EMGroupChangeListener>[];

  /// 创建群组
  Future<EMGroup> createGroup({
    required String groupName,
    required EMGroupOptions options,
    List<String> inviteMembers = const [],
    String inviteReason = '',
    String desc = '',
  }) async {
    final _req = <String, dynamic>{
      'groupName': groupName,
      'options': options.toJson(),
      'inviteMembers': inviteMembers,
      'inviteReason': inviteReason,
      'desc': desc,
    };
    EMLog.v('createGroup: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.createGroup, _req);
    EMLog.v('createGroup result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.createGroup] as Map<String, dynamic>?);
  }

  /// 增加群组管理员，需要owner权限
  ///
  /// 参数
  ///
  /// [groupId] 群组id
  /// [adminId] 成员id
  ///
  /// 返回
  ///
  /// [EMGroup] 群组属性
  ///
  Future<EMGroup> addGroupAdmin(String groupId, String adminId) async {
    final _req = <String, dynamic>{'groupId': groupId, 'adminId': adminId};
    EMLog.v('addGroupAdmin: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.addGroupAdmin, _req);
    EMLog.v('addGroupAdmin result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.addGroupAdmin] as Map<String, dynamic>?);
  }

  /// 删除群组管理员，需要owner权限
  ///
  /// 参数
  ///
  /// [groupId] 群组id
  /// [adminId] 成员id
  ///
  /// 返回
  ///
  /// [EMGroup] 群组属性
  ///
  Future<EMGroup> removeGroupAdmin(String groupId, String adminId) async {
    final _req = <String, dynamic>{'groupId': groupId, 'adminId': adminId};
    EMLog.v('removeGroupAdmin: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.removeGroupAdmin, _req);
    EMLog.v('removeGroupAdmin result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.removeGroupAdmin] as Map<String, dynamic>?);
  }

  /// 群组所有权给他人，需要owner权限
  ///
  /// 参数
  ///
  /// [groupId] 群组id
  /// [owner] 所有者id
  ///
  /// 返回
  ///
  /// [EMGroup] 群组属性
  ///
  Future<EMGroup> changeGroupOwner(String groupId, String owner) async {
    final _req = <String, dynamic>{'groupId': groupId, 'owner': owner};
    EMLog.v('changeGroupOwner: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.changeGroupOwner, _req);
    EMLog.v('changeGroupOwner result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.changeGroupOwner] as Map<String, dynamic>?);
  }

  /// 群组加人
  ///
  /// 参数
  ///
  /// [groupId] 群组id
  /// [members] 成员id数组
  /// [welcome] 欢迎消息
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<EMGroup> addUsersToGroup(String groupId, List<String> members,
      {String welcome = ''}) async {
    final _req = <String, dynamic>{
      'groupId': groupId,
      'members': members,
      'welcome': welcome,
    };
    EMLog.v('addUsersToGroup: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.addUsersToGroup, _req);
    EMLog.v('addUsersToGroup result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.addUsersToGroup] as Map<String, dynamic>?);
  }

  /// 群组踢人
  ///
  /// 参数
  ///
  /// [groupId] 群组id
  /// [members] 成员id数组
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<EMGroup> removeUserFromGroup(
      String groupId, List<String> members) async {
    final _req = <String, dynamic>{'groupId': groupId, 'members': members};
    EMLog.v('removeUserFromGroup: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.removeUserFromGroup, _req);
    EMLog.v('removeUserFromGroup result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.removeUserFromGroup] as Map<String, dynamic>?);
  }

  /// 加入公开群 [EMGroupStyle.PublicOpenJoin]
  ///
  /// 参数
  ///
  /// [groupId] 群组id
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<EMGroup> joinGroup(String groupId) async {
    final _req = <String, dynamic>{'groupId': groupId};
    EMLog.v('joinGroup: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.joinGroup, _req);
    EMLog.v('joinGroup result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.joinGroup] as Map<String, dynamic>?);
  }

  /// 申请加入公开群 [EMGroupStyle.PublicJoinNeedApproval]
  ///
  /// 参数
  ///
  /// [groupId] 群组id
  /// [reason] 原因
  ///
  /// 返回
  ///
  /// [bool] 是否成功
  ///
  Future<EMGroup> applyJoinToGroup(String groupId, {String reason = ''}) async {
    final _req = <String, dynamic>{'groupId': groupId, 'reason': reason};
    EMLog.v('applyJoinToGroup: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.applyJoinToGroup, _req);
    EMLog.v('applyJoinToGroup result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.applyJoinToGroup] as Map<String, dynamic>?);
  }

  /// 退出群组
  Future<bool> leaveGroup(String groupId) async {
    final _req = <String, dynamic>{'groupId': groupId};
    EMLog.v('leaveGroup: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.leaveGroup, _req);
    EMLog.v('leaveGroup result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null && _result.boolValue(EMSDKMethod.leaveGroup);
  }

  /// 解散群组
  Future<bool> destroyGroup(String groupId) async {
    final _req = <String, dynamic>{'groupId': groupId};
    EMLog.v('destroyGroup: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.destroyGroup, _req);
    EMLog.v('destroyGroup result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null && _result.boolValue(EMSDKMethod.destroyGroup);
  }

  /// 获取群组成员列表
  Future<EMCursorResult<String>> fetchGroupMembers(String groupId,
      {int pageSize = 200, String cursor = ''}) async {
    final _req = <String, dynamic>{
      'groupId': groupId,
      'cursor': cursor,
      'pageSize': pageSize,
    };
    EMLog.v('fetchGroupMembers: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.fetchGroupMembers, _req);
    EMLog.v('fetchGroupMembers result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMCursorResult<String>.fromJson(
        _result?[EMSDKMethod.fetchGroupMembers] as Map<String, dynamic>?,
        listItemFromJson: (dynamic value) => value as String);
  }

  /// 从服务器获取已加入的群组列表
  Future<List<EMGroup>> getJoinedGroupsFromServer(
      {int pageSize = 200, int pageNum = 1}) async {
    final _req = <String, dynamic>{'pageSize': pageSize, 'pageNum': pageNum};
    EMLog.v('getJoinedGroupsFromServer: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.getJoinedGroupsFromServer, _req);
    EMLog.v('getJoinedGroupsFromServer result: $_result');
    EMError.hasErrorFromResult(_result);
    final _list = <EMGroup>[];
    if (_result != null) {
      for (final v in (_result[EMSDKMethod.getJoinedGroupsFromServer] ??
          <dynamic>[]) as List) {
        _list.add(EMGroup.fromJson(v as Map<String, dynamic>?));
      }
    }
    return _list;
  }

  /// 从本地缓存中获取已加入的群组列表
  Future<List<EMGroup>> getAllGroups() async {
    EMLog.v('getAllGroups');
    final _result = await _channel
        .invokeMethod<Map<String, dynamic>>(EMSDKMethod.getAllGroups);
    EMLog.v('getAllGroups result: $_result');
    EMError.hasErrorFromResult(_result);
    final _list = <EMGroup>[];
    if (_result != null) {
      for (final v
          in (_result[EMSDKMethod.getAllGroups] ?? <dynamic>[]) as List) {
        _list.add(EMGroup.fromJson(v as Map<String, dynamic>?));
      }
    }
    return _list;
  }

  /// 从服务器获取公开群组列表
  Future<EMCursorResult<EMGroup>> getPublicGroupsFromServer(
      {int pageSize = 200, String cursor = ''}) async {
    final _req = <String, dynamic>{'pageSize': pageSize, 'cursor': cursor};
    EMLog.v('getPublicGroupsFromServer: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.getPublicGroupsFromServer, _req);
    EMLog.v('getPublicGroupsFromServer result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMCursorResult<EMGroup>.fromJson(
      _result?[EMSDKMethod.getPublicGroupsFromServer] as Map<String, dynamic>?,
      listItemFromJson: (dynamic value) =>
          EMGroup.fromJson(value as Map<String, dynamic>?),
    );
  }

  /// 更新群组名称
  Future<EMGroup> changeGroupName(String groupId, String name) async {
    final _req = <String, dynamic>{'name': name, 'groupId': groupId};
    EMLog.v('changeGroupName: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.changeGroupName, _req);
    EMLog.v('changeGroupName result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.changeGroupName] as Map<String, dynamic>?);
  }

  /// 更新群描述
  Future<EMGroup> changeGroupDescription(String groupId, String desc) async {
    final _req = <String, dynamic>{'desc': desc, 'groupId': groupId};
    EMLog.v('changeGroupDescription: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.changeGroupDescription, _req);
    EMLog.v('changeGroupDescription result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.changeGroupDescription] as Map<String, dynamic>?);
  }

  /// 从本地获取群组基本信息
  Future<EMGroup> getGroup(String groupId) async {
    final _req = <String, dynamic>{'groupId': groupId};
    EMLog.v('getGroup: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.getGroup, _req);
    EMLog.v('getGroup result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.getGroup] as Map<String, dynamic>?);
  }

  /// 从服务器获取群组基本信息
  Future<EMGroup> getGroupFromServer(String groupId) async {
    final _req = <String, dynamic>{'groupId': groupId};
    EMLog.v('getGroupFromServer: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.getGroupFromServer, _req);
    EMLog.v('getGroupFromServer result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.getGroupFromServer] as Map<String, dynamic>?);
  }

  /// 屏蔽群消息
  Future<EMGroup> blockGroupMessage(String groupId) async {
    final _req = <String, dynamic>{'groupId': groupId};
    EMLog.v('blockGroupMessage: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.blockGroupMessage, _req);
    EMLog.v('blockGroupMessage result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.blockGroupMessage] as Map<String, dynamic>?);
  }

  /// 恢复接收群消息
  Future<EMGroup> unblockGroupMessage(String groupId) async {
    final _req = <String, dynamic>{'groupId': groupId};
    EMLog.v('unblockGroupMessage: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.unblockGroupMessage, _req);
    EMLog.v('unblockGroupMessage result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.unblockGroupMessage] as Map<String, dynamic>?);
  }

  /// 将用户加到群组的黑名单，被加入黑名单的用户无法加入群，无法收发此群的消息
  Future<EMGroup> blockUser(String groupId, List<String> members) async {
    final _req = <String, dynamic>{'groupId': groupId, 'members': members};
    EMLog.v('blockUser: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.blockUser, _req);
    EMLog.v('blockUser result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.blockUser] as Map<String, dynamic>?);
  }

  /// 将用户从群组的黑名单移除
  Future<EMGroup> unblockUser(String groupId, List<String> members) async {
    final _req = <String, dynamic>{'groupId': groupId, 'members': members};
    EMLog.v('unblockUser: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.unblockUser, _req);
    EMLog.v('unblockUser result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.unblockUser] as Map<String, dynamic>?);
  }

  /// 获取群组的黑名单用户列表
  Future<List<String>> getBlockedUsers(String groupId,
      {int pageSize = 200, int pageNum = 1}) async {
    final _req = <String, dynamic>{
      'groupId': groupId,
      'pageNum': pageNum,
      'pageSize': pageSize
    };
    EMLog.v('getBlockedUsers: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.getBlockedUsers, _req);
    EMLog.v('getBlockedUsers result: $_result');
    EMError.hasErrorFromResult(_result);
    List<String> _list = [];
    if (_result != null) {
      _list =
          (_result[EMSDKMethod.getBlockedUsers] as List?)?.cast<String>() ?? [];
    }
    return _list;
  }

  /// 对群成员禁言，白名单中的用户不会被限制
  Future<EMGroup> muteGroupMembers(String groupId, List<String> members,
      {int duration = -1}) async {
    final _req = <String, dynamic>{
      'groupId': groupId,
      'members': members,
      'duration': duration
    };
    EMLog.v('muteGroupMembers: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.muteGroupMembers, _req);
    EMLog.v('muteGroupMembers result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.muteGroupMembers] as Map<String, dynamic>?);
  }

  /// 对群成员取消禁言
  Future<EMGroup> unMuteGroupMembers(
      String groupId, List<String> members) async {
    final _req = <String, dynamic>{'groupId': groupId, 'members': members};
    EMLog.v('unMuteGroupMembers: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.unMuteGroupMembers, _req);
    EMLog.v('unMuteGroupMembers result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.unMuteGroupMembers] as Map<String, dynamic>?);
  }

  /// 获取禁言列表
  Future<List<String>> fetchGroupMuteList(String groupId,
      {int pageSize = 200, int pageNum = 1}) async {
    final _req = <String, dynamic>{
      'groupId': groupId,
      'pageNum': pageNum,
      'pageSize': pageSize
    };
    EMLog.v('fetchGroupMuteList: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.fetchGroupMuteList, _req);
    EMLog.v('fetchGroupMuteList result: $_result');
    EMError.hasErrorFromResult(_result);
    List<String> _list = [];
    if (_result != null) {
      _list =
          (_result[EMSDKMethod.fetchGroupMuteList] as List?)?.cast<String>() ??
              [];
    }
    return _list;
  }

  /// 对所有群成员禁言，白名单中的用户不会被限制
  Future<EMGroup> muteAllMembers(String groupId) async {
    final _req = <String, dynamic>{'groupId': groupId};
    EMLog.v('muteAllMembers: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.muteAllMembers, _req);
    EMLog.v('muteAllMembers result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.muteAllMembers] as Map<String, dynamic>?);
  }

  /// 取消对所有群成员禁言
  Future<EMGroup> unMuteAllMembers(String groupId) async {
    final _req = <String, dynamic>{'groupId': groupId};
    EMLog.v('unMuteAllMembers: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.unMuteAllMembers, _req);
    EMLog.v('unMuteAllMembers result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.unMuteAllMembers] as Map<String, dynamic>?);
  }

  /// 将用户添加到白名单
  Future<EMGroup> addToGroupWhiteList(
    String groupId,
    List<String> members,
  ) async {
    final _req = <String, dynamic>{'groupId': groupId, 'members': members};
    EMLog.v('addToGroupWhiteList: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.addToGroupWhiteList, _req);
    EMLog.v('addToGroupWhiteList result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.addToGroupWhiteList] as Map<String, dynamic>?);
  }

  /// 将用户移出白名单
  Future<EMGroup> removeFromGroupWhiteList(
      String groupId, List<String> members) async {
    final _req = <String, dynamic>{'groupId': groupId, 'members': members};
    EMLog.v('removeFromGroupWhiteList: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.removeFromGroupWhiteList, _req);
    EMLog.v('removeFromGroupWhiteList result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(_result?[EMSDKMethod.removeFromGroupWhiteList]
        as Map<String, dynamic>?);
  }

  /// 判断自己是否在白名单中
  Future<bool> checkIfInGroupWhiteList(String groupId) async {
    final _req = <String, dynamic>{'groupId': groupId};
    EMLog.v('checkIfInGroupWhiteList: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.checkIfInGroupWhiteList, _req);
    EMLog.v('checkIfInGroupWhiteList result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null &&
        _result.boolValue(EMSDKMethod.checkIfInGroupWhiteList);
  }

  /// 获取白名单列表
  Future<List<String>> fetchGroupWhiteList(String groupId) async {
    final _req = <String, dynamic>{'groupId': groupId};
    EMLog.v('fetchGroupWhiteList: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.fetchGroupWhiteList, _req);
    EMLog.v('fetchGroupWhiteList result: $_result');
    EMError.hasErrorFromResult(_result);
    List<String> _list = [];
    if (_result != null) {
      _list =
          (_result[EMSDKMethod.fetchGroupWhiteList] as List?)?.cast<String>() ??
              [];
    }
    return _list;
  }

  /// 从服务器获取群公告
  Future<String> fetchGroupAnnouncement(String groupId) async {
    final _req = <String, dynamic>{'groupId': groupId};
    EMLog.v('fetchGroupAnnouncement: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.fetchGroupAnnouncement, _req);
    EMLog.v('fetchGroupAnnouncement result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result?.stringValue(EMSDKMethod.fetchGroupAnnouncement) ?? '';
  }

  /// 更新群公告
  Future<EMGroup> updateGroupAnnouncement(
      String groupId, String announcement) async {
    final _req = <String, dynamic>{
      'groupId': groupId,
      'announcement': announcement
    };
    EMLog.v('updateGroupAnnouncement: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.updateGroupAnnouncement, _req);
    EMLog.v('updateGroupAnnouncement result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.updateGroupAnnouncement] as Map<String, dynamic>?);
  }

  /// 上传群共享文件
  Future<bool> uploadGroupSharedFile(String groupId, String filePath) async {
    final _req = <String, dynamic>{'groupId': groupId, 'filePath': filePath};
    EMLog.v('uploadGroupSharedFile: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.uploadGroupSharedFile, _req);
    EMLog.v('uploadGroupSharedFile result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null &&
        _result.boolValue(EMSDKMethod.uploadGroupSharedFile);
  }

  /// 删除群共享文件
  Future<bool> deleteGroupSharedFile(String groupId, String fileId) async {
    final _req = <String, dynamic>{'groupId': groupId, 'fileId': fileId};
    EMLog.v('deleteGroupSharedFile: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.deleteGroupSharedFile, _req);
    EMLog.v('deleteGroupSharedFile result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null &&
        _result.boolValue(EMSDKMethod.deleteGroupSharedFile);
  }

  /// 获取群共享文件列表
  Future<List<EMGroupSharedFile>> fetchGroupSharedFileList(String groupId,
      {int pageSize = 200, int pageNum = 1}) async {
    final _req = <String, dynamic>{
      'groupId': groupId,
      'pageNum': pageNum,
      'pageSize': pageSize
    };
    EMLog.v('fetchGroupSharedFileList: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.fetchGroupSharedFileList, _req);
    EMLog.v('fetchGroupSharedFileList result: $_result');
    EMError.hasErrorFromResult(_result);
    final list = <EMGroupSharedFile>[];
    if (_result != null) {
      for (final v in (_result[EMSDKMethod.fetchGroupSharedFileList] ??
          <dynamic>[]) as List) {
        list.add(EMGroupSharedFile.fromJson(v as Map<String, dynamic>?));
      }
    }
    return list;
  }

  /// 下载群共享文件
  Future<bool> downloadGroupSharedFile(
      String groupId, String fileId, String savePath) async {
    final _req = <String, dynamic>{
      'groupId': groupId,
      'fileId': fileId,
      'savePath': savePath
    };
    EMLog.v('downloadGroupSharedFile: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.downloadGroupSharedFile, _req);
    EMLog.v('downloadGroupSharedFile result: $_result');
    EMError.hasErrorFromResult(_result);
    return _result != null &&
        _result.boolValue(EMSDKMethod.downloadGroupSharedFile);
  }

  /// 更新群扩展
  Future<EMGroup> updateGroupExtension(String groupId, String ext) async {
    final _req = <String, dynamic>{'groupId': groupId, 'ext': ext};
    EMLog.v('updateGroupExtension: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.updateGroupExtension, _req);
    EMLog.v('updateGroupExtension result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.updateGroupExtension] as Map<String, dynamic>?);
  }

  /// 获取免打扰的群组列表id
  Future<List<String>> getNoPushGroups() async {
    EMLog.v('getNoPushGroups');
    final _result = await _channel
        .invokeMethod<Map<String, dynamic>>(EMSDKMethod.getNoPushGroups);
    EMLog.v('getNoPushGroups result: $_result');
    EMError.hasErrorFromResult(_result);
    List<String> list = [];
    if (_result != null) {
      list =
          (_result[EMSDKMethod.getNoPushGroups] as List?)?.cast<String>() ?? [];
    }
    return list;
  }

  /// 同意公开群组申请，当群类型是EMGroupStyle.PublicJoinNeedApproval，
  /// 有人申请进群时，管理员和群主会收到申请，用该方法同意申请
  Future<EMGroup> acceptJoinGroup(String groupId, String username) async {
    final _req = <String, dynamic>{'groupId': groupId, 'username': username};
    EMLog.v('acceptJoinGroup: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.acceptJoinGroup, _req);
    EMLog.v('acceptJoinGroup result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.acceptJoinGroup] as Map<String, dynamic>?);
  }

  /// 拒绝公开群组申请，当群类型是EMGroupStyle.PublicJoinNeedApproval，
  /// 有人申请进群时，管理员和群主会收到申请，用该方法拒绝申请
  Future<EMGroup> declineJoinGroup(String groupId, String username,
      {String reason = ''}) async {
    final _req = <String, dynamic>{
      'groupId': groupId,
      'username': username,
      'reason': reason
    };
    EMLog.v('declineJoinGroup: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.declineJoinGroup, _req);
    EMLog.v('declineJoinGroup result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(
        _result?[EMSDKMethod.declineJoinGroup] as Map<String, dynamic>?);
  }

  /// 同意群邀请，当群组是PrivateOnlyOwnerInvite / PrivateMemberCanInvite时，
  /// 有人添加您入群时您会收到群邀请，用该方法同意群邀请
  Future<EMGroup> acceptInvitationFromGroup(
      String groupId, String inviter) async {
    final _req = <String, dynamic>{'groupId': groupId, 'inviter': inviter};
    EMLog.v('acceptInvitationFromGroup: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.acceptInvitationFromGroup, _req);
    EMLog.v('acceptInvitationFromGroup result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(_result?[EMSDKMethod.acceptInvitationFromGroup]
        as Map<String, dynamic>?);
  }

  /// 拒绝群邀请，当群组是PrivateOnlyOwnerInvite / PrivateMemberCanInvite时，
  /// 有人添加您入群时您会收到群邀请，用该方法拒绝群邀请
  Future<EMGroup> declineInvitationFromGroup(String groupId, String inviter,
      {String reason = ''}) async {
    final _req = <String, dynamic>{
      'groupId': groupId,
      'inviter': inviter,
      'reason': reason
    };
    EMLog.v('declineInvitationFromGroup: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.declineInvitationFromGroup, _req);
    EMLog.v('declineInvitationFromGroup result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(_result?[EMSDKMethod.declineInvitationFromGroup]
        as Map<String, dynamic>?);
  }

  /// 设置群组免打扰，设置后，当您不在线时您不会收到群推送
  Future<EMGroup> updatePushServiceForGroup(String groupId,
      {bool enable = true}) async {
    final _req = <String, dynamic>{'groupId': groupId, 'enable': enable};
    EMLog.v('updatePushServiceForGroup: req($_req)');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        EMSDKMethod.updatePushServiceForGroup, _req);
    EMLog.v('updatePushServiceForGroup result: $_result');
    EMError.hasErrorFromResult(_result);
    return EMGroup.fromJson(_result?[EMSDKMethod.updatePushServiceForGroup]
        as Map<String, dynamic>?);
  }

  /// 添加群组改变监听器
  void addGroupChangeListener(EMGroupChangeListener listener) {
    _groupChangeListeners.add(listener);
  }

  /// 移除群组改变监听器
  void removeGroupChangeListener(EMGroupChangeListener listener) {
    _groupChangeListeners.remove(listener);
  }

  /// 群组改变回调
  Future<void> _onGroupChanged(Map<String, dynamic>? map) async {
    if (map == null) {
      return;
    }
    final type = (map['type'] ?? '') as String;
    final groupId = (map['groupId'] ?? '') as String;
    final groupName = (map['groupName'] ?? '') as String;
    final inviter = (map['inviter'] ?? '') as String;
    final reason = (map['reason'] ?? '') as String;
    final invitee = (map['invitee'] ?? '') as String;
    final inviteMessage = (map['inviteMessage'] ?? '') as String;
    final applicant = (map['applicant'] ?? '') as String;
    final decliner = (map['decliner'] ?? '') as String;
    final accepter = (map['accepter'] ?? '') as String;
    final mutes = (map['mutes'] ?? <dynamic>[]) as List;
    final muteExpire = (map['muteExpire'] ?? 0) as int;
    final administrator = (map['administrator'] ?? '') as String;
    final newOwner = (map['newOwner'] ?? '') as String;
    final oldOwner = (map['oldOwner'] ?? '') as String;
    final member = (map['member'] ?? '') as String;
    final announcement = (map['announcement'] ?? '') as String;
    final sharedFile =
        EMGroupSharedFile.fromJson(map['sharedFile'] as Map<String, dynamic>?);
    final fileId = (map['fileId'] ?? '') as String;
    for (final listener in _groupChangeListeners) {
      switch (type) {
        case EMGroupChangeEvent.ON_INVITATION_RECEIVED:
          listener.onInvitationReceived(groupId, groupName, inviter, reason);
          break;
        case EMGroupChangeEvent.ON_INVITATION_ACCEPTED:
          listener.onInvitationAccepted(groupId, invitee, reason);
          break;
        case EMGroupChangeEvent.ON_INVITATION_DECLINED:
          listener.onInvitationDeclined(groupId, invitee, reason);
          break;
        case EMGroupChangeEvent.ON_AUTO_ACCEPT_INVITATION:
          listener.onAutoAcceptInvitationFromGroup(
              groupId, inviter, inviteMessage);
          break;
        case EMGroupChangeEvent.ON_USER_REMOVED:
          listener.onUserRemoved(groupId, groupName);
          break;
        case EMGroupChangeEvent.ON_REQUEST_TO_JOIN_RECEIVED:
          listener.onRequestToJoinReceived(
              groupId, groupName, applicant, reason);
          break;
        case EMGroupChangeEvent.ON_REQUEST_TO_JOIN_DECLINED:
          listener.onRequestToJoinDeclined(
              groupId, groupName, decliner, reason);
          break;
        case EMGroupChangeEvent.ON_REQUEST_TO_JOIN_ACCEPTED:
          listener.onRequestToJoinAccepted(groupId, groupName, accepter);
          break;
        case EMGroupChangeEvent.ON_GROUP_DESTROYED:
          listener.onGroupDestroyed(groupId, groupName);
          break;
        case EMGroupChangeEvent.ON_MUTE_LIST_ADDED:
          listener.onMuteListAdded(groupId, mutes, muteExpire);
          break;
        case EMGroupChangeEvent.ON_MUTE_LIST_REMOVED:
          listener.onMuteListRemoved(groupId, mutes);
          break;
        case EMGroupChangeEvent.ON_ADMIN_ADDED:
          listener.onAdminAdded(groupId, administrator);
          break;
        case EMGroupChangeEvent.ON_ADMIN_REMOVED:
          listener.onAdminRemoved(groupId, administrator);
          break;
        case EMGroupChangeEvent.ON_OWNER_CHANGED:
          listener.onOwnerChanged(groupId, newOwner, oldOwner);
          break;
        case EMGroupChangeEvent.ON_MEMBER_JOINED:
          listener.onMemberJoined(groupId, member);
          break;
        case EMGroupChangeEvent.ON_MEMBER_EXITED:
          listener.onMemberExited(groupId, member);
          break;
        case EMGroupChangeEvent.ON_ANNOUNCEMENT_CHANGED:
          listener.onAnnouncementChanged(groupId, announcement);
          break;
        case EMGroupChangeEvent.ON_SHARED_FILE_ADDED:
          listener.onSharedFileAdded(groupId, sharedFile);
          break;
        case EMGroupChangeEvent.ON_SHARED_FILE__DELETED:
          listener.onSharedFileDeleted(groupId, fileId);
          break;
      }
    }
  }
}
