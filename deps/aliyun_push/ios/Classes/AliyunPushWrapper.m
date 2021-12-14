#import "AliyunPushWrapper.h"
#define aliyun_push_dispatch_main_async_safe(block) \
	if ([NSThread isMainThread]) { \
		block(); \
	} else { \
		dispatch_async(dispatch_get_main_queue(), block); \
	}

@implementation AliyunPushWrapper

- (instancetype)initWithChannelName:(NSString *)aChannelName
        registrar:(NSObject<FlutterPluginRegistrar>*)registrar {
	if(self = [super init]) {
		self.flutterPluginRegister = registrar;
		FlutterJSONMethodCodec *codec = [FlutterJSONMethodCodec sharedInstance];
		FlutterMethodChannel* channel = [FlutterMethodChannel methodChannelWithName:aChannelName
		                                 binaryMessenger:[registrar messenger]
		                                 codec:codec];
		self.channel = channel;
		[registrar addMethodCallDelegate:self channel:channel];
	}
	return self;
}

- (void)wrapperCallBack:(FlutterResult)result
        channelName:(NSString *)aChannelName
        response:(nullable id)response
{
	if (result) {
		aliyun_push_dispatch_main_async_safe(^(){
			result(response);
		});
	}
}
- (void)wrapperCallBack:(FlutterResult)result
        channelName:(NSString *)aChannelName
        callbackResult:(CloudPushCallbackResult *) callbackResult
        response:(nullable id)response
{
	if (result) {
		aliyun_push_dispatch_main_async_safe(^(){
			result([AliyunPushWrapper getCallbackResult:aChannelName callbackResult:callbackResult response:response]);
		});
	}
}

- (void)wrapperInvokeMethod:(NSString *)method
        response:(nullable id)response
{
	aliyun_push_dispatch_main_async_safe(^(){
		[self.channel invokeMethod:method
		 arguments:response];
	});
}

- (void)wrapperInvokeMethod:(NSString *)method
        callbackResult:(CloudPushCallbackResult *) callbackResult
        response:(nullable id)response
{
	aliyun_push_dispatch_main_async_safe(^(){
		[self.channel invokeMethod:method
		 arguments:[AliyunPushWrapper getCallbackResult:self->_channelName callbackResult:callbackResult response:response]];
	});
}

- (void)handleMethodCall:(FlutterMethodCall*)call result:(FlutterResult)result {
	result(FlutterMethodNotImplemented);
}


+ (void)registerWithRegistrar:(nonnull NSObject<FlutterPluginRegistrar> *)registrar {

}

+ (nonnull NSMutableDictionary *)getCallbackResult:(NSString *)aChannelName
        callbackResult:(CloudPushCallbackResult *)callbackResult
        response:(nullable id)response
{
	NSMutableDictionary *dic = [NSMutableDictionary dictionary];
	if (response != nil) {
		dic[aChannelName] = [callbackResult toJson:response];
	} else {
		dic[aChannelName] = [callbackResult toJson];
	}
	return dic;
}

+ (nonnull NSMutableDictionary *)getSuccessResult:(NSString *)aChannelName
        response:(nullable id)response
{
	NSMutableDictionary *dic = [NSMutableDictionary dictionary];
	dic[aChannelName] = @{
		@"success": @YES,
	};
	if (response != nil) {
        dic[aChannelName][@"response"] = response;
	}
	return dic;
}

+ (nonnull NSMutableDictionary *)getErrorResult:(NSString *)aChannelName
        callbackResult:(nullable CloudPushCallbackResult *) callbackResult
        errorCode:(nullable id)errorCode
        errorMessage:(nullable id)errorMessage
{
	NSMutableDictionary *dic = [NSMutableDictionary dictionary];
	dic[aChannelName] = @{
		@"success": @NO,
		@"errorCode": errorCode,
		@"errorMessage": errorMessage,
	};
	return dic;
}

+ (NSString *)convert2JSONWithDictionary:(NSDictionary *)dic {
	NSError *err;
	NSData *jsonData = [NSJSONSerialization dataWithJSONObject:dic options:0 error:&err];
	NSString *jsonString;
	if (jsonData) {
		jsonString = [[NSString alloc]initWithData:jsonData encoding:NSUTF8StringEncoding];
	}
	return jsonString;
}

+ (NSDictionary *)convert2DictionaryWithJSONString:(NSString *)jsonString {
	NSData *jsonData = [jsonString dataUsingEncoding:NSUTF8StringEncoding];
	NSError *err;
	NSDictionary *dic = [NSJSONSerialization JSONObjectWithData:jsonData
	                     options:NSJSONReadingMutableContainers
	                     error:&err];
	if(err) {
		return nil;
	}
	return dic;
}

@end
