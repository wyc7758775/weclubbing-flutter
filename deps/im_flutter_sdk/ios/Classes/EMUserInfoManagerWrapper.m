#import "EMUserInfoManagerWrapper.h"
#import "EMClientWrapper.h"
#import "EMSDKMethod.h"
#import "EMUserInfo+Flutter.h"

@interface EMUserInfoManagerWrapper ()

@end

@implementation EMUserInfoManagerWrapper
- (instancetype)initWithChannelName:(NSString *)aChannelName registrar:(NSObject<FlutterPluginRegistrar> *)registrar {

	if(self = [super initWithChannelName:aChannelName
	           registrar:registrar]) {
	}
	return self;
}

#pragma mark - FlutterPlugin
- (void)handleMethodCall:(FlutterMethodCall *)call result:(FlutterResult)result {
	if ([call.method isEqualToString:EMMethodKeyUpdateOwnInfo]) {
		[self updateOwnInfo:call.arguments result:result];
	}
	else if ([call.method isEqualToString:EMMethodKeyUpdateOwnInfoByAttribute]) {
		[self updateOwnInfoByAttribute:call.arguments result:result];
	}
	else if ([call.method isEqualToString:EMMethodKeyFetchUserInfoByUserId]) {
		[self fetchUserInfoByUserId:call.arguments result:result];
	}
	else if ([call.method isEqualToString:EMMethodKeyFetchUserInfoByAttribute]) {
		[self fetchUserInfoByAttribute:call.arguments result:result];
	} else {
		[self handleMethodCall:call result:result];
	}
}

- (void)updateOwnInfo:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	EMUserInfo *userInfo = [EMUserInfo fromJson:param[@"userInfo"]];
	[EMClient.sharedClient.userInfoManager updateOwnUserInfo:userInfo completion:^(EMUserInfo *aUserInfo, EMError *aError) {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyUpdateOwnInfo
	          error:aError
	          object:[aUserInfo toJson]];
	 }];
}

- (void)updateOwnInfoByAttribute:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	int typeValue = [param[@"userInfoType"] intValue];
	EMUserInfoType userInfoType = [self userInfoTypeFromInt:typeValue];
	NSString *userInfoValue = param[@"userInfoValue"];
	[EMClient.sharedClient.userInfoManager updateOwnUserInfo:userInfoValue withType:userInfoType completion:^(EMUserInfo *aUserInfo, EMError *aError) {
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyUpdateOwnInfoByAttribute
	          error:aError
	          object:[aUserInfo toJson]];
	 }];
}

- (void)fetchUserInfoByUserId:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSArray *userIds = param[@"userIds"];
	[EMClient.sharedClient.userInfoManager fetchUserInfoById:userIds completion:^(NSDictionary *aUserDatas, EMError *aError) {
	         NSMutableDictionary *dic = NSMutableDictionary.new;
	         [aUserDatas enumerateKeysAndObjectsUsingBlock:^(id _Nonnull key, id _Nonnull obj, BOOL * _Nonnull stop) {
	                  dic[key] = [(EMUserInfo *)obj toJson];
		  }];
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyFetchUserInfoByUserId
	          error:aError
	          object:[dic copy]];
	 }];
}

- (void)fetchUserInfoByAttribute:(NSDictionary *)param result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSArray *userIds = param[@"userIds"];
	NSArray<NSNumber *> *userInfoTypes = param[@"userInfoTypes"];
	[EMClient.sharedClient.userInfoManager fetchUserInfoById:userIds type:userInfoTypes completion:^(NSDictionary *aUserDatas, EMError *aError) {
	         NSMutableDictionary *dic = NSMutableDictionary.new;
	         [aUserDatas enumerateKeysAndObjectsUsingBlock:^(id _Nonnull key, id _Nonnull obj, BOOL * _Nonnull stop) {
	                  dic[key] = [(EMUserInfo *)obj toJson];
		  }];
	         [weakSelf wrapperCallBack:result
	          channelName:EMMethodKeyFetchUserInfoByAttribute
	          error:aError
	          object:[dic copy]];
	 }];
}

- (EMUserInfoType)userInfoTypeFromInt:(int)typeValue {
	EMUserInfoType userInfoType;
	switch (typeValue) {
	case 0:
		userInfoType = EMUserInfoTypeNickName;
		break;
	case 1:
		userInfoType = EMUserInfoTypeAvatarURL;
		break;
	case 2:
		userInfoType = EMUserInfoTypePhone;
		break;
	case 3:
		userInfoType = EMUserInfoTypeMail;
		break;
	case 4:
		userInfoType = EMUserInfoTypeGender;
		break;
	case 5:
		userInfoType = EMUserInfoTypeSign;
		break;
	case 6:
		userInfoType = EMUserInfoTypeBirth;
		break;
	case 100:
		userInfoType = EMUserInfoTypeExt;
		break;
	default:
		userInfoType = EMUserInfoTypeNickName;
		break;
	}
	return userInfoType;
}

@end
