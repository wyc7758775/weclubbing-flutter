#import "AliyunOssError+Flutter.h"

@implementation NSError (Flutter)
- (NSDictionary *)toJson:(NSString *)uploadId {
	return @{
		@"uploadId": uploadId,
		@"code": @(self.code),
		@"description": self.description,
	};
}
- (nonnull NSDictionary *)toJson {
	return @{
		@"code": @(self.code),
		@"description": self.description,
	};
}

@end
