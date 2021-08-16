#import <AliyunOSSiOS/OSSService.h>
#import "AliyunOssWrapper.h"

NS_ASSUME_NONNULL_BEGIN

@interface AliyunOssClient : AliyunOssWrapper

+ (AliyunOssClient *) getInstance;

@property(nonatomic, strong) OSSClient * client;

- (void)enableLog:(FlutterMethodCall *)call result:(FlutterResult)result;
- (void)init:(FlutterMethodCall *)call result:(FlutterResult)result;

- (BOOL)checkInit:(NSString *)method result:(FlutterResult)result;

@end

NS_ASSUME_NONNULL_END
