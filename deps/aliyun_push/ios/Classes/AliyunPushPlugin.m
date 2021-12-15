#import "AliyunPushPlugin.h"
#import "AliyunPushClient.h"

@implementation AliyunPushPlugin
+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar {
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wunused-variable"
	AliyunPushClient *clientWrapper = [AliyunPushClient.getInstance initWithChannelName:AliyunPushChannelName(@"client") registrar:registrar];
#pragma clang diagnostic pop
}

- (void)handleMethodCall:(FlutterMethodCall*)call result:(FlutterResult)result {
}


@end
