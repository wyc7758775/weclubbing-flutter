#import "EMUserInfo+Flutter.h"

@implementation EMUserInfo (Flutter)

- (NSDictionary *)toJson {
	NSMutableDictionary *ret = [NSMutableDictionary dictionary];
	ret[@"userId"] = self.userId;
	ret[@"nickName"] = self.nickName;
	ret[@"avatarUrl"] = self.avatarUrl;
	ret[@"email"] = self.mail;
	ret[@"phoneNumber"] = self.phone;
	ret[@"gender"] = @(self.gender);
	ret[@"signature"] = self.sign;
	ret[@"birth"] = self.birth;
	ret[@"ext"] = self.ext;
	return ret;
}

+ (EMUserInfo *)fromJson:(NSDictionary *)aJson {
	EMUserInfo *userInfo = EMUserInfo.new;
	userInfo.userId = aJson[@"userId"] ?: @"";
	userInfo.nickName = aJson[@"nickName"] ?: @"";
	userInfo.avatarUrl = aJson[@"avatarUrl"] ?: @"";
	userInfo.mail = aJson[@"email"] ?: @"";
	userInfo.phone = aJson[@"phoneNumber"] ?: @"";
	userInfo.gender = [aJson[@"gender"] integerValue] ?: 0;
	userInfo.sign = aJson[@"signature"] ?: @"";
	userInfo.birth = aJson[@"birth"] ?: @"";
	if ([aJson[@"ext"] isKindOfClass:[NSNull class]]) {
		userInfo.ext = @"";
	} else {
		userInfo.ext = aJson[@"ext"] ?: @"";
	}
	return [userInfo copy];
}

@end
