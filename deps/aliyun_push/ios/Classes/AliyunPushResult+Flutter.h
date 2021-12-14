#import <CloudPushSDK/CloudPushSDK.h>
#import "EaseToFlutterJson.h"

NS_ASSUME_NONNULL_BEGIN

@interface CloudPushCallbackResult (Flutter)<EaseToFlutterJson>

- (NSDictionary *)toJson;

- (NSDictionary *)toJson:(nullable NSObject *)response;

@end

NS_ASSUME_NONNULL_END
