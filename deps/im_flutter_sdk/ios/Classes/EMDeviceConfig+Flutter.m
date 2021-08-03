#import "EMDeviceConfig+Flutter.h"

@implementation EMDeviceConfig (Flutter)
- (NSDictionary *)toJson {
	return @{
		@"resource": self.resource,
		@"deviceUUID":self.deviceUUID,
		@"deviceName":self.deviceName,
	};
}
@end
