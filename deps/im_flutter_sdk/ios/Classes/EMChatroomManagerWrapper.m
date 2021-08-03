#import "EMChatroomManagerWrapper.h"
#import "EMSDKMethod.h"

#import "EMCursorResult+Flutter.h"
#import "EMPageResult+Flutter.h"
#import "EMChatroom+Flutter.h"


@interface EMChatroomManagerWrapper () <EMChatroomManagerDelegate>

@end

@implementation EMChatroomManagerWrapper

- (instancetype)initWithChannelName:(NSString *)aChannelName
        registrar:(NSObject<FlutterPluginRegistrar>*)registrar {
	if(self = [super initWithChannelName:aChannelName
	           registrar:registrar]) {

		[EMClient.sharedClient.roomManager addDelegate:self delegateQueue:nil];
	}
	return self;
}


#pragma mark - FlutterPlugin

- (void)handleMethodCall:(FlutterMethodCall*)call result:(FlutterResult)result {
	if ([EMMethodKeyJoinChatRoom isEqualToString:call.method])
	{
		[self joinChatroom:call.arguments result:result];
	}
	else if ([EMMethodKeyLeaveChatRoom isEqualToString:call.method]) {
		[self leaveChatroom:call.arguments result:result];
	}
	else if ([EMMethodKeyCreateChatRoom isEqualToString:call.method]) {
		[self createChatroom:call.arguments result:result];
	}
	else if ([EMMethodKeyDestroyChatRoom isEqualToString:call.method]) {
		[self destroyChatRoom:call.arguments result:result];
	}
	else if ([EMMethodKeyGetAllChatRooms isEqualToString:call.method]) {
		[self getAllChatrooms:call.arguments result:result];
	}
	else if ([EMMethodKeyFetchPublicChatRoomsFromServer isEqualToString:call.method]) {
		[self fetchPublicChatRoomsFromServer:call.arguments result:result];
	}
	else if ([EMMethodKeyFetchChatRoomFromServer isEqualToString:call.method]) {
		[self fetchChatRoomFromServer:call.arguments result:result];
	}
	else if ([EMMethodKeyGetChatRoomFromLocal isEqualToString:call.method]) {
		[self getChatRoomFromLocal:call.arguments result:result];
	}
	else if ([EMMethodKeyChangeChatRoomSubject isEqualToString:call.method]) {
		[self changeChatRoomSubject:call.arguments result:result];
	}
	else if ([EMMethodKeyChangeChatRoomDescription isEqualToString:call.method]) {
		[self changeChatRoomDescription:call.arguments result:result];
	}
	else if ([EMMethodKeyMuteChatRoomMembers isEqualToString:call.method]) {
		[self muteChatRoomMembers:call.arguments result:result];
	}
	else if ([EMMethodKeyUnMuteChatRoomMembers isEqualToString:call.method]) {
		[self unMuteChatRoomMembers:call.arguments result:result];
	}
	else if ([EMMethodKeyFetchChatRoomMuteList isEqualToString:call.method]) {
		[self fetchChatRoomMuteList:call.arguments result:result];
	}
	else if ([EMMethodKeyMuteChatRoomAllMembers isEqualToString:call.method]) {
		[self muteChatRoomAllMembers:call.arguments result:result];
	}
	else if ([EMMethodKeyUnMuteChatRoomAllMembers isEqualToString:call.method]) {
		[self unMuteChatRoomAllMembers:call.arguments result:result];
	}
	else if ([EMMethodKeyAddToChatRoomWhiteList isEqualToString:call.method]) {
		[self addToChatRoomWhiteList:call.arguments result:result];
	}
	else if ([EMMethodKeyRemoveFromChatRoomWhiteList isEqualToString:call.method]) {
		[self removeFromChatRoomWhiteList:call.arguments result:result];
	}
	else if ([EMMethodKeyCheckIfInChatRoomWhiteList isEqualToString:call.method]) {
		[self checkIfInChatRoomWhiteList:call.arguments result:result];
	}
	else if ([EMMethodKeyFetchChatRoomWhiteList isEqualToString:call.method]) {
		[self fetchChatRoomWhiteList:call.arguments result:result];
	}
	else if ([EMMethodKeyAddChatRoomAdmin isEqualToString:call.method]) {
		[self addChatRoomAdmin:call.arguments result:result];
	}
	else if ([EMMethodKeyRemoveChatRoomAdmin isEqualToString:call.method]) {
		[self removeChatRoomAdmin:call.arguments result:result];
	}
	else if ([EMMethodKeyFetchChatRoomMembers isEqualToString:call.method]) {
		[self fetchChatRoomMembers:call.arguments result:result];
	}
	else if ([EMMethodKeyRemoveChatRoomMembers isEqualToString:call.method]) {
		[self removeChatRoomMembers:call.arguments result:result];
	}
	else if ([EMMethodKeyBlockChatRoomMembers isEqualToString:call.method]) {
		[self blockChatRoomMembers:call.arguments result:result];
	}
	else if ([EMMethodKeyUnBlockChatRoomMembers isEqualToString:call.method]) {
		[self unblockChatRoomMembers:call.arguments result:result];
	}
	else if ([EMMethodKeyFetchChatroomBlockList isEqualToString:call.method]) {
		[self fetchChatroomBlockList:call.arguments result:result];
	}
	else if ([EMMethodKeyFetchChatroomAnnouncement isEqualToString:call.method]) {
		[self fetchChatroomAnnouncement:call.arguments result:result];
	}
	else if ([EMMethodKeyUpdateChatRoomAnnouncement isEqualToString:call.method]) {
		[self updateChatroomAnnouncement:call.arguments result:result];
	}
	else if ([EMMethodKeyChangeChatRoomOwner isEqualToString:call.method]) {
		[self changeChatRoomOwner:call.arguments result:result];
	}
	else {
		[super handleMethodCall:call result:result];
	}
}

#pragma mark - Actions

- (void)joinChatroom:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSString *chatroomId = param[@"roomId"];
	[EMClient.sharedClient.roomManager joinChatroom:chatroomId
	 completion:^(EMChatroom *aChatroom, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyJoinChatRoom
	          error:aError
	          object:[aChatroom toJson]];
	 }];
}

- (void)leaveChatroom:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSString *chatroomId = param[@"roomId"];
	[EMClient.sharedClient.roomManager leaveChatroom:chatroomId
	 completion:^(EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyLeaveChatRoom
	          error:aError
	          object:@(!aError)];
	 }];
}

- (void)createChatroom:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSString *subject = param[@"subject"];
	NSString *description = param[@"desc"];
	NSString *message = param[@"welcomeMsg"];
	NSInteger maxMembersCount = [param[@"maxUserCount"] integerValue];
	NSArray *invitees = param[@"members"];
	[EMClient.sharedClient.roomManager createChatroomWithSubject:subject
	 description:description
	 invitees:invitees
	 message:message
	 maxMembersCount:maxMembersCount
	 completion:^(EMChatroom *aChatroom, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyCreateChatRoom
	          error:aError
	          object:[aChatroom toJson]];
	 }];
}

- (void)destroyChatRoom:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSString *chatroomId = param[@"roomId"];
	[EMClient.sharedClient.roomManager destroyChatroom:chatroomId completion:^(EMError *aError) {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyDestroyChatRoom
	          error:aError
	          object:@(!aError)];
	 }];
}

- (void)getAllChatrooms:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	[EMClient.sharedClient.roomManager getChatroomsFromServerWithPage:0
	 pageSize:-1
	 completion:^(EMPageResult *aResult, EMError *aError)
	 {
	         NSMutableArray *list = [NSMutableArray array];
	         for (EMChatroom *room in aResult.list) {
			 [list addObject:[room toJson]];
		 }

	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyGetAllChatRooms
	          error:aError
	          object:list];
	 }];
}

- (void)fetchPublicChatRoomsFromServer:(NSDictionary *)param result:(FlutterResult)result {
	NSInteger page = [param[@"pageNum"] integerValue];
	NSInteger pageSize = [param[@"pageSize"] integerValue];

	__weak typeof(self) weakSelf = self;

	[EMClient.sharedClient.roomManager getChatroomsFromServerWithPage:page
	 pageSize:pageSize
	 completion:^(EMPageResult *aResult, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyFetchPublicChatRoomsFromServer
	          error:aError
	          object:[aResult toJson]];
	 }];
}

- (void)fetchChatRoomFromServer:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSString *chatroomId = param[@"roomId"];
	[EMClient.sharedClient.roomManager getChatroomSpecificationFromServerWithId:chatroomId
	 completion:^(EMChatroom *aChatroom, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyFetchChatRoomFromServer
	          error:aError
	          object:[aChatroom toJson]];

	 }];
}

- (void)getChatRoomFromLocal:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	EMChatroom *chatroom = [EMChatroom chatroomWithId:param[@"roomId"]];
	[weakSelf wrapperCallBack:result
	 channelName:EMMethodKeyGetChatRoomFromLocal
	 error:nil
	 object:[chatroom toJson]];
}

- (void)changeChatRoomSubject:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSString *subject = param[@"subject"];
	NSString *chatroomId = param[@"roomId"];
	[EMClient.sharedClient.roomManager updateSubject:subject
	 forChatroom:chatroomId
	 completion:^(EMChatroom *aChatroom, EMError *aError)
	 {

	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyChangeChatRoomSubject
	          error:aError
	          object:[aChatroom toJson]];
	 }];
}

- (void)changeChatRoomDescription:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSString *description = param[@"description"];
	NSString *chatroomId = param[@"roomId"];
	[EMClient.sharedClient.roomManager updateDescription:description
	 forChatroom:chatroomId
	 completion:^(EMChatroom *aChatroom, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyChangeChatRoomDescription
	          error:aError
	          object:[aChatroom toJson]];
	 }];
}

- (void)muteChatRoomMembers:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSArray *muteMembers = param[@"muteMembers"];
	NSInteger muteMilliseconds = [param[@"duration"] integerValue];
	NSString *chatroomId = param[@"roomId"];
	[EMClient.sharedClient.roomManager muteMembers:muteMembers
	 muteMilliseconds:muteMilliseconds
	 fromChatroom:chatroomId
	 completion:^(EMChatroom *aChatroom, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyMuteChatRoomMembers
	          error:aError
	          object:[aChatroom toJson]];
	 }];
}

- (void)unMuteChatRoomMembers:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSArray *unMuteMembers = param[@"unMuteMembers"];
	NSString *chatroomId = param[@"roomId"];
	[EMClient.sharedClient.roomManager unmuteMembers:unMuteMembers
	 fromChatroom:chatroomId
	 completion:^(EMChatroom *aChatroom, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyUnMuteChatRoomMembers
	          error:aError
	          object:[aChatroom toJson]];
	 }];
}

- (void)fetchChatRoomMuteList:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSString *chatroomId = param[@"roomId"];
	NSInteger pageNumber = [param[@"pageNum"] integerValue];
	NSInteger pageSize = [param[@"pageSize"] integerValue];
	[EMClient.sharedClient.roomManager getChatroomMuteListFromServerWithId:chatroomId
	 pageNumber:pageNumber
	 pageSize:pageSize
	 completion:^(NSArray *aList, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyFetchChatRoomMuteList
	          error:aError
	          object:aList];
	 }];
}

- (void)muteChatRoomAllMembers:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	[EMClient.sharedClient.roomManager muteAllMembersFromChatroom:param[@"roomId"]
	 completion:^(EMChatroom *aChatroom, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyMuteChatRoomAllMembers
	          error:aError
	          object:[aChatroom toJson]];
	 }];
}

- (void)unMuteChatRoomAllMembers:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	[EMClient.sharedClient.roomManager unmuteAllMembersFromChatroom:param[@"roomId"]
	 completion:^(EMChatroom *aChatroom, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyUnMuteChatRoomAllMembers
	          error:aError
	          object:[aChatroom toJson]];
	 }];
}

- (void)addToChatRoomWhiteList:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSArray *members = param[@"members"];
	NSString *chatroomId = param[@"roomId"];
	[EMClient.sharedClient.roomManager addWhiteListMembers:members
	 fromChatroom:chatroomId
	 completion:^(EMChatroom *aChatroom, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyAddToChatRoomWhiteList
	          error:aError
	          object:[aChatroom toJson]];
	 }];
}

- (void)removeFromChatRoomWhiteList:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSArray *members = param[@"members"];
	NSString *chatroomId = param[@"roomId"];
	[EMClient.sharedClient.roomManager removeWhiteListMembers:members
	 fromChatroom:chatroomId
	 completion:^(EMChatroom *aChatroom, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyRemoveFromChatRoomWhiteList
	          error:aError
	          object:[aChatroom toJson]];
	 }];
}

- (void)checkIfInChatRoomWhiteList:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSString *chatroomId = param[@"roomId"];
	[EMClient.sharedClient.roomManager isMemberInWhiteListFromServerWithChatroomId:chatroomId
	 completion:^(BOOL inWhiteList, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyCheckIfInChatRoomWhiteList
	          error:aError
	          object:@(inWhiteList)];

	 }];
}

- (void)fetchChatRoomWhiteList:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSString *chatroomId = param[@"roomId"];
	[EMClient.sharedClient.roomManager getChatroomWhiteListFromServerWithId:chatroomId
	 completion:^(NSArray *aList, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyFetchChatRoomWhiteList
	          error:aError
	          object:aList];

	 }];
}

- (void)addChatRoomAdmin:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSString *admin = param[@"admin"];
	NSString *chatroomId = param[@"roomId"];
	[EMClient.sharedClient.roomManager addAdmin:admin
	 toChatroom:chatroomId
	 completion:^(EMChatroom *aChatroom, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyAddChatRoomAdmin
	          error:aError
	          object:[aChatroom toJson]];
	 }];
}

- (void)removeChatRoomAdmin:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSString *admin = param[@"admin"];
	NSString *chatroomId = param[@"roomId"];
	[EMClient.sharedClient.roomManager removeAdmin:admin
	 fromChatroom:chatroomId
	 completion:^(EMChatroom *aChatroom, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyRemoveChatRoomAdmin
	          error:aError
	          object:[aChatroom toJson]];
	 }];
}

- (void)fetchChatRoomMembers:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSString *chatroomId = param[@"roomId"];
	NSString *cursor = param[@"cursor"];
	NSInteger pageSize = [param[@"pageSize"] integerValue];
	[EMClient.sharedClient.roomManager getChatroomMemberListFromServerWithId:chatroomId
	 cursor:cursor
	 pageSize:pageSize
	 completion:^(EMCursorResult *aResult, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyFetchChatRoomMembers
	          error:aError
	          object:[aResult toJson]];

	 }];
}

- (void)removeChatRoomMembers:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSArray *members = param[@"members"];
	NSString *chatroomId = param[@"roomId"];
	[EMClient.sharedClient.roomManager removeMembers:members
	 fromChatroom:chatroomId
	 completion:^(EMChatroom *aChatroom, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyRemoveChatRoomMembers
	          error:aError
	          object:[aChatroom toJson]];
	 }];
}

- (void)blockChatRoomMembers:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSArray *members = param[@"members"];
	NSString *chatroomId = param[@"roomId"];
	[EMClient.sharedClient.roomManager blockMembers:members
	 fromChatroom:chatroomId
	 completion:^(EMChatroom *aChatroom, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyBlockChatRoomMembers
	          error:aError
	          object:[aChatroom toJson]];
	 }];
}

- (void)unblockChatRoomMembers:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSArray *members = param[@"members"];
	NSString *chatroomId = param[@"roomId"];
	[EMClient.sharedClient.roomManager unblockMembers:members
	 fromChatroom:chatroomId
	 completion:^(EMChatroom *aChatroom, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyUnBlockChatRoomMembers
	          error:aError
	          object:[aChatroom toJson]];
	 }];
}

- (void)fetchChatroomBlockList:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSString *chatroomId = param[@"roomId"];
	NSInteger pageNumber = [param[@"pageNum"] integerValue];;
	NSInteger pageSize = [param[@"pageSize"] integerValue];
	[EMClient.sharedClient.roomManager getChatroomBlacklistFromServerWithId:chatroomId
	 pageNumber:pageNumber
	 pageSize:pageSize
	 completion:^(NSArray *aList, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyFetchChatroomBlockList
	          error:aError
	          object:aList];
	 }];
}

- (void)fetchChatroomAnnouncement:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSString *chatroomId = param[@"roomId"];
	[EMClient.sharedClient.roomManager getChatroomAnnouncementWithId:chatroomId
	 completion:^(NSString *aAnnouncement, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyFetchChatroomAnnouncement
	          error:aError
	          object:aAnnouncement];
	 }];
}

- (void)updateChatroomAnnouncement:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSString *chatroomId = param[@"roomId"];
	NSString *announcement = param[@"announcement"];
	[EMClient.sharedClient.roomManager updateChatroomAnnouncementWithId:chatroomId
	 announcement:announcement
	 completion:^(EMChatroom *aChatroom, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyUpdateChatRoomAnnouncement
	          error:aError
	          object:@(!aError)];
	 }];
}

- (void)changeChatRoomOwner:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSString *chatroomId = param[@"roomId"];
	NSString *newOwner = param[@"newOwner"];
	[EMClient.sharedClient.roomManager updateChatroomOwner:chatroomId
	 newOwner:newOwner
	 completion:^(EMChatroom *aChatroom, EMError *aError)
	 {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyChangeChatRoomOwner
	          error:aError
	          object:[aChatroom toJson]];
	 }];
}

#pragma mark - EMChatroomManagerWrapper

- (void)userDidJoinChatroom:(EMChatroom *)aChatroom
        user:(NSString *)aUsername {
	NSDictionary *map = @{
		@"type":@"onMemberJoined",
		@"roomId":aChatroom.chatroomId,
		@"participant":aUsername
	};
	[self.channel invokeMethod:EMMethodKeyChatroomChanged
	 arguments:map];

}

- (void)userDidLeaveChatroom:(EMChatroom *)aChatroom
        user:(NSString *)aUsername {
	NSDictionary *map = @{
		@"type":@"onMemberExited",
		@"roomId":aChatroom.chatroomId,
		@"roomName":aChatroom.subject,
		@"participant":aUsername
	};
	[self.channel invokeMethod:EMMethodKeyChatroomChanged
	 arguments:map];
}

- (void)didDismissFromChatroom:(EMChatroom *)aChatroom
        reason:(EMChatroomBeKickedReason)aReason {
	NSString *type;
	NSDictionary *map;
	if (aReason == EMChatroomBeKickedReasonDestroyed) {
		type = @"onChatRoomDestroyed";
		map = @{
			@"type":type,
			@"roomId":aChatroom.chatroomId,
			@"roomName":aChatroom.subject
		};
	} else if (aReason == EMChatroomBeKickedReasonBeRemoved) {
		type = @"onRemovedFromChatRoom";
		map = @{
			@"type":type,
			@"roomId":aChatroom.chatroomId,
			@"roomName":aChatroom.subject,
			@"participant":[[EMClient sharedClient] currentUsername]
		};
	}

	[self.channel invokeMethod:EMMethodKeyChatroomChanged
	 arguments:map];
}

- (void)chatroomMuteListDidUpdate:(EMChatroom *)aChatroom
        addedMutedMembers:(NSArray *)aMutes
        muteExpire:(NSInteger)aMuteExpire {
	NSDictionary *map = @{
		@"type":@"onMuteListAdded",
		@"roomId":aChatroom.chatroomId,
		@"mutes":aMutes,
		@"expireTime":[NSString stringWithFormat:@"%ld", aMuteExpire]
	};
	[self.channel invokeMethod:EMMethodKeyChatroomChanged
	 arguments:map];
}

- (void)chatroomMuteListDidUpdate:(EMChatroom *)aChatroom
        removedMutedMembers:(NSArray *)aMutes {
	NSDictionary *map = @{
		@"type":@"onMuteListRemoved",
		@"roomId":aChatroom.chatroomId,
		@"mutes":aMutes
	};
	[self.channel invokeMethod:EMMethodKeyChatroomChanged
	 arguments:map];
}

- (void)chatroomAdminListDidUpdate:(EMChatroom *)aChatroom
        addedAdmin:(NSString *)aAdmin {
	NSDictionary *map = @{
		@"type":@"onAdminAdded",
		@"roomId":aChatroom.chatroomId,
		@"admin":aAdmin
	};
	[self.channel invokeMethod:EMMethodKeyChatroomChanged
	 arguments:map];
}

- (void)chatroomAdminListDidUpdate:(EMChatroom *)aChatroom
        removedAdmin:(NSString *)aAdmin {
	NSDictionary *map = @{
		@"type":@"onAdminRemoved",
		@"roomId":aChatroom.chatroomId,
		@"admin":aAdmin
	};
	[self.channel invokeMethod:EMMethodKeyChatroomChanged
	 arguments:map];
}

- (void)chatroomOwnerDidUpdate:(EMChatroom *)aChatroom
        newOwner:(NSString *)aNewOwner
        oldOwner:(NSString *)aOldOwner {
	NSDictionary *map = @{
		@"type":@"onOwnerChanged",
		@"roomId":aChatroom.chatroomId,
		@"newOwner":aNewOwner,
		@"oldOwner":aOldOwner
	};
	[self.channel invokeMethod:EMMethodKeyChatroomChanged
	 arguments:map];
}

- (void)chatroomAnnouncementDidUpdate:(EMChatroom *)aChatroom
        announcement:(NSString *)aAnnouncement {
	NSDictionary *map = @{
		@"type":@"onAnnouncementChanged",
		@"roomId":aChatroom.chatroomId,
		@"announcement":aAnnouncement
	};
	[self.channel invokeMethod:EMMethodKeyChatroomChanged
	 arguments:map];
}

#pragma mark - EMChatroom Pack Method

// 聊天室成员获取结果转字典
- (NSDictionary *)dictionaryWithCursorResult:(EMCursorResult *)cursorResult
{
	NSDictionary *resultDict = @{@"data":cursorResult.list,
		                     @"cursor":cursorResult.cursor};
	return resultDict;
}

@end
