#import "EaseToFlutterJson.h"

NS_ASSUME_NONNULL_BEGIN

@interface NSError (Flutter)<EaseToFlutterJson>

- (NSDictionary *)toJson:(NSString *__nullable)uploadId;

- (NSDictionary *)toJson;

@end

NS_ASSUME_NONNULL_END
