#import "TxLiteAvSdkListener.h"
@import Flutter;
@import TXLiteAVSDK_Professional;

@interface TxLiteAvSdkListener()

@property (nonatomic, strong) FlutterMethodChannel *channel;

@end

@implementation TxLiteAvSdkListener

- (instancetype)initWithChannel:(FlutterMethodChannel * _Nonnull)channel {
    self.channel = channel;
    return self;
}

- (void)invokeListener:(NSString *)type arguments:(NSDictionary *)arguments {
    [arguments setValue:type forKey:@"type"];
    NSLog(@"call: %@, arguments: %@", type, arguments);
    NSDictionary *params = @{
        @"type": type,
        @"params": arguments
    };
    NSData *jsonData = [NSJSONSerialization dataWithJSONObject:params options:NSJSONWritingPrettyPrinted error:nil];
    NSString *jsonStr = [[NSString alloc]initWithData:jsonData encoding:NSUTF8StringEncoding];
    [self.channel invokeMethod:@"onListener" arguments:jsonStr];
}

- (void)onNetStatus:(NSDictionary *)param {
    [self invokeListener:@"onNetStatus" arguments:param];
}

- (void)onPushEvent:(int)EvtID withParam:(NSDictionary *)param {
    [param setValue:[NSNumber numberWithInteger:EvtID] forKey:@"code"];
    [self invokeListener:@"onPushEvent" arguments:param];
}

- (void)onScreenCapturePaused:(int)reason {
    
}

- (void)onScreenCaptureResumed:(int)reason {
    
}

- (void)onScreenCaptureStarted {
    
}

- (void)onScreenCaptureStoped:(int)reason {
    
}

@end
