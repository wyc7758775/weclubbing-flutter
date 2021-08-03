#import "EMError+Flutter.h"

@implementation EMError (Flutter)
- (NSDictionary *)toJson {
	return @{
		@"code": @(self.code),
		@"description": self.errorDescription,
	};
}
@end
