#import "EMChatroom+Flutter.h"

@implementation EMChatroom (Flutter)
- (NSDictionary *)toJson {
	NSMutableDictionary *ret = [NSMutableDictionary dictionary];
	ret[@"roomId"] = self.chatroomId;
	ret[@"name"] = self.subject;
	ret[@"desc"] = self.description;
	ret[@"owner"] = self.owner;
	ret[@"announcement"] = self.announcement;
	ret[@"memberCount"] = @(self.occupantsCount);
	ret[@"maxUsers"] = @(self.maxOccupantsCount);
	ret[@"adminList"] = self.adminList;
	ret[@"memberList"] = self.memberList;
	ret[@"blockList"] = self.blacklist;
	ret[@"muteList"] = self.muteList;
	ret[@"isAllMemberMuted"] = @(self.isMuteAllMembers);
	ret[@"permissionType"] = @([self premissionTypeToInt:self.permissionType]);
	return ret;
}

- (int)premissionTypeToInt:(EMChatroomPermissionType)type {
	int ret = -1;
	switch (type) {
	case EMChatroomPermissionTypeNone:
	{
		ret = -1;
	}
	break;
	case EMChatroomPermissionTypeMember:
	{
		ret = 0;
	}
	break;
	case EMChatroomPermissionTypeAdmin:
	{
		ret = 1;
	}
	break;
	case EMChatroomPermissionTypeOwner:
	{
		ret = 2;
	}
	break;
	default:
		break;
	}
	return ret;
}
@end
