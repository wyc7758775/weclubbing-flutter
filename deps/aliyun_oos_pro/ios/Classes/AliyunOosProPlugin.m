#import "AliyunOosProPlugin.h"
#import "AliyunController.h"

@implementation AliyunOosProPlugin
+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar {
  FlutterMethodChannel* channel = [FlutterMethodChannel
      methodChannelWithName:@"aliyun_oos_pro"
            binaryMessenger:[registrar messenger]];
  AliyunOosProPlugin* instance = [[AliyunOosProPlugin alloc] init];
  [registrar addMethodCallDelegate:instance channel:channel];
    
    FlutterEventChannel *event = [FlutterEventChannel eventChannelWithName:@"aliyun_oos_pro_event" binaryMessenger: [registrar messenger]];
    
    [event setStreamHandler:instance];
}

- (void)handleMethodCall:(FlutterMethodCall*)call result:(FlutterResult)result {
  if ([@"getPlatformVersion" isEqualToString:call.method]) {
    result([@"iOS " stringByAppendingString:[[UIDevice currentDevice] systemVersion]]);
  } else if([@"init" isEqualToString:call.method]){
      [[AliyunController getInstance] initAliyun:call.arguments setResult:result];
  } else {
    result(FlutterMethodNotImplemented);
  }
}

- (FlutterError *)onListenWithArguments:(id)arguments eventSink:(FlutterEventSink)events{
    if([arguments[@"action"] isEqual:@"upload"]){
        [[AliyunController getInstance]upload:arguments setEvent:events];
    }else if([arguments[@"action"] isEqual:@"multipartUpload"]){
        [[AliyunController getInstance]multipartUpload:arguments setEvent:events];
    }else if([arguments[@"action"] isEqual:@"download"]){
        [[AliyunController getInstance]downLoad:arguments setEvent:events];
    }
    return nil;
}

- (FlutterError *)onCancelWithArguments:(id)arguments{
    return nil;
}

@end
