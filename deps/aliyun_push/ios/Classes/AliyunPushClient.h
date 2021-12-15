#import <CloudPushSDK/CloudPushSDK.h>
#import "AliyunPushMethod.h"
#import "AliyunPushWrapper.h"

NS_ASSUME_NONNULL_BEGIN

@interface AliyunPushClient : AliyunPushWrapper

+ (AliyunPushClient *) getInstance;

@end

NS_ASSUME_NONNULL_END
