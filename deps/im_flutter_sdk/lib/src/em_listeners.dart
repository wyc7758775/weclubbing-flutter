// ignore_for_file: constant_identifier_names

import 'models/em_group.dart';

/// 网络连接监听类
abstract class EMConnectionListener {
  /// 网络连接成功
  void onConnected();

  /// 网络连接失败
  ///
  /// 参数
  ///
  /// [errorCode] 错误码
  ///
  void onDisconnected(int errorCode);
}

/// 多设备监听类
abstract class EMMultiDeviceListener {
  /// 好友多设备事件回调
  void onMultiDeviceContactEvent(
      EMMultiDeviceEvent event, String target, String ext);

  /// 群组多设备事件回调
  void onMultiDeviceGroupEvent(
      EMMultiDeviceEvent event, String target, List<String> usernames);
}

/// 多设备事件类型
/// 用户UserA，登录2台机子DeviceA1和DeviceA2，另有一个用户UserB
///
enum EMMultiDeviceEvent {
  /// -1 默认
  UNKNOW,

  /// 2 UserB和UserA是好友，UserA在DeviceA1上删除了UserB，DeviceA2会收到该回调
  CONTACT_REMOVE,

  /// 3 UserB向UserA发送加好友申请，UserA在DeviceA1上同意了该请求，DeviceA2会收到该回调
  CONTACT_ACCEPT,

  /// 4 UserB向UserA发送加好友申请，UserA在DeviceA1上拒绝了该请求，DeviceA2会收到该回调
  CONTACT_DECLINE,

  /// 5 UserA在DeviceA1上将UserB加入黑名单，DeviceA2会收到该回调
  CONTACT_BAN,

  /// 6 UserA在DeviceA1上将UserB从黑名单中移除，DeviceA2会收到该回调
  CONTACT_ALLOW,

  /// 10 UserA在DeviceA1上创建了群组Group，DeviceA2会收到该回调
  GROUP_CREATE,

  /// 11 UserA在DeviceA1上销毁了群组Group，DeviceA2会收到该回调
  GROUP_DESTROY,

  /// 12 UserA在DeviceA1上主动加入了群组Group，DeviceA2会收到该回调
  GROUP_JOIN,

  /// 13 UserA在DeviceA1上退出了群组Group，DeviceA2会收到该回调
  GROUP_LEAVE,

  /// 14 UserA在DeviceA1上发送了申请进入Group，DeviceA2会收到该回调
  GROUP_APPLY,

  /// 15 UserA收到UserB的入群申请，UserA在DeviceA1上同意了该申请，DeviceA2会收到该回调
  GROUP_APPLY_ACCEPT,

  /// 16 UserA收到UserB的入群申请，UserA在DeviceA1上拒绝了该申请，DeviceA2会收到该回调
  GROUP_APPLY_DECLINE,

  /// 17 UserA在DeviceA1上邀请了某些人进入GroupA，DeviceA2会收到该回调
  GROUP_INVITE,

  /// 18 UserBUserA加入群组,UserA在DeviceA1上同意了UserB的邀请，DeviceA2会收到该回调
  GROUP_INVITE_ACCEPT,

  /// 19 UserB邀请UserA加入群组,UserA在DeviceA1上拒绝了UserB的邀请，DeviceA2会收到该回调
  GROUP_INVITE_DECLINE,

  /// 20 UserA在DeviceA1上将某些成员从GroupA中踢出，DeviceA2会收到该回调
  GROUP_KICK,

  /// 21 UserA在DeviceA1上将某些成员加入GroupA黑名单，DeviceA2会收到该回调
  GROUP_BAN,

  /// 22 UserA在DeviceA1上将某些成员从GroupA黑名单中移除，DeviceA2会收到该回调
  GROUP_ALLOW,

  /// 23 UserA在DeviceA1上屏蔽了GroupA的消息，DeviceA2会收到该回调
  GROUP_BLOCK,

  /// 24 UserA在DeviceA1上取消了屏蔽GroupA的消息，DeviceA2会收到该回调
  GROUP_UNBLOCK,

  /// 25 UserA在DeviceA1上更新了GroupA的群主，DeviceA2会收到该回调
  GROUP_ASSIGN_OWNER,

  /// 26 UserA在DeviceA1上添加了GroupA的管理员，DeviceA2会收到该回调
  GROUP_ADD_ADMIN,

  /// 27 UserA在DeviceA1上移除了GroupA的管理员，DeviceA2会收到该回调
  GROUP_REMOVE_ADMIN,

  /// 28 UserA在DeviceA1上禁言了GroupA的某些成员，DeviceA2会收到该回调
  GROUP_ADD_MUTE,

  /// 29 UserA在DeviceA1上移除了GroupA的某些禁言成员，DeviceA2会收到该回调
  GROUP_REMOVE_MUTE,
}

/// 好友监听类
///
abstract class EMContactEventListener {
  /// 被[userName]添加为好友回调
  void onContactAdded(String userName);

  /// 被[userName]从好友中删除回调
  void onContactDeleted(String userName);

  /// 收到[userName]的好友申请，原因是[reason]回调
  void onContactInvited(String userName, String reason);

  /// 发出的好友申请被[userName]同意回调
  void onFriendRequestAccepted(String userName);

  /// 发出的好友申请被[userName]拒绝回调
  void onFriendRequestDeclined(String userName);
}

/// 会话监听类
abstract class EMConversationListener {
  /// 会话更新回调
  void onConversationUpdate();
}

/// 聊天室事件
class EMChatRoomEvent {
  ///
  static const String ON_CHAT_ROOM_DESTROYED = "onChatRoomDestroyed";

  ///
  static const String ON_MEMBER_JOINED = "onMemberJoined";

  ///
  static const String ON_MEMBER_EXITED = "onMemberExited";

  ///
  static const String ON_REMOVED_FROM_CHAT_ROOM = "onRemovedFromChatRoom";

  ///
  static const String ON_MUTE_LIST_ADDED = "onMuteListAdded";

  ///
  static const String ON_MUTE_LIST_REMOVED = "onMuteListRemoved";

  ///
  static const String ON_ADMIN_ADDED = "onAdminAdded";

  ///
  static const String ON_ADMIN_REMOVED = "onAdminRemoved";

  ///
  static const String ON_OWNER_CHANGED = "onOwnerChanged";

  ///
  static const String ON_ANNOUNCEMENT_CHANGED = "onAnnouncementChanged";
}

/// 聊天室事件类
abstract class EMChatRoomEventListener {
  /// id是[roomId],名称是[roomName]的聊天室被销毁
  void onChatRoomDestroyed(String roomId, String roomName);

  /// 有用户[participant]加入id是[roomId]的聊天室
  void onMemberJoined(String roomId, String participant);

  /// 有用户[participant]离开id是[roomId]，名字是[roomName]的聊天室
  void onMemberExited(String roomId, String roomName, String participant);

  /// 用户[participant]被id是[roomId],名称[roomName]的聊天室删除
  void onRemovedFromChatRoom(
      String roomId, String roomName, String participant);

  /// id是[roomId]的聊天室禁言列表[mutes]有增加
  void onMuteListAdded(String roomId, List mutes, String expireTime);

  /// id是[roomId]的聊天室禁言列表[mutes]有减少
  void onMuteListRemoved(String roomId, List mutes);

  /// id是[roomId]的聊天室增加id是[admin]管理员
  void onAdminAdded(String roomId, String admin);

  /// id是[roomId]的聊天室移除id是[admin]管理员
  void onAdminRemoved(String roomId, String admin);

  /// id是[roomId]的聊天室所有者由[oldOwner]变更为[newOwner]
  void onOwnerChanged(String roomId, String newOwner, String oldOwner);

  /// id是[roomId]的聊天室公告变为[announcement]
  void onAnnouncementChanged(String roomId, String announcement);
}

/// 群组改变事件
class EMGroupChangeEvent {
  ///
  static const String ON_INVITATION_RECEIVED = "onInvitationReceived";

  ///
  static const String ON_INVITATION_ACCEPTED = "onInvitationAccepted";

  ///
  static const String ON_INVITATION_DECLINED = "onInvitationDeclined";

  ///
  static const String ON_AUTO_ACCEPT_INVITATION =
      "onAutoAcceptInvitationFromGroup";

  ///
  static const String ON_USER_REMOVED = "onUserRemoved";

  ///
  static const String ON_REQUEST_TO_JOIN_RECEIVED = "onRequestToJoinReceived";

  ///
  static const String ON_REQUEST_TO_JOIN_DECLINED = "onRequestToJoinDeclined";

  ///
  static const String ON_REQUEST_TO_JOIN_ACCEPTED = "onRequestToJoinAccepted";

  ///
  static const String ON_GROUP_DESTROYED = "onGroupDestroyed";

  ///
  static const String ON_MUTE_LIST_ADDED = "onMuteListAdded";

  ///
  static const String ON_MUTE_LIST_REMOVED = "onMuteListRemoved";

  ///
  static const String ON_ADMIN_ADDED = "onAdminAdded";

  ///
  static const String ON_ADMIN_REMOVED = "onAdminRemoved";

  ///
  static const String ON_OWNER_CHANGED = "onOwnerChanged";

  ///
  static const String ON_MEMBER_JOINED = "onMemberJoined";

  ///
  static const String ON_MEMBER_EXITED = "onMemberExited";

  ///
  static const String ON_ANNOUNCEMENT_CHANGED = "onAnnouncementChanged";

  ///
  static const String ON_SHARED_FILE_ADDED = "onSharedFileAdded";

  ///
  static const String ON_SHARED_FILE__DELETED = "onSharedFileDeleted";
}

/// 群组改变监听类
abstract class EMGroupChangeListener {
  /// id是[groupId], 名称是[groupName]的群邀请,邀请人是[inviter],理由是[reason]
  void onInvitationReceived(
      String groupId, String groupName, String inviter, String reason);

  /// 收到用户[applicant]申请加入id是[groupId], 名称是[groupName]的群，原因是[reason]
  void onRequestToJoinReceived(
      String groupId, String groupName, String applicant, String reason);

  /// 入群申请被同意
  void onRequestToJoinAccepted(
      String groupId, String groupName, String accepter);

  /// 入群申请被拒绝
  void onRequestToJoinDeclined(
      String groupId, String groupName, String decliner, String reason);

  /// 入群邀请被同意
  void onInvitationAccepted(String groupId, String invitee, String reason);

  /// 入群邀请被拒绝
  void onInvitationDeclined(String groupId, String invitee, String reason);

  /// 被移出群组
  void onUserRemoved(String groupId, String groupName);

  /// 群组解散
  void onGroupDestroyed(String groupId, String groupName);

  /// 自动同意加群
  void onAutoAcceptInvitationFromGroup(
      String groupId, String inviter, String inviteMessage);

  /// 群禁言列表增加
  void onMuteListAdded(String groupId, List mutes, int muteExpire);

  /// 群禁言列表减少
  void onMuteListRemoved(String groupId, List mutes);

  /// 群管理增加
  void onAdminAdded(String groupId, String administrator);

  /// 群管理被移除
  void onAdminRemoved(String groupId, String administrator);

  /// 群所有者变更
  void onOwnerChanged(String groupId, String newOwner, String oldOwner);

  /// 有用户加入群
  void onMemberJoined(String groupId, String member);

  /// 有用户离开群
  void onMemberExited(String groupId, String member);

  /// 群公告变更
  void onAnnouncementChanged(String groupId, String announcement);

  /// 群共享文件增加
  void onSharedFileAdded(String groupId, EMGroupSharedFile sharedFile);

  /// 群共享文件被删除
  void onSharedFileDeleted(String groupId, String fileId);
}
