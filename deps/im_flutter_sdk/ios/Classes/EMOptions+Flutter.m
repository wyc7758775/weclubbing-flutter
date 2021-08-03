#import "EMOptions+Flutter.h"
#import <HyphenateChat/EMOptions+PrivateDeploy.h>

@implementation EMOptions (Flutter)
- (NSDictionary *)toJson {
	NSMutableDictionary *data = [NSMutableDictionary dictionary];
	data[@"appKey"] = self.appkey;
	data[@"autoLogin"] = @(self.isAutoLogin);
	data[@"debugModel"] = @(self.enableConsoleLog);
	data[@"acceptInvitationAlways"] = @(self.isAutoAcceptFriendInvitation);
	data[@"autoAcceptGroupInvitation"] = @(self.isAutoAcceptGroupInvitation);
	data[@"requireAck"] = @(self.enableRequireReadAck);
	data[@"requireDeliveryAck"] = @(self.enableDeliveryAck);
	data[@"deleteMessagesAsExitGroup"] = @(self.isDeleteMessagesWhenExitGroup);
	data[@"deleteMessagesAsExitChatRoom"] = @(self.isDeleteMessagesWhenExitChatRoom);
	data[@"chatRoomOwnerLeaveAllowed"] = @(self.isChatroomOwnerLeaveAllowed);
	data[@"sortMessageByServerTime"] = @(self.sortMessageByServerTime);
	data[@"usingHttpsOnly"] = @(self.usingHttpsOnly);
	data[@"autoTransferMessageAttachments"] = @(self.isAutoTransferMessageAttachments);
	data[@"autoDownloadThumbnail"] = @(self.isAutoDownloadThumbnail);
	data[@"pushConfig"] = @{@"pushConfig": @{@"apnsCertName": self.apnsCertName}};
//     data[@"enableDNSConfig"] = @(self.enableDnsConfig);
//     data[@"dnsUrl"] = self.dnsURL;
//     data[@"imServer"] = self.chatServer;
//     data[@"restServer"] = self.restServer;
//     data[@"imPort"] = @(self.chatPort);
	return data;
}
+ (EMOptions *)fromJson:(NSDictionary *)aJson {
	EMOptions *options = [EMOptions optionsWithAppkey:aJson[@"appKey"]];
	options.isAutoLogin = [aJson[@"autoLogin"] boolValue];
	options.enableConsoleLog = [aJson[@"debugModel"] boolValue];
	options.isAutoAcceptFriendInvitation = [aJson[@"acceptInvitationAlways"] boolValue];
	options.isAutoAcceptGroupInvitation = [aJson[@"autoAcceptGroupInvitation"] boolValue];
	options.enableRequireReadAck = [aJson[@"requireAck"] boolValue];
	options.enableDeliveryAck = [aJson[@"requireDeliveryAck"] boolValue];
	options.isDeleteMessagesWhenExitGroup = [aJson[@"deleteMessagesAsExitGroup"] boolValue];
	options.isDeleteMessagesWhenExitChatRoom = [aJson[@"deleteMessagesAsExitChatRoom"] boolValue];
	options.isChatroomOwnerLeaveAllowed = [aJson[@"chatRoomOwnerLeaveAllowed"] boolValue];
	options.sortMessageByServerTime = [aJson[@"sortMessageByServerTime"] boolValue];
	options.usingHttpsOnly = [aJson[@"usingHttpsOnly"] boolValue];
	options.isAutoTransferMessageAttachments = [aJson[@"autoTransferMessageAttachments"] boolValue];
	options.isAutoDownloadThumbnail = [aJson[@"autoDownloadThumbnail"] boolValue];
	options.apnsCertName = aJson[@"pushConfig"][@"apnsCertName"];
//     options.enableDnsConfig = [aJson[@"enableDNSConfig"] boolValue];
//     options.dnsURL = aJson[@"dnsURL"];
//     options.chatServer = aJson[@"imServer"];
//     options.restServer = aJson[@"restServer"];
//     options.chatPort = [aJson[@"imPort"] intValue];
	return options;
}
@end
