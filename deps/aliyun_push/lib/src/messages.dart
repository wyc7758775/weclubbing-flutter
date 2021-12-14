import 'tools/extension.dart';

/// 推送消息
class AliyunPushMessageResponse {
  /// 构造
  const AliyunPushMessageResponse({
    this.messageId,
    this.appId,
    this.title,
    this.content,
    this.traceInfo,
  });

  /// 消息id
  final String? messageId;

  /// 应用id
  final String? appId;

  /// 标题
  final String? title;

  /// 内容
  final String? content;

  ///
  final String? traceInfo;

  ///
  factory AliyunPushMessageResponse.fromJson(Map<String, dynamic>? map) {
    if (map == null) {
      return const AliyunPushMessageResponse();
    }
    return AliyunPushMessageResponse(
      messageId: map.stringValue('messageId'),
      appId: map.stringValue('appId'),
      title: map.stringValue('title'),
      content: map.stringValue('content'),
      traceInfo: map.stringValue('traceInfo'),
    );
  }

  ///
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['messageId'] = messageId;
    data['appId'] = appId;
    data['title'] = title;
    data['content'] = content;
    data['traceInfo'] = traceInfo;
    return data;
  }
}

/// 通知消息
class AliyunPushNotificationResponse {
  /// 构造
  const AliyunPushNotificationResponse({
    this.title,
    this.summary,
    this.extras,
  });

  /// 标题
  final String? title;

  /// 内容
  final String? summary;

  /// 扩展
  final String? extras;

  ///
  factory AliyunPushNotificationResponse.fromJson(Map<String, dynamic>? map) {
    if (map == null) {
      return const AliyunPushNotificationResponse();
    }
    return AliyunPushNotificationResponse(
      title: map.stringValue('title'),
      summary: map.stringValue('summary'),
      extras: map.stringValue('extras'),
    );
  }

  ///
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['title'] = title;
    data['summary'] = summary;
    data['extras'] = extras;
    return data;
  }
}

/// 通知消息(打开)
class AliyunPushNotificationOpenedResponse {
  /// 构造
  const AliyunPushNotificationOpenedResponse({
    this.title,
    this.subtitle,
    this.summary,
    this.extras,
  });

  /// 标题
  final String? title;

  /// 副标题
  final String? subtitle;

  /// 内容
  final String? summary;

  /// 扩展
  final String? extras;

  ///
  factory AliyunPushNotificationOpenedResponse.fromJson(
      Map<String, dynamic>? map) {
    if (map == null) {
      return const AliyunPushNotificationOpenedResponse();
    }
    return AliyunPushNotificationOpenedResponse(
      title: map.stringValue('title'),
      subtitle: map.stringValue('subtitle'),
      summary: map.stringValue('summary'),
      extras: map.stringValue('extras'),
    );
  }

  ///
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['title'] = title;
    data['subtitle'] = subtitle;
    data['summary'] = summary;
    data['extras'] = extras;
    return data;
  }
}

/// 通知消息(点击无动作)
class AliyunPushNotificationClickedWithNoActionResponse {
  /// 构造
  const AliyunPushNotificationClickedWithNoActionResponse({
    this.title,
    this.summary,
    this.extras,
  });

  /// 标题
  final String? title;

  /// 内容
  final String? summary;

  /// 扩展
  final String? extras;

  ///
  factory AliyunPushNotificationClickedWithNoActionResponse.fromJson(
      Map<String, dynamic>? map) {
    if (map == null) {
      return const AliyunPushNotificationClickedWithNoActionResponse();
    }
    return AliyunPushNotificationClickedWithNoActionResponse(
      title: map.stringValue('title'),
      summary: map.stringValue('summary'),
      extras: map.stringValue('extras'),
    );
  }

  ///
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['title'] = title;
    data['summary'] = summary;
    data['extras'] = extras;
    return data;
  }
}

/// 通知消息(app)
class AliyunPushNotificationReceivedInAppResponse {
  /// 构造
  const AliyunPushNotificationReceivedInAppResponse({
    this.title,
    this.summary,
    this.extras,
    this.openType,
    this.openActivity,
    this.openUrl,
  });

  /// 标题
  final String? title;

  /// 内容
  final String? summary;

  /// 扩展
  final String? extras;

  /// 类型
  final int? openType;

  /// 打开活动进程
  final String? openActivity;

  /// 打开链接
  final String? openUrl;

  ///
  factory AliyunPushNotificationReceivedInAppResponse.fromJson(
      Map<String, dynamic>? map) {
    if (map == null) {
      return const AliyunPushNotificationReceivedInAppResponse();
    }
    return AliyunPushNotificationReceivedInAppResponse(
      title: map.stringValue('title'),
      summary: map.stringValue('summary'),
      extras: map.stringValue('extras'),
      openType: map.intValue('openType'),
      openActivity: map.stringValue('openActivity'),
      openUrl: map.stringValue('openUrl'),
    );
  }

  ///
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['title'] = title;
    data['summary'] = summary;
    data['extras'] = extras;
    data['openType'] = openType;
    data['openActivity'] = openActivity;
    data['openUrl'] = openUrl;
    return data;
  }
}

/// 删除消息
class AliyunPushNotificationRemovedResponse {
  /// 构造
  const AliyunPushNotificationRemovedResponse({
    this.messageId,
  });

  /// 标题
  final String? messageId;

  ///
  factory AliyunPushNotificationRemovedResponse.fromJson(
      Map<String, dynamic>? map) {
    if (map == null) {
      return const AliyunPushNotificationRemovedResponse();
    }
    return AliyunPushNotificationRemovedResponse(
      messageId: map.stringValue('messageId'),
    );
  }

  ///
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['messageId'] = messageId;
    return data;
  }
}
