#import "AliyunOssError+Flutter.h"

@implementation NSError (Flutter)
- (NSDictionary *)toJson {
	return @{
		@"code": @(self.code),
		@"description": self.description,
	};
}
@end
