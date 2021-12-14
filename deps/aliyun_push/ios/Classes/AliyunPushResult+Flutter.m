#import "AliyunPushResult+Flutter.h"

@implementation CloudPushCallbackResult (Flutter)

- (nonnull NSMutableDictionary *)toJson {
	NSMutableDictionary *dic = [NSMutableDictionary dictionary];
	[dic setValue:@(self.success) forKey:@"success"];
	if (self.error != nil) {
		[dic setValue:@(self.error.code) forKey:@"errorCode"];
		if (self.error.description != nil) {
			[dic setValue:self.error.description forKey:@"errorMessage"];
		}
	}
	if (self.data != nil) {
		[dic setValue:self.data forKey:@"response"];
	}
	return dic;
}

- (nonnull NSMutableDictionary *)toJson:(nullable id)response {
	NSMutableDictionary *dic = [NSMutableDictionary dictionary];
	[dic setValue:@(self.success) forKey:@"success"];
	if (self.error != nil) {
		[dic setValue:@(self.error.code) forKey:@"errorCode"];
		if (self.error.description != nil) {
			[dic setValue:self.error.description forKey:@"errorMessage"];
		}
	}
	if (response != nil) {
		[dic setValue:response forKey:@"response"];
	}
	return dic;
}

@end
