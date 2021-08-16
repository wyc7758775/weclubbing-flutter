#import "AliyunOssPlugin.h"
#import "AliyunOssClient.h"

@implementation AliyunOssPlugin
+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar {
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wunused-variable"
	AliyunOssClient *wrapper =  [[AliyunOssClient alloc] initWithChannelName:AliyunOssChannelName(@"client") registrar:registrar];
#pragma clang diagnostic pop
}

- (void)handleMethodCall:(FlutterMethodCall*)call result:(FlutterResult)result {
}

@end
