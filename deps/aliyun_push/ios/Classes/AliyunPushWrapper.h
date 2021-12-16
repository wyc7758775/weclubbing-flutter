#import <Flutter/Flutter.h>
#import <UserNotifications/UserNotifications.h>
#import <CloudPushSDK/CloudPushSDK.h>
#import "AliyunPushResult+Flutter.h"

NS_ASSUME_NONNULL_BEGIN

#define AliyunPushChannelName(name) [NSString stringWithFormat:@"aliyun_push/%@", name]

@interface AliyunPushWrapper : NSObject <FlutterPlugin, UNUserNotificationCenterDelegate>

@property(nonatomic, strong) NSString *channelName;
@property(nonatomic, strong) FlutterMethodChannel *channel;
@property(nonatomic, strong) NSObject<FlutterPluginRegistrar> *flutterPluginRegister;

- (instancetype)initWithChannelName:(NSString *)aChannelName
        registrar:(NSObject<FlutterPluginRegistrar> *)registrar;

- (void)wrapperCallBack:(FlutterResult)result
        channelName:(NSString *)aChannelName
        response:(nullable id)response;

- (void)wrapperCallBack:(FlutterResult)result
        channelName:(NSString *)aChannelName
        callbackResult:(CloudPushCallbackResult *)callbackResult
        response:(nullable id)response;

- (void)wrapperInvokeMethod:(NSString *)method
        response:(nullable id)response;

- (void)wrapperInvokeMethod:(NSString *)method
        callbackResult:(CloudPushCallbackResult *)callbackResult
        response:(nullable id)response;

+ (nonnull NSMutableDictionary *)getCallbackResult:(NSString *)aChannelName
        callbackResult:(CloudPushCallbackResult *)callbackResult
        response:(nullable id)response;


+ (nonnull NSMutableDictionary *)getSuccessResult:(NSString *)aChannelName
        response:(nullable id)response;

+ (nonnull NSMutableDictionary *)getErrorResult:(NSString *)aChannelName
        callbackResult:(nullable CloudPushCallbackResult *) callbackResult
        errorCode:(nullable id)errorCode
        errorMessage:(nullable id)errorMessage;

+ (NSString *)convert2JSONWithDictionary:(NSDictionary *)dic;
+ (NSDictionary *)convert2DictionaryWithJSONString:(NSString *)jsonString;

@end

NS_ASSUME_NONNULL_END
