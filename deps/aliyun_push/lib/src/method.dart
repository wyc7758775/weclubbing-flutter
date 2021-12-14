// ignore_for_file: public_member_api_docs

/// api
class AliyunPushMethod {
  /// AliyunPushClient
  static const String getDeviceId = 'getDeviceId';
  static const String checkPushChannelStatus = 'checkPushChannelStatus';
  static const String getApnsDeviceToken = 'getApnsDeviceToken';
  static const String register = 'register';
  static const String enableLog = 'enableLog';
  static const String turnOnPushChannel = 'turnOnPushChannel';
  static const String turnOffPushChannel = 'turnOffPushChannel';
  static const String bindAccount = 'bindAccount';
  static const String unbindAccount = 'unbindAccount';
  static const String bindTag = 'bindTag';
  static const String unbindTag = 'unbindTag';
  static const String listTags = 'listTags';
  static const String addAlias = 'addAlias';
  static const String removeAlias = 'removeAlias';
  static const String listAliases = 'listAliases';
  static const String setNotificationSoundFilePath =
      'setNotificationSoundFilePath';
  static const String setDoNotDisturb = 'setDoNotDisturb';
  static const String closeDoNotDisturbMode = 'closeDoNotDisturbMode';
  static const String clearNotifications = 'clearNotifications';
  static const String bindPhoneNumber = 'bindPhoneNumber';
  static const String unbindPhoneNumber = 'unbindPhoneNumber';
  static const String configureNotificationPresentationOption =
      'configureNotificationPresentationOption';
  static const String registerMiPush = 'registerMiPush';
  static const String registerHuaWeiPush = 'registerHuaWeiPush';
  static const String registerVivoPush = 'registerVivoPush';
  static const String registerOppoPush = 'registerOppoPush';
  static const String registerMeiZuPush = 'registerMeiZuPush';

  /// AliyunPushClientDelegate
  static const String onAliyunPushRegister = 'onAliyunPushRegister';
  static const String onAliyunPushMessage = 'onAliyunPushMessage';
  static const String onAliyunPushNotification = 'onAliyunPushNotification';

  static const String onAliyunPushNotificationOpened =
      'onAliyunPushNotificationOpened';
  static const String onAliyunPushNotificationRemoved =
      'onAliyunPushNotificationRemoved';
  static const String onAliyunPushNotificationClickedWithNoAction =
      'onAliyunPushNotificationClickedWithNoAction';
  static const String onAliyunPushNotificationReceivedInApp =
      'onAliyunPushNotificationReceivedInApp';
}
