#import <Foundation/Foundation.h>

static NSString *const EMMethodKeyDebugLog = @"debugLog";
static NSString *const EMMethodKeyErrorLog = @"errorLog";

#pragma mark - EMClientWrapper
static NSString *const EMMethodKeyInit = @"init";
static NSString *const EMMethodKeyCreateAccount = @"createAccount";
static NSString *const EMMethodKeyLogin = @"login";
static NSString *const EMMethodKeyLogout = @"logout";
static NSString *const EMMethodKeyChangeAppKey = @"changeAppKey";
static NSString *const EMMethodKeyIsLoggedInBefore = @"isLoggedInBefore";
static NSString *const EMMethodKeyUploadLog = @"uploadLog";
static NSString *const EMMethodKeyCompressLogs = @"compressLogs";
static NSString *const EMMethodKeyKickDevice = @"kickDevice";
static NSString *const EMMethodKeyKickAllDevices = @"kickAllDevices";
static NSString *const EMMethodKeyGetCurrentUser = @"getCurrentUser";
static NSString *const EMMethodKeyGetLoggedInDevicesFromServer = @"getLoggedInDevicesFromServer";

#pragma mark - EMClientDelegate
static NSString *const EMMethodKeyOnConnected = @"onConnected";
static NSString *const EMMethodKeyOnDisconnected = @"onDisconnected";
static NSString *const EMMethodKeyOnMultiDeviceEvent = @"onMultiDeviceEvent";

#pragma mark - EMContactManagerWrapper
static NSString *const EMMethodKeyGetAllContactsFromServer = @"getAllContactsFromServer";
static NSString *const EMMethodKeyGetContactsFromLocal = @"getContactsFromLocal";
static NSString *const EMMethodKeyAddContact = @"addContact";
static NSString *const EMMethodKeyDeleteContact = @"deleteContact";
static NSString *const EMMethodKeyAcceptInvitation = @"acceptInvitation";
static NSString *const EMMethodKeyDeclineInvitation = @"declineInvitation";
static NSString *const EMMethodKeyGetBlackListFromServer = @"getBlackListFromServer";
static NSString *const EMMethodKeyGetBlackListUsernames = @"getBlackListUsernames";
static NSString *const EMMethodKeyAddUserToBlackList = @"addUserToBlackList";
static NSString *const EMMethodKeyRemoveUserFromBlackList = @"removeUserFromBlackList";
static NSString *const EMMethodKeyGetSelfIdsOnOtherPlatform = @"getSelfIdsOnOtherPlatform";

#pragma mark - EMContactDelegate
static NSString *const EMMethodKeyOnContactChanged = @"onContactChanged";

#pragma mark - EMChatManagerWrapper
static NSString *const EMMethodKeySendMessage = @"sendMessage";
static NSString *const EMMethodKeyResendMessage = @"resendMessage";
static NSString *const EMMethodKeyAckMessageRead = @"ackMessageRead";
static NSString *const EMMethodKeyAckConversationRead = @"ackConversationRead";
static NSString *const EMMethodKeyRecallMessage = @"recallMessage";
static NSString *const EMMethodKeyGetConversation = @"getConversation";
static NSString *const EMMethodKeyMarkAllChatMsgAsRead = @"markAllChatMsgAsRead";
static NSString *const EMMethodKeyGetUnreadMessageCount = @"getUnreadMessageCount";
static NSString *const EMMethodKeyUpdateChatMessage = @"updateChatMessage";
static NSString *const EMMethodKeyDownloadAttachment = @"downloadAttachment";
static NSString *const EMMethodKeyDownloadThumbnail = @"downloadThumbnail";
static NSString *const EMMethodKeyImportMessages = @"importMessages";
static NSString *const EMMethodKeyLoadAllConversations = @"loadAllConversations";
static NSString *const EMMethodKeyGetConversationsFromServer = @"getConversationsFromServer";

static NSString *const EMMethodKeyDeleteConversation = @"deleteConversation";
//static NSString * const EMMethodKeySetVoiceMessageListened = @"setVoiceMessageListened";
//static NSString * const EMMethodKeyUpdateParticipant = @"updateParticipant";
static NSString *const EMMethodKeyUpdateConversationsName = @"updateConversationsName";
static NSString *const EMMethodKeyFetchHistoryMessages = @"fetchHistoryMessages";
static NSString *const EMMethodKeySearchChatMsgFromDB = @"searchChatMsgFromDB";
static NSString *const EMMethodKeyGetMessage = @"getMessage";

#pragma mark - EMChatManagerDelegate
static NSString *const EMMethodKeyOnMessagesReceived = @"onMessagesReceived";
static NSString *const EMMethodKeyOnCmdMessagesReceived = @"onCmdMessagesReceived";
static NSString *const EMMethodKeyOnMessagesRead = @"onMessagesRead";
static NSString *const EMMethodKeyOnMessagesDelivered = @"onMessagesDelivered";
static NSString *const EMMethodKeyOnMessagesRecalled = @"onMessagesRecalled";

static NSString *const EMMethodKeyOnConversationUpdate = @"onConversationUpdate";
static NSString *const EMMethodKeyOnConversationHasRead = @"onConversationHasRead";

#pragma mark - EMMessageListener
static NSString *const EMMethodKeyOnMessageProgressUpdate = @"onMessageProgressUpdate";
static NSString *const EMMethodKeyOnMessageSuccess = @"onMessageSuccess";
static NSString *const EMMethodKeyOnMessageError = @"onMessageError";
static NSString *const EMMethodKeyOnMessageReadAck = @"onMessageReadAck";
static NSString *const EMMethodKeyOnMessageDeliveryAck = @"onMessageDeliveryAck";
static NSString *const EMMethodKeyOnMessageStatusChanged = @"onMessageStatusChanged";

#pragma mark - EMConversationWrapper

static NSString *const EMMethodKeyGetUnreadMsgCount = @"getUnreadMsgCount";
static NSString *const EMMethodKeyMarkAllMsgsAsRead = @"markAllMessagesAsRead";
static NSString *const EMMethodKeyMarkMsgAsRead = @"markMessageAsRead";
static NSString *const EMMethodKeySyncConversationExt = @"syncConversationExt";
static NSString *const EMMethodKeySyncConversationName = @"syncConversationName";
static NSString *const EMMethodKeyRemoveMsg = @"removeMessage";
static NSString *const EMMethodKeyGetLatestMsg = @"getLatestMessage";
static NSString *const EMMethodKeyGetLatestMsgFromOthers = @"getLatestMessageFromOthers";
static NSString *const EMMethodKeyClearAllMsg = @"clearAllMessages";
static NSString *const EMMethodKeyInsertMsg = @"insertMessage";
static NSString *const EMMethodKeyAppendMsg = @"appendMessage";
static NSString *const EMMethodKeyUpdateConversationMsg = @"updateConversationMessage";

static NSString *const EMMethodKeyLoadMsgWithId = @"loadMsgWithId";
static NSString *const EMMethodKeyLoadMsgWithStartId = @"loadMsgWithStartId";
static NSString *const EMMethodKeyLoadMsgWithKeywords = @"loadMsgWithKeywords";
static NSString *const EMMethodKeyLoadMsgWithMsgType = @"loadMsgWithMsgType";
static NSString *const EMMethodKeyLoadMsgWithTime = @"loadMsgWithTime";

#pragma mark - EMChatroomManagerWrapper

static NSString *const EMMethodKeyJoinChatRoom = @"joinChatRoom";
static NSString *const EMMethodKeyLeaveChatRoom = @"leaveChatRoom";
static NSString *const EMMethodKeyCreateChatRoom = @"createChatRoom";
static NSString *const EMMethodKeyDestroyChatRoom = @"destroyChatRoom";
static NSString *const EMMethodKeyGetAllChatRooms = @"getAllChatRooms";
static NSString *const EMMethodKeyFetchPublicChatRoomsFromServer = @"fetchPublicChatRoomsFromServer";
static NSString *const EMMethodKeyFetchChatRoomFromServer = @"fetchChatRoomFromServer";
static NSString *const EMMethodKeyGetChatRoomFromLocal = @"getChatRoomFromLocal";
static NSString *const EMMethodKeyChangeChatRoomSubject = @"changeChatRoomSubject";
static NSString *const EMMethodKeyChangeChatRoomDescription = @"changeChatRoomDescription";
static NSString *const EMMethodKeyMuteChatRoomMembers = @"muteChatRoomMembers";
static NSString *const EMMethodKeyUnMuteChatRoomMembers = @"unMuteChatRoomMembers";
static NSString *const EMMethodKeyFetchChatRoomMuteList = @"fetchChatRoomMuteList";
static NSString *const EMMethodKeyMuteChatRoomAllMembers = @"muteChatRoomAllMembers";
static NSString *const EMMethodKeyUnMuteChatRoomAllMembers = @"unMuteChatRoomAllMembers";
static NSString *const EMMethodKeyAddToChatRoomWhiteList = @"addToChatRoomWhiteList";
static NSString *const EMMethodKeyRemoveFromChatRoomWhiteList = @"removeFromChatRoomWhiteList";
static NSString *const EMMethodKeyCheckIfInChatRoomWhiteList = @"checkIfInChatRoomWhiteList";
static NSString *const EMMethodKeyFetchChatRoomWhiteList = @"fetchChatRoomWhiteList";
static NSString *const EMMethodKeyAddChatRoomAdmin = @"addChatRoomAdmin";
static NSString *const EMMethodKeyRemoveChatRoomAdmin = @"removeChatRoomAdmin";
static NSString *const EMMethodKeyFetchChatRoomMembers = @"fetchChatRoomMembers";
static NSString *const EMMethodKeyRemoveChatRoomMembers = @"removeChatRoomMembers";
static NSString *const EMMethodKeyBlockChatRoomMembers = @"blockChatRoomMembers";
static NSString *const EMMethodKeyUnBlockChatRoomMembers = @"unBlockChatRoomMembers";
static NSString *const EMMethodKeyFetchChatroomBlockList = @"fetchChatRoomBlockList";
static NSString *const EMMethodKeyFetchChatroomAnnouncement = @"fetchChatRoomAnnouncement";
static NSString *const EMMethodKeyUpdateChatRoomAnnouncement = @"updateChatRoomAnnouncement";
static NSString *const EMMethodKeyChangeChatRoomOwner = @"changeChatRoomOwner";

static NSString *const EMMethodKeyChatroomChanged = @"onChatRoomChanged";

#pragma mark - EMGroupManagerWrapper

static NSString *const EMMethodKeyCreateGroup = @"createGroup";
static NSString *const EMMethodKeyAddGroupAdmin = @"addGroupAdmin";
static NSString *const EMMethodKeyRemoveGroupAdmin = @"removeGroupAdmin";
static NSString *const EMMethodKeyChangeGroupOwner = @"changeGroupOwner";
static NSString *const EMMethodKeyAddUsersToGroup = @"addUsersToGroup";
static NSString *const EMMethodKeyRemoveUserFromGroup = @"removeUserFromGroup";
static NSString *const EMMethodKeyJoinGroup = @"joinGroup";
static NSString *const EMMethodKeyApplyJoinToGroup = @"applyJoinToGroup";
static NSString *const EMMethodKeyLeaveGroup = @"leaveGroup";
static NSString *const EMMethodKeyDestroyGroup = @"destroyGroup";
static NSString *const EMMethodKeyFetchGroupMembers = @"fetchGroupMembers";
static NSString *const EMMethodKeyGetJoinedGroupsFromServer = @"getJoinedGroupsFromServer";
static NSString *const EMMethodKeyGetAllGroups = @"getAllGroups";
static NSString *const EMMethodKeyGetPublicGroupsFromServer = @"getPublicGroupsFromServer";
static NSString *const EMMethodKeyChangeGroupName = @"changeGroupName";
static NSString *const EMMethodKeyChangeGroupDescription = @"changeGroupDescription";
static NSString *const EMMethodKeyGetGroup = @"getGroup";
static NSString *const EMMethodKeyGetGroupFromServer = @"getGroupFromServer";
static NSString *const EMMethodKeyBlockGroupMessage = @"blockGroupMessage";
static NSString *const EMMethodKeyUnblockGroupMessage = @"unblockGroupMessage";
static NSString *const EMMethodKeyBlockUser = @"blockUser";
static NSString *const EMMethodKeyUnblockUser = @"unblockUser";
static NSString *const EMMethodKeyGetBlockedUsers = @"getBlockedUsers";
static NSString *const EMMethodKeyMuteGroupMembers = @"muteGroupMembers";
static NSString *const EMMethodKeyUnMuteGroupMembers = @"unMuteGroupMembers";
static NSString *const EMMethodKeyFetcgGroupMuteList = @"fetchGroupMuteList";
static NSString *const EMMethodKeyMuteAllMembers = @"muteAllMembers";
static NSString *const EMMethodKeyUnMuteAllMembers = @"unMuteAllMembers";
static NSString *const EMMethodKeyAddToGroupWhiteList = @"addToGroupWhiteList";
static NSString *const EMMethodKeyRemoveFromGroupWhiteList = @"removeFromGroupWhiteList";
static NSString *const EMMethodKeyCheckIfInGroupWhiteList = @"checkIfInGroupWhiteList";
static NSString *const EMMethodKeyFetchGroupWhiteList = @"fetchGroupWhiteList";
static NSString *const EMMethodKeyUpdateGroupAnnouncement = @"updateGroupAnnouncement";
static NSString *const EMMethodKeyFetchGroupAnnouncement = @"fetchGroupAnnouncement";
static NSString *const EMMethodKeyUploadGroupSharedFile = @"uploadGroupSharedFile";
static NSString *const EMMethodKeyRemoveGroupSharedFile = @"removeGroupSharedFile";
static NSString *const EMMethodKeyFetchGroupSharedFileList = @"fetchGroupSharedFileList";
static NSString *const EMMethodKeyDownloadGroupSharedFile = @"downloadGroupSharedFile";
static NSString *const EMMethodKeyUpdateGroupExtension = @"updateGroupExtension";
static NSString *const EMMethodKeyGetNoPushGroups = @"getNoPushGroups";
static NSString *const EMMethodKeyAcceptJoinGroup = @"acceptJoinGroup";
static NSString *const EMMethodKeyDeclineJoinGroup = @"declineJoinGroup";
static NSString *const EMMethodKeyAcceptInvitationFromGroup = @"acceptInvitationFromGroup";
static NSString *const EMMethodKeyDeclineInvitationFromGroup = @"declineInvitationFromGroup";
static NSString *const EMMethodKeyUpdatePushServiceForGroup = @"updatePushServiceForGroup";

static NSString *const EMMethodKeyOnGroupChanged = @"onGroupChanged";

#pragma mark - EMPushManagerWrapper
static NSString *const EMMethodKeyGetImPushConfig = @"getImPushConfig";
static NSString *const EMMethodKeyGetImPushConfigFromServer = @"getImPushConfigFromServer";
static NSString *const EMMethodKeyUpdatePushNickname = @"updatePushNickname";

static NSString *const EMMethodKeyImPushNoDisturb = @"imPushNoDisturb";
static NSString *const EMMethodKeyUpdateImPushStyle = @"updateImPushStyle";
static NSString *const EMMethodKeyUpdateGroupPushService = @"updateGroupPushService";
static NSString *const EMMethodKeyGetNoDisturbGroups = @"getNoDisturbGroups";
static NSString *const EMMethodKeyBindDeviceToken = @"updateAPNsPushToken";


#pragma mark - EMUserInfoManagerWrapper
static NSString *const EMMethodKeyUpdateOwnInfo = @"updateOwnInfo";
static NSString *const EMMethodKeyUpdateOwnInfoByAttribute = @"updateOwnInfoByAttribute";
static NSString *const EMMethodKeyFetchUserInfoByUserId = @"fetchUserInfoByUserId";
static NSString *const EMMethodKeyFetchUserInfoByAttribute = @"fetchUserInfoByAttribute";



