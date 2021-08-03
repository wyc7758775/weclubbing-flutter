#import "EMGroupManagerWrapper.h"

#import "EMGroup+Flutter.h"
#import "EMCursorResult+Flutter.h"

#import "EMSDKMethod.h"

@interface EMGroupManagerWrapper () <EMGroupManagerDelegate>

@end

@implementation EMGroupManagerWrapper

- (instancetype)initWithChannelName:(NSString *)aChannelName
        registrar:(NSObject<FlutterPluginRegistrar>*)registrar {
	if(self = [super initWithChannelName:aChannelName
	           registrar:registrar]) {
		[EMClient.sharedClient.groupManager addDelegate:self delegateQueue:nil];
	}
	return self;
}

#pragma mark - FlutterPlugin

- (void)handleMethodCall:(FlutterMethodCall*)call
        result:(FlutterResult)result {
	if ([EMMethodKeyCreateGroup isEqualToString:call.method]) {
		[self createGroup:call.arguments result:result];
	}
	else if([EMMethodKeyAddGroupAdmin isEqualToString:call.method])
	{
		[self addGroupAdmin:call.arguments result:result];
	}
	else if([EMMethodKeyRemoveGroupAdmin isEqualToString:call.method])
	{
		[self removeGroupAdmin:call.arguments result:result];
	}
	else if([EMMethodKeyChangeGroupOwner isEqualToString:call.method])
	{
		[self changeGroupOwner:call.arguments result:result];
	}
	else if ([EMMethodKeyAddUsersToGroup isEqualToString:call.method])
	{
		[self addUsersToGroup:call.arguments result:result];
	}
	else if ([EMMethodKeyRemoveUserFromGroup isEqualToString:call.method])
	{
		[self removeUserFromGroup:call.arguments result:result];
	}
	else if([EMMethodKeyJoinGroup isEqualToString:call.method])
	{
		[self joinGroup:call.arguments result:result];
	}
	else if([EMMethodKeyApplyJoinToGroup isEqualToString:call.method])
	{
		[self applyJoinToGroup:call.arguments result:result];
	}
	else if([EMMethodKeyLeaveGroup isEqualToString:call.method])
	{
		[self leaveGroup:call.arguments result:result];
	}
	else if([EMMethodKeyDestroyGroup isEqualToString:call.method])
	{
		[self destroyGroup:call.arguments result:result];
	}
	else if ([EMMethodKeyFetchGroupMembers isEqualToString:call.method])
	{
		[self fetchGroupMembers:call.arguments result:result];
	}
	else if ([EMMethodKeyGetJoinedGroupsFromServer isEqualToString:call.method])
	{
		[self getJoinedGroupsFromServer:call.arguments result:result];
	}
	else if ([EMMethodKeyGetAllGroups isEqualToString:call.method])
	{
		[self getAllGroups:call.arguments result:result];
	}
	else if ([EMMethodKeyGetPublicGroupsFromServer isEqualToString:call.method])
	{
		[self getPublicGroupsFromServer:call.arguments result:result];
	}
	else if([EMMethodKeyChangeGroupName isEqualToString:call.method])
	{
		[self changeGroupName:call.arguments result:result];
	}
	else if([EMMethodKeyChangeGroupDescription isEqualToString:call.method])
	{
		[self changeGroupDescription:call.arguments result:result];
	}
	else if ([EMMethodKeyGetGroup isEqualToString:call.method]) {
		[self getGroup:call.arguments result:result];
	}
	else if ([EMMethodKeyGetGroupFromServer isEqualToString:call.method])
	{
		[self getGroupFromServer:call.arguments result:result];
	}
	else if([EMMethodKeyBlockGroupMessage isEqualToString:call.method])
	{
		[self blockGroupMessage:call.arguments result:result];
	}
	else if([EMMethodKeyUnblockGroupMessage isEqualToString:call.method])
	{
		[self unblockGroupMessage:call.arguments result:result];
	}
	else if ([EMMethodKeyBlockUser isEqualToString:call.method])
	{
		[self blockUser:call.arguments result:result];
	}
	else if ([EMMethodKeyUnblockUser isEqualToString:call.method])
	{
		[self unblockUser:call.arguments result:result];
	}
	else if ([EMMethodKeyGetBlockedUsers isEqualToString:call.method])
	{
		[self getBlockedUsers:call.arguments result:result];
	}
	else if([EMMethodKeyMuteGroupMembers isEqualToString:call.method])
	{
		[self muteGroupMembers:call.arguments result:result];
	}
	else if([EMMethodKeyUnMuteGroupMembers isEqualToString:call.method])
	{
		[self unMuteGroupMembers:call.arguments result:result];
	}
	else if ([EMMethodKeyFetcgGroupMuteList isEqualToString:call.method])
	{
		[self fetchGroupMuteList:call.arguments result:result];
	}
	else if([EMMethodKeyMuteAllMembers isEqualToString:call.method])
	{
		[self muteAllMembers:call.arguments result:result];
	}
	else if([EMMethodKeyUnMuteAllMembers isEqualToString:call.method])
	{
		[self unMuteAllMembers:call.arguments result:result];
	}
	else if([EMMethodKeyAddToGroupWhiteList isEqualToString:call.method])
	{
		[self addToGroupWhiteList:call.arguments result:result];
	}
	else if([EMMethodKeyRemoveFromGroupWhiteList isEqualToString:call.method])
	{
		[self removeFromGroupWhiteList:call.arguments result:result];
	}
	else if ([EMMethodKeyCheckIfInGroupWhiteList isEqualToString:call.method])
	{
		[self checkIfInGroupWhiteList:call.arguments result:result];
	}
	else if ([EMMethodKeyFetchGroupWhiteList isEqualToString:call.method])
	{
		[self fetchGroupWhiteList:call.arguments result:result];
	}
	else if([EMMethodKeyUpdateGroupAnnouncement isEqualToString:call.method])
	{
		[self updateGroupAnnouncement:call.arguments result:result];
	}
	else if ([EMMethodKeyFetchGroupAnnouncement isEqualToString:call.method])
	{
		[self fetchGroupAnnouncement:call.arguments result:result];
	}
	else if([EMMethodKeyUploadGroupSharedFile isEqualToString:call.method])
	{
		[self uploadGroupSharedFile:call.arguments result:result];
	}
	else if([EMMethodKeyRemoveGroupSharedFile isEqualToString:call.method])
	{
		[self removeGroupSharedFile:call.arguments result:result];
	}
	else if ([EMMethodKeyFetchGroupSharedFileList isEqualToString:call.method])
	{
		[self fetchGroupSharedFileList:call.arguments result:result];
	}
	else if([EMMethodKeyDownloadGroupSharedFile isEqualToString:call.method])
	{
		[self downloadGroupSharedFile:call.arguments result:result];
	}
	else if([EMMethodKeyUpdateGroupExtension isEqualToString:call.method])
	{
		[self updateGroupExtension:call.arguments result:result];
	}
	else if ([EMMethodKeyGetNoPushGroups isEqualToString:call.method])
	{
		[self getNoPushGroups:call.arguments result:result];
	}
	else if([EMMethodKeyAcceptJoinGroup isEqualToString:call.method])
	{
		[self acceptJoinGroup:call.arguments result:result];
	}
	else if([EMMethodKeyDeclineJoinGroup isEqualToString:call.method])
	{
		[self declineJoinGroup:call.arguments result:result];
	}
	else if([EMMethodKeyAcceptInvitationFromGroup isEqualToString:call.method])
	{
		[self acceptInvitationFromGroup:call.arguments result:result];
	}
	else if([EMMethodKeyDeclineInvitationFromGroup isEqualToString:call.method])
	{
		[self declineInvitationFromGroup:call.arguments result:result];
	}
	else if([EMMethodKeyUpdatePushServiceForGroup isEqualToString:call.method])
	{
		[self updatePushServiceForGroup:call.arguments result:result];
	}
	else
	{
		[super handleMethodCall:call result:result];
	}
}

#pragma mark - Actions

- (void)createGroup:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager createGroupWithSubject:param[@"groupName"]
	 description:param[@"desc"]
	 invitees:param[@"inviteMembers"]
	 message:param[@"inviteReason"]
	 setting:[EMGroupOptions formJson:param[@"options"]]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyCreateGroup
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)addGroupAdmin:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager addAdmin:param[@"admin"]
	 toGroup:param[@"groupId"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyAddGroupAdmin
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)removeGroupAdmin:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager removeAdmin:param[@"admin"]
	 fromGroup:param[@"groupId"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyRemoveGroupAdmin
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)changeGroupOwner:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager updateGroupOwner:param[@"groupId"]
	 newOwner:param[@"owner"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyChangeGroupOwner
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)addUsersToGroup:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager addMembers:param[@"members"]
	 toGroup:param[@"groupId"]
	 message:param[@"welcome"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyAddUsersToGroup
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)removeUserFromGroup:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager removeMembers:param[@"members"]
	 fromGroup:param[@"groupId"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyRemoveUserFromGroup
	          error:aError
	          object:[aGroup toJson]];
	 }];

}

- (void)joinGroup:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager joinPublicGroup:param[@"groupId"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyJoinGroup
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)applyJoinToGroup:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager requestToJoinPublicGroup:param[@"groupId"]
	 message:param[@"reason"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyApplyJoinToGroup
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)leaveGroup:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager leaveGroup:param[@"groupId"]
	 completion:^(EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyLeaveGroup
	          error:aError
	          object:@(!aError)];
	 }];
}

- (void)destroyGroup:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager destroyGroup:param[@"groupId"]
	 finishCompletion:^(EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyDestroyGroup
	          error:aError
	          object:@(!aError)];
	 }];
}

- (void)fetchGroupMembers:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager getGroupMemberListFromServerWithId:param[@"groupId"]
	 cursor:param[@"cursor"]
	 pageSize:[param[@"pageSize"] intValue]
	 completion:^(EMCursorResult *aResult, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyFetchGroupMembers
	          error:aError
	          object:[aResult toJson]];
	 }];
}

- (void)getJoinedGroupsFromServer:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager getJoinedGroupsFromServerWithPage:[param[@"pageNum"] intValue]
	 pageSize:[param[@"pageSize"] intValue]
	 completion:^(NSArray *aList, EMError *aError)
	 {
	         NSMutableArray *list = [NSMutableArray array];
	         for (EMGroup *group in aList) {
			 [list addObject:[group toJson]];
		 }
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyGetJoinedGroupsFromServer
	          error:aError
	          object:list];

	 }];
}

- (void)getAllGroups:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	NSArray *joinedGroups = [EMClient.sharedClient.groupManager getJoinedGroups];
	NSMutableArray *list = [NSMutableArray array];
	for (EMGroup *group in joinedGroups) {
		[list addObject:[group toJson]];
	}
	[weakSelf wrapperCallBack:result
	 channelName:EMMethodKeyGetAllGroups
	 error:nil
	 object:list];
}

- (void)getPublicGroupsFromServer:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager getPublicGroupsFromServerWithCursor:param[@"cursor"]
	 pageSize:[param[@"pageSize"] integerValue]
	 completion:^(EMCursorResult *aResult, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyGetPublicGroupsFromServer
	          error:aError
	          object:[aResult toJson]];
	 }];
}

- (void)changeGroupName:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager updateGroupSubject:param[@"name"]
	 forGroup:param[@"groupId"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyChangeGroupName
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)changeGroupDescription:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager updateDescription:param[@"desc"]
	 forGroup:param[@"groupId"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyChangeGroupDescription
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)getGroup:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	EMGroup *group = [EMGroup groupWithId:param[@"groupId"]];
	[weakSelf wrapperCallBack:result
	 channelName:EMMethodKeyGetGroup
	 error:nil
	 object:[group toJson]];
}

- (void)getGroupFromServer:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager getGroupSpecificationFromServerWithId:param[@"groupId"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyGetGroupFromServer
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)blockGroupMessage:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager blockGroup:param[@"groupId"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyBlockGroupMessage
	          error:aError
	          object:[aGroup toJson]];

	 }];
}

- (void)unblockGroupMessage:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager unblockGroup:param[@"groupId"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyUnblockGroupMessage
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)blockUser:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager blockMembers:param[@"members"]
	 fromGroup:param[@"groupId"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyBlockUser
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)unblockUser:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager unblockMembers:param[@"members"]
	 fromGroup:param[@"groupId"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyUnblockUser
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)getBlockedUsers:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager getGroupBlacklistFromServerWithId:param[@"groupId"]
	 pageNumber:[param[@"pageNum"] intValue]
	 pageSize:[param[@"pageSize"] intValue]
	 completion:^(NSArray *aList, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyGetBlockedUsers
	          error:aError
	          object:aList];
	 }];
}

- (void)muteGroupMembers:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager muteMembers:param[@"members"]
	 muteMilliseconds:[param[@"duration"] integerValue]
	 fromGroup:param[@"groupId"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyMuteGroupMembers
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)unMuteGroupMembers:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager unmuteMembers:param[@"members"]
	 fromGroup:param[@"groupId"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyUnMuteGroupMembers
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)fetchGroupMuteList:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager getGroupMuteListFromServerWithId:param[@"groupId"]
	 pageNumber:[param[@"pageNum"] intValue]
	 pageSize:[param[@"pageSize"] intValue]
	 completion:^(NSArray *aList, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyFetcgGroupMuteList
	          error:aError
	          object:aList];
	 }];
}

- (void)muteAllMembers:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager muteAllMembersFromGroup:param[@"groupId"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyMuteAllMembers
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)unMuteAllMembers:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager unmuteAllMembersFromGroup:param[@"groupId"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyUnMuteAllMembers
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)addToGroupWhiteList:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager addWhiteListMembers:param[@"members"]
	 fromGroup:param[@"groupId"]
	 completion:^(EMGroup *aGroup, EMError *aError) {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyAddToGroupWhiteList
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)removeFromGroupWhiteList:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager removeWhiteListMembers:param[@"members"]
	 fromGroup:param[@"groupId"]
	 completion:^(EMGroup *aGroup, EMError *aError) {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyRemoveFromGroupWhiteList
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)checkIfInGroupWhiteList:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager isMemberInWhiteListFromServerWithGroupId:param[@"groupId"]
	 completion:^(BOOL inWhiteList, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyCheckIfInGroupWhiteList
	          error:aError
	          object:@(inWhiteList)];
	 }];
}

- (void)fetchGroupWhiteList:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager getGroupWhiteListFromServerWithId:param[@"groupId"]
	 completion:^(NSArray *aList, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyFetchGroupWhiteList
	          error:aError
	          object:aList];
	 }];
}

- (void)fetchGroupAnnouncement:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager getGroupAnnouncementWithId:param[@"groupId"]
	 completion:^(NSString *aAnnouncement, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyFetchGroupAnnouncement
	          error:aError
	          object:aAnnouncement];
	 }];
}

- (void)updateGroupAnnouncement:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager updateGroupAnnouncementWithId:param[@"groupId"]
	 announcement:param[@"announcement"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyUpdateGroupAnnouncement
	          error:aError
	          object:[aGroup toJson]];
	 }];

}

- (void)uploadGroupSharedFile:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager uploadGroupSharedFileWithId:param[@"groupId"]
	 filePath:param[@"filePath"]
	 progress:^(int progress)
	 {

	 } completion:^(EMGroupSharedFile *aSharedFile, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyUploadGroupSharedFile
	          error:aError
	          object:@(!aError)];
	 }];
}

- (void)removeGroupSharedFile:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager removeGroupSharedFileWithId:param[@"groupId"]
	 sharedFileId:param[@"fileId"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyRemoveGroupSharedFile
	          error:aError
	          object:@(!aError)];
	 }];
}

- (void)fetchGroupSharedFileList:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager getGroupFileListWithId:param[@"groupId"]
	 pageNumber:[param[@"pageNum"] intValue]
	 pageSize:[param[@"pageSize"] intValue]
	 completion:^(NSArray *aList, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyFetchGroupSharedFileList
	          error:aError
	          object:aList];
	 }];
}

- (void)downloadGroupSharedFile:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager downloadGroupSharedFileWithId:param[@"groupId"]
	 filePath:param[@"savePath"]
	 sharedFileId:param[@"fileId"]
	 progress:^(int progress)
	 {

	 } completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyDownloadGroupSharedFile
	          error:aError
	          object:@(!aError)];
	 }];
}

- (void)updateGroupExtension:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager updateGroupExtWithId:param[@"groupId"]
	 ext:param[@"ext"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyUpdateGroupExtension
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)getNoPushGroups:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	EMError *error = nil;
	NSArray *groups = [EMClient.sharedClient.groupManager getGroupsWithoutPushNotification:&error];
	NSMutableArray *list = [NSMutableArray array];
	for (EMGroup *group in groups) {
		[list addObject:[group toJson]];
	}
	[weakSelf wrapperCallBack:result
	 channelName:EMMethodKeyGetNoPushGroups
	 error:error
	 object:list];
}

- (void)acceptJoinGroup:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager approveJoinGroupRequest:param[@"groupId"]
	 sender:param[@"username"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyAcceptJoinGroup
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)declineJoinGroup:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager declineJoinGroupRequest:param[@"groupId"]
	 sender:param[@"username"]
	 reason:param[@"reason"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyDeclineJoinGroup
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)acceptInvitationFromGroup:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager acceptInvitationFromGroup:param[@"groupId"]
	 inviter:param[@"inviter"]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyAcceptInvitationFromGroup
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

- (void)declineInvitationFromGroup:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager declineGroupInvitation:param[@"groupId"]
	 inviter:param[@"inviter"]
	 reason:param[@"reason"]
	 completion:^(EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyDeclineInvitationFromGroup
	          error:aError
	          object:nil];
	 }];
}

- (void)updatePushServiceForGroup:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;
	[EMClient.sharedClient.groupManager updatePushServiceForGroup:param[@"groupId"]
	 isPushEnabled:[param[@"enable"] boolValue]
	 completion:^(EMGroup *aGroup, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyUpdatePushServiceForGroup
	          error:aError
	          object:[aGroup toJson]];
	 }];
}

#pragma mark - EMGroupManagerDelegate

- (void)groupInvitationDidReceive:(NSString *)aGroupId
        inviter:(NSString *)aInviter
        message:(NSString *)aMessage {
	NSDictionary *map = @{
		@"type":@"onInvitationReceived",
		@"groupId":aGroupId,
		@"inviter":aInviter,
		@"message":aMessage
	};
	[self.channel invokeMethod:EMMethodKeyOnGroupChanged
	 arguments:map];

}

- (void)groupInvitationDidAccept:(EMGroup *)aGroup
        invitee:(NSString *)aInvitee {
	NSDictionary *map = @{
		@"type":@"onInvitationAccepted",
		@"groupId":aGroup.groupId,
		@"invitee":aInvitee
	};
	[self.channel invokeMethod:EMMethodKeyOnGroupChanged
	 arguments:map];

}

- (void)groupInvitationDidDecline:(EMGroup *)aGroup
        invitee:(NSString *)aInvitee
        reason:(NSString *)aReason {
	NSDictionary *map = @{
		@"type":@"onInvitationDeclined",
		@"groupId":aGroup.groupId,
		@"invitee":aInvitee,
		@"reason":aReason
	};
	[self.channel invokeMethod:EMMethodKeyOnGroupChanged
	 arguments:map];
}

- (void)didJoinGroup:(EMGroup *)aGroup
        inviter:(NSString *)aInviter
        message:(NSString *)aMessage {
	NSDictionary *map = @{
		@"type":@"onAutoAcceptInvitationFromGroup",
		@"groupId":aGroup.groupId,
		@"message":aMessage,
		@"inviter":aInviter
	};
	[self.channel invokeMethod:EMMethodKeyOnGroupChanged
	 arguments:map];
}

- (void)didLeaveGroup:(EMGroup *)aGroup
        reason:(EMGroupLeaveReason)aReason {
	NSString *type;
	if (aReason == EMGroupLeaveReasonBeRemoved) {
		type = @"onUserRemoved";
	} else if (aReason == EMGroupLeaveReasonDestroyed) {
		type = @"onGroupDestroyed";
	}
	NSDictionary *map = @{
		@"type":type,
		@"groupId":aGroup.groupId,
		@"groupName":aGroup.groupName
	};
	[self.channel invokeMethod:EMMethodKeyOnGroupChanged
	 arguments:map];
}

- (void)joinGroupRequestDidReceive:(EMGroup *)aGroup
        user:(NSString *)aUsername
        reason:(NSString *)aReason {
	NSDictionary *map = @{
		@"type":@"onRequestToJoinReceived",
		@"groupId":aGroup.groupId,
		@"applicant":aUsername,
		@"reason":aReason
	};
	[self.channel invokeMethod:EMMethodKeyOnGroupChanged
	 arguments:map];
}

- (void)joinGroupRequestDidDecline:(NSString *)aGroupId
        reason:(NSString *)aReason {
	NSDictionary *map = @{
		@"type":@"onRequestToJoinDeclined",
		@"groupId":aGroupId,
		@"reason":aReason
	};
	[self.channel invokeMethod:EMMethodKeyOnGroupChanged
	 arguments:map];
}

- (void)joinGroupRequestDidApprove:(EMGroup *)aGroup {
	NSDictionary *map = @{
		@"type":@"onRequestToJoinAccepted",
		@"groupId":aGroup.groupId,
		@"groupName":aGroup.groupName,
		@"accepter":aGroup.owner,
	};
	[self.channel invokeMethod:EMMethodKeyOnGroupChanged
	 arguments:map];
}

/*
   - (void)groupListDidUpdate:(NSArray *)aGroupList {
    NSDictionary *map = @{
        @"type":@(GROUP_LIST_UPDATE),
        @"groupList":[self groupsArrayWithDictionaryArray:aGroupList]
    };
    [self.channel invokeMethod:EMMethodKeyOnGroupChanged
                     arguments:map];
   }
 */

- (void)groupMuteListDidUpdate:(EMGroup *)aGroup
        addedMutedMembers:(NSArray *)aMutedMembers
        muteExpire:(NSInteger)aMuteExpire {
	NSDictionary *map = @{
		@"type":@"onMuteListAdded",
		@"groupId":aGroup.groupId,
		@"mutes":aMutedMembers,
		@"muteExpire":[NSNumber numberWithInteger:aMuteExpire]
	};
	[self.channel invokeMethod:EMMethodKeyOnGroupChanged
	 arguments:map];
}

- (void)groupMuteListDidUpdate:(EMGroup *)aGroup
        removedMutedMembers:(NSArray *)aMutedMembers {
	NSDictionary *map = @{
		@"type":@"onMuteListRemoved",
		@"groupId":aGroup.groupId,
		@"mutes":aMutedMembers
	};
	[self.channel invokeMethod:EMMethodKeyOnGroupChanged
	 arguments:map];
}

- (void)groupAdminListDidUpdate:(EMGroup *)aGroup
        addedAdmin:(NSString *)aAdmin {
	NSDictionary *map = @{
		@"type":@"onAdminAdded",
		@"groupId":aGroup.groupId,
		@"administrator":aAdmin
	};
	[self.channel invokeMethod:EMMethodKeyOnGroupChanged
	 arguments:map];
}

- (void)groupAdminListDidUpdate:(EMGroup *)aGroup
        removedAdmin:(NSString *)aAdmin {
	NSDictionary *map = @{
		@"type":@"onAdminRemoved",
		@"groupId":aGroup.groupId,
		@"administrator":aAdmin
	};
	[self.channel invokeMethod:EMMethodKeyOnGroupChanged
	 arguments:map];
}

- (void)groupOwnerDidUpdate:(EMGroup *)aGroup
        newOwner:(NSString *)aNewOwner
        oldOwner:(NSString *)aOldOwner {
	NSDictionary *map = @{
		@"type":@"onOwnerChanged",
		@"groupId":aGroup.groupId,
		@"newOwner":aNewOwner,
		@"oldOwner":aOldOwner
	};
	[self.channel invokeMethod:EMMethodKeyOnGroupChanged
	 arguments:map];
}

- (void)userDidJoinGroup:(EMGroup *)aGroup
        user:(NSString *)aUsername {
	NSDictionary *map = @{
		@"type":@"onMemberJoined",
		@"groupId":aGroup.groupId,
		@"member":aUsername
	};
	[self.channel invokeMethod:EMMethodKeyOnGroupChanged
	 arguments:map];
}

- (void)userDidLeaveGroup:(EMGroup *)aGroup
        user:(NSString *)aUsername {
	NSDictionary *map = @{
		@"type":@"onMemberExited",
		@"groupId":aGroup.groupId,
		@"member":aUsername
	};
	[self.channel invokeMethod:EMMethodKeyOnGroupChanged
	 arguments:map];
}

- (void)groupAnnouncementDidUpdate:(EMGroup *)aGroup
        announcement:(NSString *)aAnnouncement {
	NSDictionary *map = @{
		@"type":@"onAnnouncementChanged",
		@"groupId":aGroup.groupId,
		@"announcement":aAnnouncement
	};
	[self.channel invokeMethod:EMMethodKeyOnGroupChanged
	 arguments:map];
}

- (void)groupFileListDidUpdate:(EMGroup *)aGroup
        addedSharedFile:(EMGroupSharedFile *)aSharedFile {
	NSDictionary *map = @{
		@"type":@"onSharedFileAdded",
		@"groupId":aGroup.groupId,
		@"sharedFile":[aSharedFile toJson]
	};
	[self.channel invokeMethod:EMMethodKeyOnGroupChanged
	 arguments:map];
}

- (void)groupFileListDidUpdate:(EMGroup *)aGroup
        removedSharedFile:(NSString *)aFileId {
	NSDictionary *map = @{
		@"type":@"onSharedFileDeleted",
		@"groupId":aGroup.groupId,
		@"fileId":aFileId
	};
	[self.channel invokeMethod:EMMethodKeyOnGroupChanged
	 arguments:map];
}


@end
