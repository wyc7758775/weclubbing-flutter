#import <Foundation/Foundation.h>
#import "RealnameDelegate.h"

@interface RealnameHelper : NSObject

+ (URL_HANDLE_RESULT)handleRealnameURL:(NSURL *)url delegate:(id<RealnameDelegate>)delegate;

@end
