#import <HyphenateChat/HyphenateChat.h>
#import "EaseToFlutterJson.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMConversation (Flutter) <EaseToFlutterJson>
- (NSDictionary *)toJson;
+ (int)typeToInt:(EMConversationType)aType;
+ (EMConversationType)typeFromInt:(int)aType;
@end

NS_ASSUME_NONNULL_END
