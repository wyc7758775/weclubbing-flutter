#import <Foundation/Foundation.h>

#pragma mark - AliyunPushClient
static NSString *const AliyunPushMethodGetDeviceId = @"getDeviceId";
static NSString *const AliyunPushMethodCheckPushChannelStatus = @"checkPushChannelStatus";
static NSString *const AliyunPushMethodGetApnsDeviceToken = @"getApnsDeviceToken";
static NSString *const AliyunPushMethodRegister = @"register";
static NSString *const AliyunPushMethodEnableLog = @"enableLog";
static NSString *const AliyunPushMethodTurnOnPushChannel = @"turnOnPushChannel";
static NSString *const AliyunPushMethodTurnOffPushChannel = @"turnOffPushChannel";
static NSString *const AliyunPushMethodBindAccount = @"bindAccount";
static NSString *const AliyunPushMethodUnbindAccount = @"unbindAccount";
static NSString *const AliyunPushMethodBindTag = @"bindTag";
static NSString *const AliyunPushMethodUnbindTag = @"unbindTag";
static NSString *const AliyunPushMethodListTags = @"listTags";
static NSString *const AliyunPushMethodAddAlias = @"addAlias";
static NSString *const AliyunPushMethodRemoveAlias = @"removeAlias";
static NSString *const AliyunPushMethodListAliases = @"listAliases";
static NSString *const AliyunPushMethodSetNotificationSoundFilePath = @"setNotificationSoundFilePath";
static NSString *const AliyunPushMethodSetDoNotDisturb = @"setDoNotDisturb";
static NSString *const AliyunPushMethodCloseDoNotDisturbMode = @"closeDoNotDisturbMode";
static NSString *const AliyunPushMethodClearNotifications = @"clearNotifications";
static NSString *const AliyunPushMethodBindPhoneNumber = @"bindPhoneNumber";
static NSString *const AliyunPushMethodUnbindPhoneNumber = @"unbindPhoneNumber";
static NSString *const AliyunPushMethodConfigureNotificationPresentationOption = @"configureNotificationPresentationOption";
static NSString *const AliyunPushMethodRegisterMiPush = @"registerMiPush";
static NSString *const AliyunPushMethodRegisterHuaWeiPush = @"registerHuaWeiPush";
static NSString *const AliyunPushMethodRegisterVivoPush = @"registerVivoPush";
static NSString *const AliyunPushMethodRegisterOppoPush = @"registerOppoPush";
static NSString *const AliyunPushMethodRegisterMeiZuPush = @"registerMeiZuPush";

#pragma mark - AliyunPushClientDelegate
static NSString *const AliyunPushMethodOnAliyunPushRegister = @"onAliyunPushRegister";
static NSString *const AliyunPushMethodOnAliyunPushMessage = @"onAliyunPushMessage";
static NSString *const AliyunPushMethodOnAliyunPushNotification = @"onAliyunPushNotification";
static NSString *const AliyunPushMethodOnAliyunPushNotificationOpened = @"onAliyunPushNotificationOpened";
static NSString *const AliyunPushMethodOnAliyunPushNotificationRemoved = @"onAliyunPushNotificationRemoved";
static NSString *const AliyunPushMethodOnAliyunPushNotificationClickedWithNoAction = @"onAliyunPushNotificationClickedWithNoAction";
static NSString *const AliyunPushMethodOnAliyunPushNotificationReceivedInApp = @"onAliyunPushNotificationReceivedInApp";

