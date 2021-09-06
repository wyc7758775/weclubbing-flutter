#import "AliyunOssClient.h"
#import "AliyunOssUpload.h"
#import "AliyunOssMethod.h"

@implementation AliyunOssClient


#pragma mark - Singleton

static AliyunOssClient* instance = nil;

+(AliyunOssClient *) getInstance {
	static dispatch_once_t onceToken;
	dispatch_once(&onceToken, ^{
		instance = [[self alloc]init];
	});
	return instance;
}

#pragma mark - FlutterPlugin

- (instancetype)initWithChannelName:(NSString *)aChannelName
        registrar:(NSObject<FlutterPluginRegistrar>*)registrar {
	if(self = [super initWithChannelName:aChannelName
	           registrar:registrar]) {
		[self registerManagers];
	}
	return self;
}

- (void)registerManagers {
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wunused-variable"
	AliyunOssUpload * upload = [[AliyunOssUpload alloc] initWithChannelName:AliyunOssChannelName(@"upload") registrar:self.flutterPluginRegister];

#pragma clang diagnostic pop

}

- (void)handleMethodCall:(FlutterMethodCall*)call result:(FlutterResult)result {
	if ([AliyunOssMethodKeyEnableLog isEqualToString:call.method]) {
		[self enableLog:call result:result];
	} else if ([AliyunOssMethodKeyInit isEqualToString:call.method]) {
		[self init:call result:result];
	} else {
		result(FlutterMethodNotImplemented);
	}
}

#pragma mark - Actions

- (void)enableLog:(FlutterMethodCall*)call result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	BOOL enable = [call.arguments[@"enable"] boolValue];

	if (enable) {
		[OSSLog enableLog];
	} else {
		[OSSLog disableLog];
	}

	[weakSelf wrapperCallBack:result
	 channelName:AliyunOssMethodKeyEnableLog
	 uploadId:nil
	 error:nil
	 object:@(true)];
}

- (void)init:(FlutterMethodCall*)call result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	NSString *serverUrl = call.arguments[@"serverUrl"];
	NSString *endpoint = call.arguments[@"endpoint"];
	int maxRetryCount = [call.arguments[@"maxRetryCount"] intValue];
	int maxConcurrentRequestCount = [call.arguments[@"maxConcurrentRequestCount"] intValue];
	int timeoutIntervalForRequest = [call.arguments[@"timeoutIntervalForRequest"] intValue];
	int timeoutIntervalForResource = [call.arguments[@"timeoutIntervalForResource"] intValue];

	// 推荐使用OSSAuthCredentialProvider，token过期后会自动刷新
	id<OSSCredentialProvider> credential = [[OSSAuthCredentialProvider alloc] initWithAuthServerUrl:serverUrl];

	// 配置
	OSSClientConfiguration * conf = [OSSClientConfiguration new];
	conf.maxRetryCount = maxRetryCount; // 网络请求遇到异常失败后的重试次数 3
	conf.maxConcurrentRequestCount = maxConcurrentRequestCount; // 最大并发请求数 5
	conf.timeoutIntervalForRequest = timeoutIntervalForRequest; // 网络请求的超时时间 30
	conf.timeoutIntervalForResource = timeoutIntervalForResource; // 允许资源传输的最长时间 24 * 60 * 60
	self.client = [[OSSClient alloc] initWithEndpoint:endpoint credentialProvider:credential clientConfiguration:conf];

	[weakSelf wrapperCallBack:result
	 channelName:AliyunOssMethodKeyInit
	 uploadId:nil
	 error:nil
	 object:@(true)];
}

- (BOOL)checkInit:(NSString *)method result:(FlutterResult)result {
	__weak typeof(self) weakSelf = self;

	BOOL isInit = self.client != nil;
	if (!isInit) {
		NSDictionary *userInfo = [NSDictionary dictionaryWithObject:@"call init first"                                                                      forKey:NSLocalizedDescriptionKey];
		NSError *aError = [NSError errorWithDomain:@"not initialized" code:-500 userInfo:userInfo];
		[weakSelf wrapperCallBack:result
		 channelName:method
		 uploadId:nil
		 error:aError
		 object:nil];
	}
	return isInit;
}

@end
