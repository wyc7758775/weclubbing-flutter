#import "AliyunOssWrapper.h"
#import "AliyunOssError+Flutter.h"
#define aliyun_oss_dispatch_main_async_safe(block) \
	if ([NSThread isMainThread]) { \
		block(); \
	} else { \
		dispatch_async(dispatch_get_main_queue(), block); \
	}


@implementation AliyunOssWrapper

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
        uploadId:(NSString *)uploadId
        error:(NSError *)error
        object:(NSObject *)aObj
{
	if (result) {
		NSMutableDictionary *dic = [NSMutableDictionary dictionary];
		dic[@"error"] = [error toJson:uploadId];
		if (aObj) {
			dic[aChannelName] = aObj;
		}

		aliyun_oss_dispatch_main_async_safe(^(){
			result(dic);
		});
	}
}

- (void)wrapperInvokeMethod:(NSString *)method
        uploadId:(NSString *)uploadId
        error:(NSError *)error
        object:(NSObject *)aObj
{
	NSMutableDictionary *dic = [NSMutableDictionary dictionary];
	dic[@"error"] = [error toJson:uploadId];
	if (aObj) {
		dic[method] = aObj;
	}

	aliyun_oss_dispatch_main_async_safe(^(){
		[self.channel invokeMethod:method
		 arguments:dic];
	});
}

- (void)handleMethodCall:(FlutterMethodCall*)call result:(FlutterResult)result {
	result(FlutterMethodNotImplemented);
}


+ (void)registerWithRegistrar:(nonnull NSObject<FlutterPluginRegistrar> *)registrar {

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
