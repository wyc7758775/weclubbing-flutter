#import <Foundation/Foundation.h>

@interface UrlEncodeHelper : NSObject

+ (NSString *)URLEncodedString:(NSString *)str;
+ (NSString *)URLDecodedString:(NSString *)str;
+ (BOOL)isUrlAddress:(NSString*)url;

@end
