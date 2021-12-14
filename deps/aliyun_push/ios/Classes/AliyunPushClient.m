#import "AliyunPushClient.h"

@implementation AliyunPushClient

#pragma mark - Singleton

static AliyunPushClient* _instance = nil;

static UNUserNotificationCenter *_notificationCenter;

static UNNotificationPresentationOptions _notificationPresentationOption = UNNotificationPresentationOptionNone;

+(AliyunPushClient *) getInstance {
	static dispatch_once_t onceToken;
	dispatch_once(&onceToken, ^{
		_instance = [[self alloc]init];
	});
	return _instance;
}

#pragma mark - FlutterPlugin

- (instancetype)initWithChannelName:(NSString *)aChannelName
        registrar:(NSObject<FlutterPluginRegistrar>*)registrar {
	if(self = [super initWithChannelName:aChannelName
	           registrar:registrar]) {
		[registrar addApplicationDelegate:_instance];
	}
	self.channelName = aChannelName;
	_instance = self;
	return _instance;
}

- (void)handleMethodCall:(FlutterMethodCall*)call result:(FlutterResult)result {
	if ([AliyunPushMethodGetDeviceId isEqualToString:call.method]) {
		[_instance getDeviceId:call result:result];
	} else if ([AliyunPushMethodCheckPushChannelStatus isEqualToString:call.method]) {
		[_instance checkPushChannelStatus:call result:result];
	} else if ([AliyunPushMethodGetApnsDeviceToken isEqualToString:call.method]) {
		[_instance getApnsDeviceToken:call result:result];
	} else if ([AliyunPushMethodRegister isEqualToString:call.method]) {
		[_instance registerAliyunPush:call result:result];
	} else if ([AliyunPushMethodEnableLog isEqualToString:call.method]) {
		[_instance enableLog:call result:result];
	} else if ([AliyunPushMethodTurnOnPushChannel isEqualToString:call.method]) {
		[_instance turnOnPushChannel:call result:result];
	} else if ([AliyunPushMethodTurnOffPushChannel isEqualToString:call.method]) {
		[_instance turnOffPushChannel:call result:result];
	} else if ([AliyunPushMethodBindAccount isEqualToString:call.method]) {
		[_instance bindAccount:call result:result];
	} else if ([AliyunPushMethodUnbindAccount isEqualToString:call.method]) {
		[_instance unbindAccount:call result:result];
	} else if ([AliyunPushMethodBindTag isEqualToString:call.method]) {
		[_instance bindTag:call result:result];
	} else if ([AliyunPushMethodUnbindTag isEqualToString:call.method]) {
		[_instance unbindTag:call result:result];
	} else if ([AliyunPushMethodListTags isEqualToString:call.method]) {
		[_instance listTags:call result:result];
	} else if ([AliyunPushMethodAddAlias isEqualToString:call.method]) {
		[_instance addAlias:call result:result];
	} else if ([AliyunPushMethodRemoveAlias isEqualToString:call.method]) {
		[_instance removeAlias:call result:result];
	} else if ([AliyunPushMethodListAliases isEqualToString:call.method]) {
		[_instance listAliases:call result:result];
	} else if ([AliyunPushMethodSetNotificationSoundFilePath isEqualToString:call.method]) {
		[_instance setNotificationSoundFilePath:call result:result];
	} else if ([AliyunPushMethodSetDoNotDisturb isEqualToString:call.method]) {
		[_instance setDoNotDisturb:call result:result];
	} else if ([AliyunPushMethodCloseDoNotDisturbMode isEqualToString:call.method]) {
		[_instance closeDoNotDisturbMode:call result:result];
	} else if ([AliyunPushMethodClearNotifications isEqualToString:call.method]) {
		[_instance clearNotifications:call result:result];
	} else if ([AliyunPushMethodBindPhoneNumber isEqualToString:call.method]) {
		[_instance bindPhoneNumber:call result:result];
	} else if ([AliyunPushMethodUnbindPhoneNumber isEqualToString:call.method]) {
		[_instance unbindPhoneNumber:call result:result];
	} else if ([AliyunPushMethodConfigureNotificationPresentationOption isEqualToString:call.method]) {
		[_instance configureNotificationPresentationOption:call result:result];
	} else if ([AliyunPushMethodRegisterMiPush isEqualToString:call.method]) {
		[_instance registerMiPush:call result:result];
	} else if ([AliyunPushMethodRegisterHuaWeiPush isEqualToString:call.method]) {
		[_instance registerHuaWeiPush:call result:result];
	} else if ([AliyunPushMethodRegisterVivoPush isEqualToString:call.method]) {
		[_instance registerVivoPush:call result:result];
	} else if ([AliyunPushMethodRegisterOppoPush isEqualToString:call.method]) {
		[_instance registerOppoPush:call result:result];
	} else if ([AliyunPushMethodRegisterMeiZuPush isEqualToString:call.method]) {
		[_instance registerMeiZuPush:call result:result];
	} else {
		result(FlutterMethodNotImplemented);
	}
}

#pragma mark - Actions

- (void)getDeviceId:(FlutterMethodCall*)call result:(FlutterResult)result {
	NSString * deviceId = [CloudPushSDK getDeviceId];
	NSMutableDictionary * response = [AliyunPushClient getSuccessResult:AliyunPushMethodGetDeviceId response:deviceId];
	[_instance wrapperCallBack:result
	 channelName:AliyunPushMethodGetDeviceId
	 response:response];
}

- (void)checkPushChannelStatus:(FlutterMethodCall*)call result:(FlutterResult)result {
	BOOL isChannelOpened = [CloudPushSDK isChannelOpened];
	NSMutableDictionary * response = [AliyunPushClient getSuccessResult:AliyunPushMethodCheckPushChannelStatus response:@(isChannelOpened)];
	[_instance wrapperCallBack:result
	 channelName:AliyunPushMethodCheckPushChannelStatus
	 response:response];
}

- (void)getApnsDeviceToken:(FlutterMethodCall*)call result:(FlutterResult)result {
	NSString *deviceToken = [CloudPushSDK getApnsDeviceToken];
	NSMutableDictionary * response = [AliyunPushClient getSuccessResult:AliyunPushMethodGetApnsDeviceToken response:deviceToken];
	[_instance wrapperCallBack:result
	 channelName:AliyunPushMethodGetApnsDeviceToken
	 response:response];
}

- (void)registerAliyunPush:(FlutterMethodCall*)call result:(FlutterResult)result {
	NSString *appKey = call.arguments[@"appKey"];
	NSString *appSecret = call.arguments[@"appSecret"];
	[CloudPushSDK asyncInit:appKey appSecret:appSecret callback:^(CloudPushCallbackResult *res) {
	         [_instance wrapperInvokeMethod:AliyunPushMethodOnAliyunPushRegister callbackResult:res response:nil];
	 }];
	NSMutableDictionary * response = [AliyunPushClient getSuccessResult:AliyunPushMethodRegister response:nil];
	[_instance wrapperCallBack:result
	 channelName:AliyunPushMethodRegister
	 response:response];
}

- (void)enableLog:(FlutterMethodCall*)call result:(FlutterResult)result {
	BOOL enable = [call.arguments[@"enable"] boolValue];
	if (enable) {
		[CloudPushSDK turnOnDebug];
	}
	NSMutableDictionary * response = [AliyunPushClient getSuccessResult:AliyunPushMethodRegister response:nil];
	[_instance wrapperCallBack:result
	 channelName:AliyunPushMethodEnableLog
	 response:response];
}

- (void)turnOnPushChannel:(FlutterMethodCall*)call result:(FlutterResult)result {
	NSMutableDictionary * response = [AliyunPushClient getSuccessResult:AliyunPushMethodTurnOnPushChannel response:nil];
	[_instance wrapperCallBack:result
	 channelName:AliyunPushMethodTurnOnPushChannel
	 response:response];
}

- (void)turnOffPushChannel:(FlutterMethodCall*)call result:(FlutterResult)result {
	NSMutableDictionary * response = [AliyunPushClient getSuccessResult:AliyunPushMethodTurnOffPushChannel response:nil];
	[_instance wrapperCallBack:result
	 channelName:AliyunPushMethodTurnOffPushChannel
	 response:response];
}

- (void)bindAccount:(FlutterMethodCall*)call result:(FlutterResult)result {
	NSString *account = call.arguments[@"account"];
	[CloudPushSDK bindAccount:account withCallback:^(CloudPushCallbackResult *res) {
	         [_instance wrapperCallBack:result
	          channelName:AliyunPushMethodBindAccount
	          callbackResult:res
	          response:nil];
	 }];
}

- (void)unbindAccount:(FlutterMethodCall*)call result:(FlutterResult)result {
	[CloudPushSDK unbindAccount:^(CloudPushCallbackResult *res) {
	         [_instance wrapperCallBack:result
	          channelName:AliyunPushMethodUnbindAccount
	          callbackResult:res
	          response:nil];
	 }];
}

- (void)bindTag:(FlutterMethodCall*)call result:(FlutterResult)result {
	int target = [call.arguments[@"target"] intValue];
	NSArray *tags = call.arguments[@"tags"];
	NSString *alias = call.arguments[@"alias"];
	[CloudPushSDK bindTag:target withTags:tags withAlias:alias withCallback:^(CloudPushCallbackResult *res) {
	         [_instance wrapperCallBack:result
	          channelName:AliyunPushMethodBindTag
	          callbackResult:res
	          response:nil];
	 }];
}

- (void)unbindTag:(FlutterMethodCall*)call result:(FlutterResult)result {
	int target = [call.arguments[@"target"] intValue];
	NSArray *tags = call.arguments[@"tags"];
	NSString *alias = call.arguments[@"alias"];
	[CloudPushSDK bindTag:target withTags:tags withAlias:alias withCallback:^(CloudPushCallbackResult *res) {
	         [_instance wrapperCallBack:result
	          channelName:AliyunPushMethodUnbindTag
	          callbackResult:res
	          response:nil];
	 }];
}

- (void)listTags:(FlutterMethodCall*)call result:(FlutterResult)result {
	int target = [call.arguments[@"target"] intValue];
	[CloudPushSDK listTags:target withCallback:^(CloudPushCallbackResult *res) {
	         [_instance wrapperCallBack:result
	          channelName:AliyunPushMethodListTags
	          callbackResult:res
	          response:nil];
	 }];
}

- (void)addAlias:(FlutterMethodCall*)call result:(FlutterResult)result {
	NSString *alias = call.arguments[@"alias"];
	[CloudPushSDK addAlias:alias withCallback:^(CloudPushCallbackResult *res) {
	         [_instance wrapperCallBack:result
	          channelName:AliyunPushMethodAddAlias
	          callbackResult:res
	          response:nil];
	 }];
}

- (void)removeAlias:(FlutterMethodCall*)call result:(FlutterResult)result {
	NSString *alias = call.arguments[@"alias"];
	[CloudPushSDK removeAlias:alias withCallback:^(CloudPushCallbackResult *res) {
	         [_instance wrapperCallBack:result
	          channelName:AliyunPushMethodRemoveAlias
	          callbackResult:res
	          response:nil];
	 }];
}

- (void)listAliases:(FlutterMethodCall*)call result:(FlutterResult)result {
	[CloudPushSDK listAliases:^(CloudPushCallbackResult *res) {
	         [_instance wrapperCallBack:result
	          channelName:AliyunPushMethodListAliases
	          callbackResult:res
	          response:nil];
	 }];
}

- (void)setNotificationSoundFilePath:(FlutterMethodCall*)call result:(FlutterResult)result {
	NSMutableDictionary * response = [AliyunPushClient getSuccessResult:AliyunPushMethodSetNotificationSoundFilePath response:nil];
	[_instance wrapperCallBack:result
	 channelName:AliyunPushMethodSetNotificationSoundFilePath
	 response:response];
}

- (void)setDoNotDisturb:(FlutterMethodCall*)call result:(FlutterResult)result {
	NSMutableDictionary * response = [AliyunPushClient getSuccessResult:AliyunPushMethodSetDoNotDisturb response:nil];
	[_instance wrapperCallBack:result
	 channelName:AliyunPushMethodSetDoNotDisturb
	 response:response];
}

- (void)closeDoNotDisturbMode:(FlutterMethodCall*)call result:(FlutterResult)result {
	NSMutableDictionary * response = [AliyunPushClient getSuccessResult:AliyunPushMethodCloseDoNotDisturbMode response:nil];
	[_instance wrapperCallBack:result
	 channelName:AliyunPushMethodCloseDoNotDisturbMode
	 response:response];
}

- (void)clearNotifications:(FlutterMethodCall*)call result:(FlutterResult)result {
	NSMutableDictionary * response = [AliyunPushClient getSuccessResult:AliyunPushMethodClearNotifications response:nil];
	[_instance wrapperCallBack:result
	 channelName:AliyunPushMethodClearNotifications
	 response:response];
}

- (void)bindPhoneNumber:(FlutterMethodCall*)call result:(FlutterResult)result {
	NSMutableDictionary * response = [AliyunPushClient getSuccessResult:AliyunPushMethodBindPhoneNumber response:nil];
	[_instance wrapperCallBack:result
	 channelName:AliyunPushMethodBindPhoneNumber
	 response:response];
}

- (void)unbindPhoneNumber:(FlutterMethodCall*)call result:(FlutterResult)result {
	NSMutableDictionary * response = [AliyunPushClient getSuccessResult:AliyunPushMethodUnbindPhoneNumber response:nil];
	[_instance wrapperCallBack:result
	 channelName:AliyunPushMethodUnbindPhoneNumber
	 response:response];
}

- (void)configureNotificationPresentationOption:(FlutterMethodCall*)call result:(FlutterResult)result {
	// 系统版本
	float systemVersionNum = [[[UIDevice currentDevice] systemVersion] floatValue];
	if (systemVersionNum >= 10.0) {
		BOOL sound = [call.arguments[@"sound"] boolValue];
		if(sound) {
			_notificationPresentationOption = _notificationPresentationOption | UNNotificationPresentationOptionSound;
		}

		BOOL alert = [call.arguments[@"alert"] boolValue];
		if(alert) {
			_notificationPresentationOption = _notificationPresentationOption | UNNotificationPresentationOptionAlert;
		}

		BOOL badge = [call.arguments[@"badge"] boolValue];
		if(badge) {
			_notificationPresentationOption = _notificationPresentationOption | UNNotificationPresentationOptionBadge;
		}
	}

	NSMutableDictionary * response = [AliyunPushClient getSuccessResult:AliyunPushMethodClearNotifications response:nil];
	[_instance wrapperCallBack:result
	 channelName:AliyunPushMethodClearNotifications
	 response:response];
}

- (void)registerMiPush:(FlutterMethodCall*)call result:(FlutterResult)result {
	NSMutableDictionary * response = [AliyunPushClient getSuccessResult:AliyunPushMethodRegisterMiPush response:nil];
	[_instance wrapperCallBack:result
	 channelName:AliyunPushMethodRegisterMiPush
	 response:response];
}

- (void)registerHuaWeiPush:(FlutterMethodCall*)call result:(FlutterResult)result {
	NSMutableDictionary * response = [AliyunPushClient getSuccessResult:AliyunPushMethodRegisterHuaWeiPush response:nil];
	[_instance wrapperCallBack:result
	 channelName:AliyunPushMethodRegisterHuaWeiPush
	 response:response];
}

- (void)registerVivoPush:(FlutterMethodCall*)call result:(FlutterResult)result {
	NSMutableDictionary * response = [AliyunPushClient getSuccessResult:AliyunPushMethodRegisterVivoPush response:nil];
	[_instance wrapperCallBack:result
	 channelName:AliyunPushMethodRegisterVivoPush
	 response:response];
}

- (void)registerOppoPush:(FlutterMethodCall*)call result:(FlutterResult)result {
	NSMutableDictionary * response = [AliyunPushClient getSuccessResult:AliyunPushMethodRegisterOppoPush response:nil];
	[_instance wrapperCallBack:result
	 channelName:AliyunPushMethodRegisterOppoPush
	 response:response];
}

- (void)registerMeiZuPush:(FlutterMethodCall*)call result:(FlutterResult)result {
	NSMutableDictionary * response = [AliyunPushClient getSuccessResult:AliyunPushMethodRegisterMeiZuPush response:nil];
	[_instance wrapperCallBack:result
	 channelName:AliyunPushMethodRegisterMeiZuPush
	 response:response];
}

#pragma mark - 推送配置

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
	[self registerAPNS:application];

	// SDK初始化，无需输入配置信息
	// 请从控制台下载AliyunEmasServices-Info.plist配置文件，并正确拖入工程
	[CloudPushSDK autoInit:^(CloudPushCallbackResult *res) {
	         if (res.success) {
			 NSLog(@"AliyunPushClient auto init success, deviceId: %@.", [CloudPushSDK getDeviceId]);
		 } else {
			 NSLog(@"AliyunPushClient auto init failed, error: %@", res.error);
		 }
	         [_instance wrapperInvokeMethod:AliyunPushMethodOnAliyunPushRegister callbackResult:res response:nil];
	 }];

	[self listenerOnChannelOpened];
	[self registerMessageReceive];
	[CloudPushSDK sendNotificationAck:launchOptions];

	return NO;
}

/*
 *  苹果推送注册成功回调，将苹果返回的deviceToken上传到CloudPush服务器
 */
- (void)application:(UIApplication *)application didRegisterForRemoteNotificationsWithDeviceToken:(NSData *)deviceToken {
	[CloudPushSDK registerDevice:deviceToken withCallback:^(CloudPushCallbackResult *res) {
	         if (res.success) {
			 NSLog(@"AliyunPushClient Register deviceToken success.");
		 } else {
			 NSLog(@"AliyunPushClient Register deviceToken failed, error: %@", res.error);
		 }
	 }];
}

/*
 *  苹果推送注册失败回调
 */
- (void)application:(UIApplication *)application didFailToRegisterForRemoteNotificationsWithError:(NSError *)error {
	NSLog(@"AliyunPushClient didFailToRegisterForRemoteNotificationsWithError %@", error);
}

/**
 *    注册苹果推送，获取deviceToken用于推送
 */
- (void)registerAPNS:(UIApplication *)application {
	// 系统版本
	float systemVersionNum = [[[UIDevice currentDevice] systemVersion] floatValue];
	if (systemVersionNum >= 10.0) {
		// iOS 10 推送
		_notificationCenter = [UNUserNotificationCenter currentNotificationCenter];
		// 创建category，并注册到通知中心
		// [self createCustomNotificationCategory];
		_notificationCenter.delegate = self;
		// 请求推送权限
		[_notificationCenter requestAuthorizationWithOptions:UNAuthorizationOptionAlert | UNAuthorizationOptionBadge | UNAuthorizationOptionSound completionHandler:^(BOOL granted, NSError *_Nullable error) {
		         if (granted) {
				 // granted
				 NSLog(@"AliyunPushClient User authored notification.");
				 // 向APNs注册，获取deviceToken
				 dispatch_async(dispatch_get_main_queue(), ^{
							[application registerForRemoteNotifications];
						});
			 } else {
				 // not granted
				 NSLog(@"AliyunPushClient User denied notification.");
			 }
		 }];
	} else if (systemVersionNum >= 8.0) {
		// iOS 8 推送
#pragma clang diagnostic push
#pragma clang diagnostic ignored"-Wdeprecated-declarations"
		[application registerUserNotificationSettings:
		 [UIUserNotificationSettings settingsForTypes:
		  (UIUserNotificationTypeSound | UIUserNotificationTypeAlert | UIUserNotificationTypeBadge)
		  categories:nil]];
		[application registerForRemoteNotifications];
#pragma clang diagnostic pop
	} else {
		// iOS < 8 推送
#pragma clang diagnostic push
#pragma clang diagnostic ignored"-Wdeprecated-declarations"
		[[UIApplication sharedApplication] registerForRemoteNotificationTypes:
		 (UIRemoteNotificationTypeAlert | UIRemoteNotificationTypeBadge | UIRemoteNotificationTypeSound)];
#pragma clang diagnostic pop
	}
}

/**
 *    注册推送通道打开监听
 */
- (void)listenerOnChannelOpened {
	[[NSNotificationCenter defaultCenter] addObserver:self
	 selector:@selector(onChannelOpened:)
	 name:@"CCPDidChannelConnectedSuccess"
	 object:nil];

}


/**
 *    注册推送消息到来监听
 */
- (void)registerMessageReceive {
	[[NSNotificationCenter defaultCenter] addObserver:self
	 selector:@selector(onMessageReceived:)
	 name:@"CCPDidReceiveMessageNotification"
	 object:nil];
}

/**
 *    推送通道打开回调
 */
- (void)onChannelOpened:(NSNotification *)notification {
}

/**
 *    处理到来推送消息
 */
- (void)onMessageReceived:(NSNotification *)notification {

	CCPSysMessage *message = [notification object];
	NSString *title = [[NSString alloc] initWithData:message.title encoding:NSUTF8StringEncoding];
	NSString *body = [[NSString alloc] initWithData:message.body encoding:NSUTF8StringEncoding];

	[_instance wrapperInvokeMethod:AliyunPushMethodOnAliyunPushMessage
	 response:@{
	         @"title": title,
	         @"content": body
	}];
}


/**
 *  处理iOS 10通知(iOS 10+)
 */
- (void)handleiOS10Notification:(UNNotification *)notification fromFront:(BOOL)fromFront {

	UNNotificationRequest *request = notification.request;
	UNNotificationContent *content = request.content;
	NSDate *noticeDate = notification.date;
	NSString *title = content.title;
	NSString *subtitle = content.subtitle;
	NSString *body = content.body;
	NSDictionary *extras = content.userInfo;

	// 清除角标
	[UIApplication sharedApplication].applicationIconBadgeNumber = 0;

	// 通知打开回执上报
	[CloudPushSDK sendNotificationAck:extras];

	NSMutableDictionary *result = [[NSMutableDictionary alloc] init];
	if (title != nil) {
		result[@"title"] = title;
	}
	if (body != nil) {
		result[@"summary"] = body;
	}
	if (extras != nil) {
		result[@"extras"] = [AliyunPushClient convert2JSONWithDictionary:extras];
	}
	if (subtitle != nil) {
		result[@"subtitle"] = subtitle;
	}
	if (fromFront) {
		[_instance wrapperInvokeMethod:AliyunPushMethodOnAliyunPushNotification
		 response:result];
	} else {
		dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
			[_instance wrapperInvokeMethod:AliyunPushMethodOnAliyunPushNotificationOpened
			 response:result];
		});
	}
}

/**
 *  App处于前台时收到通知(iOS 10+)
 */
- (void)userNotificationCenter:(UNUserNotificationCenter *)center willPresentNotification:(UNNotification *)notification withCompletionHandler:(void (^)(UNNotificationPresentationOptions))completionHandler {
	// 处理iOS 10通知，并上报通知打开回执
	[self handleiOS10Notification:notification fromFront:YES];
	completionHandler(_notificationPresentationOption);
}

/**
 *  触发通知动作时回调，比如点击、删除通知和点击自定义action(iOS 10+)
 */

- (void)userNotificationCenter:(UNUserNotificationCenter *)center didReceiveNotificationResponse:(UNNotificationResponse *)response withCompletionHandler:(void (^)())completionHandler {
	NSString *userAction = response.actionIdentifier;
	// 点击通知打开
	if ([userAction isEqualToString:UNNotificationDefaultActionIdentifier]) {
		// 处理iOS 10通知，并上报通知打开回执
		[self handleiOS10Notification:response.notification fromFront:NO];
	}
	// 通知dismiss，category创建时传入UNNotificationCategoryOptionCustomDismissAction才可以触发
	if ([userAction isEqualToString:UNNotificationDismissActionIdentifier]) {
		[_instance wrapperInvokeMethod:AliyunPushMethodOnAliyunPushNotificationRemoved
		 response:@{
		         @"messageId": response.notification.request.identifier,
		}];
	}
	completionHandler();
}

@end
