package weclubbing.vicpalm.aliyun_push;

public class AliyunPushMethod {
  /// AliyunPushClient
  static final String getDeviceId = "etDeviceId";
  static final String checkPushChannelStatus = "checkPushChannelStatus";
  static final String getApnsDeviceToken = "getApnsDeviceToken";
  static final String register = "register";
  static final String enableLog = "enableLog";
  static final String turnOnPushChannel = "turnOnPushChannel";
  static final String turnOffPushChannel = "turnOffPushChannel";
  static final String bindAccount = "bindAccount";
  static final String unbindAccount = "unbindAccount";
  static final String bindTag = "bindTag";
  static final String unbindTag = "unbindTag";
  static final String listTags = "listTags";
  static final String addAlias = "addAlias";
  static final String removeAlias = "removeAlias";
  static final String listAliases = "listAliases";
  static final String setNotificationSoundFilePath = "setNotificationSoundFilePath";
  static final String setDoNotDisturb = "setDoNotDisturb";
  static final String closeDoNotDisturbMode = "closeDoNotDisturbMode";
  static final String clearNotifications = "clearNotifications";
  static final String bindPhoneNumber = "bindPhoneNumber";
  static final String unbindPhoneNumber = "unbindPhoneNumber";
  static final String configureNotificationPresentationOption =
      "configureNotificationPresentationOption";
  static final String registerMiPush = "registerMiPush";
  static final String registerHuaWeiPush = "registerHuaWeiPush";
  static final String registerVivoPush = "registerVivoPush";
  static final String registerOppoPush = "registerOppoPush";
  static final String registerMeiZuPush = "registerMeiZuPush";

  /// AliyunPushClientDelegate
  static final String onAliyunPushRegister = "onAliyunPushRegister";
  static final String onAliyunPushMessage = "onAliyunPushMessage";
  static final String onAliyunPushNotification = "onAliyunPushNotification";

  static final String onAliyunPushNotificationOpened = "onAliyunPushNotificationOpened";
  static final String onAliyunPushNotificationRemoved = "onAliyunPushNotificationRemoved";
  static final String onAliyunPushNotificationClickedWithNoAction =
      "onAliyunPushNotificationClickedWithNoAction";
  static final String onAliyunPushNotificationReceivedInApp =
      "onAliyunPushNotificationReceivedInApp";
}
