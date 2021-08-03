package com.easemob.im_flutter_sdk;

public class EMSDKMethod {
  /// EMClient methods
  static final String init = "init";
  static final String createAccount = "createAccount";
  static final String login = "login";
  static final String logout = "logout";
  static final String changeAppKey = "changeAppKey";
  static final String isLoggedInBefore = "isLoggedInBefore";
  static final String uploadLog = "uploadLog";
  static final String compressLogs = "compressLogs";
  static final String kickDevice = "kickDevice";
  static final String kickAllDevices = "kickAllDevices";
  static final String getCurrentUser = "getCurrentUser";
  static final String getLoggedInDevicesFromServer = "getLoggedInDevicesFromServer";

  static final String onConnected = "onConnected";
  static final String onDisconnected = "onDisconnected";
  static final String onMultiDeviceEvent = "onMultiDeviceEvent";

  /// EMContactManager methods
  static final String getAllContactsFromServer = "getAllContactsFromServer";
  static final String getContactsFromLocal = "getContactsFromLocal";
  static final String addContact = "addContact";
  static final String deleteContact = "deleteContact";
  static final String acceptInvitation = "acceptInvitation";
  static final String declineInvitation = "declineInvitation";
  static final String getBlockListFromServer = "getBlockListFromServer";
  static final String getBlackListUsernames = "getBlackListUsernames";
  static final String addUserToBlockList = "addUserToBlockList";
  static final String removeUserFromBlockList = "removeUserFromBlockList";
  static final String getSelfIdsOnOtherPlatform = "getSelfIdsOnOtherPlatform";

  static final String onContactChanged = "onContactChanged";

  /// EMChatManager methods
  static final String sendMessage = "sendMessage";
  static final String resendMessage = "resendMessage";
  static final String ackMessageRead = "ackMessageRead";
  static final String ackConversationRead = "ackConversationRead";
  static final String recallMessage = "recallMessage";
  static final String getConversation = "getConversation";
  static final String markAllChatMsgAsRead = "markAllChatMsgAsRead";
  static final String getUnreadMessageCount = "getUnreadMessageCount";
  static final String updateChatMessage = "updateChatMessage";
  static final String downloadAttachment = "downloadAttachment";
  static final String downloadThumbnail = "downloadThumbnail";
  static final String importMessages = "importMessages";
  static final String loadAllConversations = "loadAllConversations";
  static final String getConversationsFromServer = "getConversationsFromServer";
  static final String deleteConversation = "deleteConversation";
  static final String fetchHistoryMessages = "fetchHistoryMessages";
  static final String searchChatMsgFromDB = "searchChatMsgFromDB";
  static final String getMessage = "getMessage";

  /// EMChatManager listener
  static final String onMessagesReceived = "onMessagesReceived";
  static final String onCmdMessagesReceived = "onCmdMessagesReceived";
  static final String onMessagesRead = "onMessagesRead";
  static final String onMessagesDelivered = "onMessagesDelivered";
  static final String onMessagesRecalled = "onMessagesRecalled";
  static final String onConversationUpdate = "onConversationUpdate";
  static final String onConversationHasRead = "onConversationHasRead";

  /// EMMessage listener
  static final String onMessageProgressUpdate = "onMessageProgressUpdate";
  static final String onMessageError = "onMessageError";
  static final String onMessageSuccess = "onMessageSuccess";
  static final String onMessageReadAck = "onMessageReadAck";
  static final String onMessageDeliveryAck = "onMessageDeliveryAck";
  static final String onMessageStatusChanged = "onMessageStatusChanged";

  /// EMConversation
  static final String getUnreadMsgCount = "getUnreadMsgCount";
  static final String markAllMessagesAsRead = "markAllMessagesAsRead";
  static final String markMessageAsRead = "markMessageAsRead";
  static final String syncConversationExt = "syncConversationExt";
  static final String syncConversationName = "syncConversationName";
  static final String removeMessage = "removeMessage";
  static final String getLatestMessage = "getLatestMessage";
  static final String getLatestMessageFromOthers = "getLatestMessageFromOthers";
  static final String clearAllMessages = "clearAllMessages";
  static final String insertMessage = "insertMessage";
  static final String appendMessage = "appendMessage";
  static final String updateConversationMessage = "updateConversationMessage";

  // 根据消息id获取消息
  static final String loadMsgWithId = "loadMsgWithId";
  // 根据起始消息id获取消息
  static final String loadMsgWithStartId = "loadMsgWithStartId";
  // 根据关键字获取消息
  static final String loadMsgWithKeywords = "loadMsgWithKeywords";
  // 根据消息类型获取消息
  static final String loadMsgWithMsgType = "loadMsgWithMsgType";
  // 通过时间获取消息
  static final String loadMsgWithTime = "loadMsgWithTime";

  // EMChatRoomManager
  static final String joinChatRoom = "joinChatRoom";
  static final String leaveChatRoom = "leaveChatRoom";
  static final String createChatRoom = "createChatRoom";
  static final String destroyChatRoom = "destroyChatRoom";
  static final String getAllChatRooms = "getAllChatRooms";
  static final String fetchPublicChatRoomsFromServer = "fetchPublicChatRoomsFromServer";
  static final String fetchChatRoomFromServer = "fetchChatRoomFromServer";
  static final String getChatRoomFromLocal = "getChatRoomFromLocal";
  static final String changeChatRoomSubject = "changeChatRoomSubject";
  static final String changeChatRoomDescription = "changeChatRoomDescription";
  static final String muteChatRoomMembers = "muteChatRoomMembers";
  static final String unMuteChatRoomMembers = "unMuteChatRoomMembers";
  static final String fetchChatRoomMuteList = "fetchChatRoomMuteList";
  static final String muteChatRoomAllMembers = "muteChatRoomAllMembers";
  static final String unMuteChatRoomAllMembers = "unMuteChatRoomAllMembers";
  static final String addToChatRoomWhiteList = "addToChatRoomWhiteList";
  static final String removeFromChatRoomWhiteList = "removeFromChatRoomWhiteList";
  static final String checkIfInChatRoomWhiteList = "checkIfInChatRoomWhiteList";
  static final String fetchChatRoomWhiteList = "fetchChatRoomWhiteList";
  static final String addChatRoomAdmin = "addChatRoomAdmin";
  static final String removeChatRoomAdmin = "removeChatRoomAdmin";
  static final String fetchChatRoomMembers = "fetchChatRoomMembers";
  static final String removeChatRoomMembers = "removeChatRoomMembers";
  static final String blockChatRoomMembers = "blockChatRoomMembers";
  static final String unBlockChatRoomMembers = "unBlockChatRoomMembers";
  static final String fetchChatRoomBlockList = "fetchChatRoomBlockList";
  static final String fetchChatRoomAnnouncement = "fetchChatRoomAnnouncement";
  static final String updateChatRoomAnnouncement = "updateChatRoomAnnouncement";
  static final String changeChatRoomOwner = "changeChatRoomOwner";

  // EMChatRoomManagerListener
  static final String onChatRoomChanged = "onChatRoomChanged";

  /// EMGroupManager
  static final String createGroup = "createGroup";
  static final String addGroupAdmin = "addGroupAdmin";
  static final String removeGroupAdmin = "removeGroupAdmin";
  static final String changeGroupOwner = "changeGroupOwner";
  static final String addUsersToGroup = "addUsersToGroup";
  static final String removeUserFromGroup = "removeUserFromGroup";
  static final String joinGroup = "joinGroup";
  static final String applyJoinToGroup = "applyJoinToGroup";
  static final String leaveGroup = "leaveGroup";
  static final String destroyGroup = "destroyGroup";
  static final String fetchGroupMembers = "fetchGroupMembers";
  static final String getJoinedGroupsFromServer = "getJoinedGroupsFromServer";
  static final String getAllGroups = "getAllGroups";
  static final String getPublicGroupsFromServer = "getPublicGroupsFromServer";
  static final String changeGroupName = "changeGroupName";
  static final String changeGroupDescription = "changeGroupDescription";
  static final String getGroup = "getGroup";
  static final String getGroupFromServer = "getGroupFromServer";
  static final String blockGroupMessage = "blockGroupMessage";
  static final String unblockGroupMessage = "unblockGroupMessage";
  static final String blockUser = "blockUser";
  static final String unblockUser = "unblockUser";
  static final String getBlockedUsers = "getBlockedUsers";
  static final String muteGroupMembers = "muteGroupMembers";
  static final String unMuteGroupMembers = "unMuteGroupMembers";
  static final String fetchGroupMuteList = "fetchGroupMuteList";
  static final String muteAllMembers = "muteAllMembers";
  static final String unMuteAllMembers = "unMuteAllMembers";
  static final String addToGroupWhiteList = "addToGroupWhiteList";
  static final String removeFromGroupWhiteList = "removeFromGroupWhiteList";
  static final String checkIfInGroupWhiteList = "checkIfInGroupWhiteList";
  static final String fetchGroupWhiteList = "fetchGroupWhiteList";
  static final String updateGroupAnnouncement = "updateGroupAnnouncement";
  static final String fetchGroupAnnouncement = "fetchGroupAnnouncement";
  static final String uploadGroupSharedFile = "uploadGroupSharedFile";
  static final String deleteGroupSharedFile = "deleteGroupSharedFile";
  static final String fetchGroupSharedFileList = "fetchGroupSharedFileList";
  static final String downloadGroupSharedFile = "downloadGroupSharedFile";
  static final String updateGroupExtension = "updateGroupExtension";
  static final String getNoPushGroups = "getNoPushGroups";
  static final String acceptJoinGroup = "acceptJoinGroup";
  static final String declineJoinGroup = "declineJoinGroup";
  static final String acceptInvitationFromGroup = "acceptInvitationFromGroup";
  static final String declineInvitationFromGroup = "declineInvitationFromGroup";
  static final String updatePushServiceForGroup = "updatePushServiceForGroup";

  /// EMGroupManagerListener
  static final String onGroupChanged = "onGroupChanged";

  /// EMPushManager
  static final String getImPushConfig = "getImPushConfig";
  static final String getImPushConfigFromServer = "getImPushConfigFromServer";
  static final String updatePushNickname = "updatePushNickname";
  static final String updateHMSPushToken = "updateHMSPushToken";
  static final String updateFCMPushToken = "updateFCMPushToken";

  /// ImPushConfig
  static final String imPushNoDisturb = "imPushNoDisturb";
  static final String updateImPushStyle = "updateImPushStyle";
  static final String updateGroupPushService = "updateGroupPushService";
  static final String getNoDisturbGroups = "getNoDisturbGroups";

  /// EMUserInfoManager
  static final String updateOwnInfo = "updateOwnInfo";
  static final String updateOwnInfoByAttribute = "updateOwnInfoByAttribute";
  static final String fetchUserInfoByUserId = "fetchUserInfoByUserId";
  static final String fetchUserInfoByAttribute = "fetchUserInfoByAttribute";
}
