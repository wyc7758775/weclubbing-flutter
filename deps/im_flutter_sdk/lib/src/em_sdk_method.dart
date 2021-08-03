// ignore_for_file: public_member_api_docs

/// api
class EMSDKMethod {
  /// EMClient methodsF
  static const String init = 'init';
  static const String createAccount = 'createAccount';
  static const String login = 'login';
  static const String logout = 'logout';
  static const String changeAppKey = 'changeAppKey';
  static const String isLoggedInBefore = 'isLoggedInBefore';
  static const String uploadLog = 'uploadLog';
  static const String compressLogs = 'compressLogs';
  static const String kickDevice = 'kickDevice';
  static const String kickAllDevices = 'kickAllDevices';
  static const String getCurrentUser = 'getCurrentUser';
  static const String getLoggedInDevicesFromServer =
      'getLoggedInDevicesFromServer';

  /// EMClient listener
  static const String onConnected = 'onConnected';
  static const String onDisconnected = 'onDisconnected';
  static const String onMultiDeviceEvent = 'onMultiDeviceEvent';

  /// EMContactManager methods
  static const String getAllContactsFromServer = 'getAllContactsFromServer';
  static const String getContactsFromLocal = 'getContactsFromLocal';
  static const String addContact = 'addContact';
  static const String deleteContact = 'deleteContact';
  static const String acceptInvitation = 'acceptInvitation';
  static const String declineInvitation = 'declineInvitation';
  static const String getBlackListFromServer = 'getBlackListFromServer';
  static const String getBlackListUsernames = 'getBlackListUsernames';
  static const String addUserToBlackList = 'addUserToBlackList';
  static const String removeUserFromBlackList = 'removeUserFromBlackList';
  static const String getSelfIdsOnOtherPlatform = 'getSelfIdsOnOtherPlatform';

  /// EMContactManager listener
  static const String onContactChanged = 'onContactChanged';

  /// EMChatManager methods
  static const String sendMessage = 'sendMessage';
  static const String resendMessage = 'resendMessage';
  static const String ackMessageRead = 'ackMessageRead';
  static const String ackConversationRead = 'ackConversationRead';
  static const String recallMessage = 'recallMessage';
  static const String getConversation = 'getConversation';
  static const String markAllChatMsgAsRead = 'markAllChatMsgAsRead';
  static const String getUnreadMessageCount = 'getUnreadMessageCount';
  static const String updateChatMessage = 'updateChatMessage';
  static const String downloadAttachment = 'downloadAttachment';
  static const String downloadThumbnail = 'downloadThumbnail';
  static const String importMessages = 'importMessages';
  static const String loadAllConversations = 'loadAllConversations';
  static const String getConversationsFromServer = 'getConversationsFromServer';
  static const String deleteConversation = 'deleteConversation';
  static const String updateConversationsName = 'updateConversationsName';
  static const String fetchHistoryMessages = 'fetchHistoryMessages';
  static const String searchChatMsgFromDB = 'searchChatMsgFromDB';
  static const String getMessage = 'getMessage';

  /// EMChatManager listener
  static const String onMessagesReceived = 'onMessagesReceived';
  static const String onCmdMessagesReceived = 'onCmdMessagesReceived';
  static const String onMessagesRead = 'onMessagesRead';
  static const String onMessagesDelivered = 'onMessagesDelivered';
  static const String onMessagesRecalled = 'onMessagesRecalled';
  static const String onMessageChanged = 'onMessageChanged';

  static const String onConversationUpdate = 'onConversationUpdate';
  static const String onConversationHasRead = 'onConversationHasRead';

  /// EMMessage listener
  static const String onMessageProgressUpdate = 'onMessageProgressUpdate';
  static const String onMessageError = 'onMessageError';
  static const String onMessageSuccess = 'onMessageSuccess';
  static const String onMessageReadAck = 'onMessageReadAck';
  static const String onMessageDeliveryAck = 'onMessageDeliveryAck';
  static const String onMessageStatusChanged = 'onMessageStatusChanged';

  /// EMConversation
  static const String getUnreadMsgCount = 'getUnreadMsgCount';
  static const String markAllMessagesAsRead = 'markAllMessagesAsRead';
  static const String markMessageAsRead = 'markMessageAsRead';
  static const String syncConversationExt = 'syncConversationExt';
  static const String syncConversationName = 'syncConversationName';
  static const String removeMessage = 'removeMessage';
  static const String getLatestMessage = 'getLatestMessage';
  static const String getLatestMessageFromOthers = 'getLatestMessageFromOthers';
  static const String clearAllMessages = 'clearAllMessages';
  static const String insertMessage = 'insertMessage';
  static const String appendMessage = 'appendMessage';
  static const String updateConversationMessage = 'updateConversationMessage';

  // 根据消息id获取消息
  static const String loadMsgWithId = 'loadMsgWithId';

  // 根据起始消息id获取消息
  static const String loadMsgWithStartId = 'loadMsgWithStartId';

  // 根据关键字获取消息
  static const String loadMsgWithKeywords = 'loadMsgWithKeywords';

  // 根据消息类型获取消息
  static const String loadMsgWithMsgType = 'loadMsgWithMsgType';

  // 通过时间获取消息
  static const String loadMsgWithTime = 'loadMsgWithTime';

  /// EMChatRoomManager methods
  static const String joinChatRoom = 'joinChatRoom';
  static const String leaveChatRoom = 'leaveChatRoom';
  static const String createChatRoom = 'createChatRoom';
  static const String destroyChatRoom = 'destroyChatRoom';
  static const String getAllChatRooms = 'getAllChatRooms';
  static const String fetchPublicChatRoomsFromServer =
      'fetchPublicChatRoomsFromServer';
  static const String fetchChatRoomFromServer = 'fetchChatRoomFromServer';
  static const String getChatRoomFromLocal = 'getChatRoomFromLocal';
  static const String changeChatRoomSubject = 'changeChatRoomSubject';
  static const String changeChatRoomDescription = 'changeChatRoomDescription';
  static const String muteChatRoomMembers = 'muteChatRoomMembers';
  static const String unMuteChatRoomMembers = 'unMuteChatRoomMembers';
  static const String fetchChatRoomMuteList = 'fetchChatRoomMuteList';
  static const String muteChatRoomAllMembers = 'muteChatRoomAllMembers';
  static const String unMuteChatRoomAllMembers = 'unMuteChatRoomAllMembers';
  static const String addToChatRoomWhiteList = 'addToChatRoomWhiteList';
  static const String removeFromChatRoomWhiteList =
      'removeFromChatRoomWhiteList';
  static const String checkIfInChatRoomWhiteList = 'checkIfInChatRoomWhiteList';
  static const String fetchChatRoomWhiteList = 'fetchChatRoomWhiteList';
  static const String addChatRoomAdmin = 'addChatRoomAdmin';
  static const String removeChatRoomAdmin = 'removeChatRoomAdmin';
  static const String fetchChatRoomMembers = 'fetchChatRoomMembers';
  static const String removeChatRoomMembers = 'removeChatRoomMembers';
  static const String blockChatRoomMembers = 'blockChatRoomMembers';
  static const String unBlockChatRoomMembers = 'unBlockChatRoomMembers';
  static const String fetchChatRoomBlockList = 'fetchChatRoomBlockList';
  static const String fetchChatRoomAnnouncement = 'fetchChatRoomAnnouncement';
  static const String updateChatRoomAnnouncement = 'updateChatRoomAnnouncement';
  static const String changeChatRoomOwner = 'changeChatRoomOwner';

  /// EMChatRoomManagerListener
  static const String chatRoomChange = 'onChatRoomChanged';

  /// EMGroupManager
  static const String createGroup = 'createGroup';
  static const String addGroupAdmin = 'addGroupAdmin';
  static const String removeGroupAdmin = 'removeGroupAdmin';
  static const String changeGroupOwner = 'changeGroupOwner';
  static const String addUsersToGroup = 'addUsersToGroup';
  static const String removeUserFromGroup = 'removeUserFromGroup';
  static const String joinGroup = 'joinGroup';
  static const String applyJoinToGroup = 'applyJoinToGroup';
  static const String leaveGroup = 'leaveGroup';
  static const String destroyGroup = 'destroyGroup';
  static const String fetchGroupMembers = 'fetchGroupMembers';
  static const String getJoinedGroupsFromServer = 'getJoinedGroupsFromServer';
  static const String getAllGroups = 'getAllGroups';
  static const String getPublicGroupsFromServer = 'getPublicGroupsFromServer';
  static const String changeGroupName = 'changeGroupName';
  static const String changeGroupDescription = 'changeGroupDescription';
  static const String getGroup = 'getGroup';
  static const String getGroupFromServer = 'getGroupFromServer';
  static const String blockGroupMessage = 'blockGroupMessage';
  static const String unblockGroupMessage = 'unblockGroupMessage';
  static const String blockUser = 'blockUser';
  static const String unblockUser = 'unblockUser';
  static const String getBlockedUsers = 'getBlockedUsers';
  static const String muteGroupMembers = 'muteGroupMembers';
  static const String unMuteGroupMembers = 'unMuteGroupMembers';
  static const String fetchGroupMuteList = 'fetchGroupMuteList';
  static const String muteAllMembers = 'muteAllMembers';
  static const String unMuteAllMembers = 'unMuteAllMembers';
  static const String addToGroupWhiteList = 'addToGroupWhiteList';
  static const String removeFromGroupWhiteList = 'removeFromGroupWhiteList';
  static const String checkIfInGroupWhiteList = 'checkIfInGroupWhiteList';
  static const String fetchGroupWhiteList = 'fetchGroupWhiteList';
  static const String updateGroupAnnouncement = 'updateGroupAnnouncement';
  static const String fetchGroupAnnouncement = 'fetchGroupAnnouncement';
  static const String uploadGroupSharedFile = 'uploadGroupSharedFile';
  static const String deleteGroupSharedFile = 'deleteGroupSharedFile';
  static const String fetchGroupSharedFileList = 'fetchGroupSharedFileList';
  static const String downloadGroupSharedFile = 'downloadGroupSharedFile';
  static const String updateGroupExtension = 'updateGroupExtension';
  static const String getNoPushGroups = 'getNoPushGroups';
  static const String acceptJoinGroup = 'acceptJoinGroup';
  static const String declineJoinGroup = 'declineJoinGroup';
  static const String acceptInvitationFromGroup = 'acceptInvitationFromGroup';
  static const String declineInvitationFromGroup = 'declineInvitationFromGroup';
  static const String updatePushServiceForGroup = 'updatePushServiceForGroup';

  /// EMGroupManagerListener
  static const String onGroupChanged = 'onGroupChanged';

  /// EMPushManager
  static const String getImPushConfig = 'getImPushConfig';
  static const String getImPushConfigFromServer = 'getImPushConfigFromServer';
  static const String updatePushNickname = 'updatePushNickname';
  static const String updateHMSPushToken = 'updateHMSPushToken';
  static const String updateFCMPushToken = 'updateFCMPushToken';
  static const String updateAPNsPushToken = 'updateAPNsPushToken';

  /// ImPushConfig
  static const String imPushNoDisturb = 'imPushNoDisturb';
  static const String updateImPushStyle = 'updateImPushStyle';
  static const String updateGroupPushService = 'updateGroupPushService';
  static const String getNoDisturbGroups = 'getNoDisturbGroups';

  /// EMUserInfoManager methods
  static const String updateOwnInfo = 'updateOwnInfo';
  static const String updateOwnInfoByAttribute = 'updateOwnInfoByAttribute';
  static const String fetchUserInfoByUserId = 'fetchUserInfoByUserId';
  static const String fetchUserInfoByAttribute = 'fetchUserInfoByAttribute';
}
