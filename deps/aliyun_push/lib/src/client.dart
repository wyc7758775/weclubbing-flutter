import 'dart:async';

import 'package:flutter/services.dart';

import 'messages.dart';
import 'enums.dart';
import 'method.dart';
import 'models/response.dart';
import 'tools/log.dart';

/// 阿里云推送
class AliyunPushClient {
  /// 原生消息通道
  static const MethodChannel _channel =
      MethodChannel('aliyun_push/client', JSONMethodCodec());

  /// 单例
  static AliyunPushClient? _singleton;

  /// 单例
  factory AliyunPushClient() {
    _singleton ??= AliyunPushClient._();
    return _singleton!;
  }

  /// 构造
  AliyunPushClient._() {
    Future<void> _handler(MethodCall methodCall) async {
      AliyunPushLog.v('AliyunPushClient result: ${methodCall.toString()}');
      final _arguments = (methodCall.arguments as Map<String, dynamic>?) ??
          <String, dynamic>{};
      if (AliyunPushMethod.onAliyunPushRegister == methodCall.method) {
        final _data = AliyunPushResponse<String>.fromJson(
            _arguments[AliyunPushMethod.onAliyunPushRegister]
                as Map<String, dynamic>?);
        _aliyunPushRegisterController.add(_data);
      } else if (AliyunPushMethod.onAliyunPushMessage == methodCall.method) {
        final _data = AliyunPushResponse<Map<String, dynamic>>.fromJson(
            _arguments[AliyunPushMethod.onAliyunPushMessage]
                as Map<String, dynamic>?);
        _aliyunPushMessageController.add(
          AliyunPushMessageResponse.fromJson(_data.response),
        );
      } else if (AliyunPushMethod.onAliyunPushNotification ==
          methodCall.method) {
        final _data = AliyunPushResponse<Map<String, dynamic>>.fromJson(
            _arguments[AliyunPushMethod.onAliyunPushNotification]
                as Map<String, dynamic>?);
        _aliyunPushNotificationController.add(
          AliyunPushNotificationResponse.fromJson(_data.response),
        );
      } else if (AliyunPushMethod.onAliyunPushNotificationOpened ==
          methodCall.method) {
        final _data = AliyunPushResponse<Map<String, dynamic>>.fromJson(
            _arguments[AliyunPushMethod.onAliyunPushNotificationOpened]
                as Map<String, dynamic>?);
        _aliyunPushNotificationOpenedController.add(
          AliyunPushNotificationOpenedResponse.fromJson(_data.response),
        );
      } else if (AliyunPushMethod.onAliyunPushNotificationRemoved ==
          methodCall.method) {
        final _data = AliyunPushResponse<Map<String, dynamic>>.fromJson(
            _arguments[AliyunPushMethod.onAliyunPushNotificationRemoved]
                as Map<String, dynamic>?);
        _aliyunPushNotificationRemovedController.add(
          AliyunPushNotificationRemovedResponse.fromJson(_data.response),
        );
      } else if (AliyunPushMethod.onAliyunPushNotificationClickedWithNoAction ==
          methodCall.method) {
        final _data = AliyunPushResponse<Map<String, dynamic>>.fromJson(
            _arguments[AliyunPushMethod
                    .onAliyunPushNotificationClickedWithNoAction]
                as Map<String, dynamic>?);
        _aliyunPushNotificationClickedWithNoActionController.add(
          AliyunPushNotificationClickedWithNoActionResponse.fromJson(
              _data.response),
        );
      } else if (AliyunPushMethod.onAliyunPushNotificationReceivedInApp ==
          methodCall.method) {
        final _data = AliyunPushResponse<Map<String, dynamic>>.fromJson(
            _arguments[AliyunPushMethod.onAliyunPushNotificationReceivedInApp]
                as Map<String, dynamic>?);
        _aliyunPushNotificationReceivedInAppController.add(
          AliyunPushNotificationReceivedInAppResponse.fromJson(_data.response),
        );
      }
    }

    _channel.setMethodCallHandler(_handler);
  }

  /// 注意可能被多次调用。
  /// Android SDK文档原话如下：
  /// 如果设备成功注册，将回调callback.onSuccess()方法。
  /// 但如果注册服务器连接失败，则调用callback.onFailed方法，并且自动进行重新注册，直到onSuccess为止。（重试规则会由网络切换等时间自动触发。）
  /// 请在网络通畅的情况下进行相关的初始化调试，如果网络不通，或者App信息配置错误，在onFailed方法中，会有相应的错误码返回，可参考错误处理
  Stream<AliyunPushResponse<String>> get aliyunPushRegisterStream =>
      _aliyunPushRegisterController.stream;
  final StreamController<AliyunPushResponse<String>>
      _aliyunPushRegisterController = StreamController.broadcast();

  /// 用于接收服务端推送的消息。
  /// 消息不会弹窗，而是回调该方法。
  Stream<AliyunPushMessageResponse> get aliyunPushMessageStream =>
      _aliyunPushMessageController.stream;
  final StreamController<AliyunPushMessageResponse>
      _aliyunPushMessageController = StreamController.broadcast();

  /// 客户端接收到通知后，回调该方法。
  /// 可获取到并处理通知相关的参数。
  Stream<AliyunPushNotificationResponse> get aliyunPushNotificationStream =>
      _aliyunPushNotificationController.stream;
  final StreamController<AliyunPushNotificationResponse>
      _aliyunPushNotificationController = StreamController.broadcast();

  /// 打开通知时会回调该方法，通知打开上报由SDK自动完成。
  Stream<AliyunPushNotificationOpenedResponse>
      get aliyunPushNotificationOpenedStream =>
          _aliyunPushNotificationOpenedController.stream;
  final StreamController<AliyunPushNotificationOpenedResponse>
      _aliyunPushNotificationOpenedController = StreamController.broadcast();

  /// 删除通知时回调该方法，通知删除上报由SDK自动完成。
  Stream<AliyunPushNotificationRemovedResponse>
      get aliyunPushNotificationRemovedStream =>
          _aliyunPushNotificationRemovedController.stream;
  final StreamController<AliyunPushNotificationRemovedResponse>
      _aliyunPushNotificationRemovedController = StreamController.broadcast();

  /// 打开无跳转逻辑(open=4)通知时回调该方法(v2.3.2及以上版本支持)
  /// 通知打开上报由SDK自动完成。
  Stream<AliyunPushNotificationClickedWithNoActionResponse>
      get aliyunPushNotificationClickedWithNoActionStream =>
          _aliyunPushNotificationClickedWithNoActionController.stream;
  final StreamController<AliyunPushNotificationClickedWithNoActionResponse>
      _aliyunPushNotificationClickedWithNoActionController =
      StreamController.broadcast();

  /// 当用户创建自定义通知样式，并且设置推送应用内到达不创建通知弹窗时调用该回调
  /// 且此时不调用onNotification回调(v2.3.3及以上版本支持)
  Stream<AliyunPushNotificationReceivedInAppResponse>
      get aliyunPushNotificationReceivedInAppStream =>
          _aliyunPushNotificationReceivedInAppController.stream;
  final StreamController<AliyunPushNotificationReceivedInAppResponse>
      _aliyunPushNotificationReceivedInAppController =
      StreamController.broadcast();

  /// 获取设备id
  /// [register]注册成功后调用
  ///
  /// 返回
  ///
  /// [deviceId] : [String] - 设备id
  ///
  Future<String?> get deviceId async {
    final _result = await _channel
        .invokeMethod<Map<String, dynamic>>(AliyunPushMethod.getDeviceId);
    AliyunPushLog.v('${AliyunPushMethod.getDeviceId} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.getDeviceId] as Map<String, dynamic>?);
    return _data.response;
  }

  /// 获取推送消息通道状态
  ///
  /// 返回
  ///
  /// [isChannelOpened] : [bool] - 推送消息通道状态结果
  ///
  Future<bool> get isChannelOpened async {
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunPushMethod.checkPushChannelStatus);
    AliyunPushLog.v(
        '${AliyunPushMethod.checkPushChannelStatus} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<bool>.fromJson(
        _result?[AliyunPushMethod.checkPushChannelStatus]
            as Map<String, dynamic>?);
    return _data.response ?? false;
  }

  /// 获取设备deviceToken，仅在ios下有效
  /// 返回获取APNs返回的deviceToken，调用registerDevice()接口后可获取。
  ///
  /// 返回
  ///
  /// [apnsDeviceToken] : [String] - 设备deviceToken
  ///
  Future<String?> get apnsDeviceToken async {
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunPushMethod.getApnsDeviceToken);
    AliyunPushLog.v('${AliyunPushMethod.getApnsDeviceToken} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.getApnsDeviceToken] as Map<String, dynamic>?);
    return _data.response;
  }

  /// 注册
  /// 通过监听[aliyunPushRegisterStream]获取注册结果
  ///
  /// 参数
  ///
  /// [appKey] : [String] - 键
  /// [appSecret] : [String] - 秘钥
  ///
  Future<AliyunPushResponse<String>> register({
    required String appKey,
    required String appSecret,
  }) async {
    final _req = {'appKey': appKey, 'appSecret': appSecret};
    AliyunPushLog.v('${AliyunPushMethod.register} req: $_req');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunPushMethod.register, _req);
    AliyunPushLog.v('${AliyunPushMethod.register} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.register] as Map<String, dynamic>?);
    return _data;
  }

  /// 打开日志
  ///
  /// 注意
  ///
  /// android可打开关闭
  /// ios只允许打开
  /// 建议发布版本不开启日志
  ///
  /// 参数
  ///
  /// [enable] : [bool] - 是否打开日志
  ///
  Future<AliyunPushResponse<String>> enableLog(bool enable) async {
    final _req = {'enable': enable};
    AliyunPushLog.v('${AliyunPushMethod.enableLog} req: $_req');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunPushMethod.enableLog, _req);
    AliyunPushLog.v('${AliyunPushMethod.enableLog} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.enableLog] as Map<String, dynamic>?);
    return _data;
  }

  /// 打开推送通道，只在android下有效
  ///
  /// 注意
  ///
  /// 推送默认就是打开状态，一般与关闭推送通道配套使用，只有关闭过才需要打开推送。
  /// 用于在程序运行时动态打开推送通道，全量推送场景下，打开推送通道需要24小时生效，其他场景实时生效。
  ///
  /// 返回
  ///
  /// [AliyunPushResponse<String>] - 打开推送通道结果
  ///
  Future<AliyunPushResponse<String>> turnOnPushChannel() async {
    final _result = await _channel
        .invokeMethod<Map<String, dynamic>>(AliyunPushMethod.turnOnPushChannel);
    AliyunPushLog.v('${AliyunPushMethod.turnOnPushChannel} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.turnOnPushChannel] as Map<String, dynamic>?);
    return _data;
  }

  /// 关闭推送通道，只在android下有效
  ///
  /// 注意
  ///
  /// 用于在程序运行时动态关闭推送通道，全量推送场景下，关闭推送通道需要24小时生效，其他场景实时生效。
  /// 关闭推送，注意此时并不是真正断开推送通道，而是告诉服务这个设备不接收推送了。
  /// 关闭之后，即使重新初始化SDK也不会打开推送，需要主动调用打开推送，才会重新接收推送。
  ///
  /// 返回
  ///
  /// [AliyunPushResponse<String>] - 关闭推送通道结果
  ///
  Future<AliyunPushResponse<String>> turnOffPushChannel() async {
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunPushMethod.turnOffPushChannel);
    AliyunPushLog.v('${AliyunPushMethod.turnOffPushChannel} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.turnOffPushChannel] as Map<String, dynamic>?);
    return _data;
  }

  /// 绑定账号
  /// 将应用内账号和推送通道相关联，可以实现按账号的定点消息推送。
  ///
  /// 注意
  ///
  /// 设备只能绑定一个账号，同一账号可以绑定到多个设备。
  /// 同一设备更换绑定账号时无需进行解绑，重新调用绑定账号接口即可生效。
  /// 若业务场景需要先解绑后再绑定，在解绑账号成功后进行绑定操作，以此保证执行的顺序性。
  /// 账号名长度最大支持64字节。
  ///
  /// 参数
  ///
  /// [account] : [String] 账号
  ///
  /// 返回
  ///
  /// [AliyunPushResponse<String>] - 绑定账号结果
  ///
  Future<AliyunPushResponse<String>> bindAccount(String account) async {
    final _req = {'account': account};
    AliyunPushLog.v('${AliyunPushMethod.bindAccount} req: $_req');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunPushMethod.bindAccount, _req);
    AliyunPushLog.v('${AliyunPushMethod.bindAccount} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.bindAccount] as Map<String, dynamic>?);
    return _data;
  }

  /// 解绑账号
  /// 将应用内账号和推送通道取消关联。
  ///
  /// 返回
  ///
  /// [AliyunPushResponse<String>] - 解绑账号结果
  ///
  Future<AliyunPushResponse<String>> unbindAccount() async {
    final _result = await _channel
        .invokeMethod<Map<String, dynamic>>(AliyunPushMethod.unbindAccount);
    AliyunPushLog.v('${AliyunPushMethod.unbindAccount} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.unbindAccount] as Map<String, dynamic>?);
    return _data;
  }

  /// 绑定标签
  /// 绑定标签到指定目标。
  ///
  /// 注意
  ///
  /// 支持向设备、账号和别名绑定标签，绑定类型有参数target指定。
  /// App最多支持定义1万个标签，单个标签支持的最大长度为129字符。
  /// 绑定标签在10分钟内生效。
  ///
  /// 参数
  ///
  /// [target] : [AliyunPushTarget] - 标签
  /// [tags] : [List] : [String] - 标签字符串数组
  /// [alias] : [alias] - 别名，仅当[target]=[AliyunPushTarget.ALIAS_TARGET]时生效
  ///
  /// 返回
  ///
  /// [AliyunPushResponse<String>] - 绑定标签结果
  ///
  Future<AliyunPushResponse<String>> bindTag({
    required AliyunPushTarget target,
    List<String> tags = const <String>[],
    String? alias,
  }) async {
    final _req = {'target': target.index + 1, 'tags': tags, 'alias': alias};
    AliyunPushLog.v('${AliyunPushMethod.bindTag} req: $_req');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunPushMethod.bindTag, _req);
    AliyunPushLog.v('${AliyunPushMethod.bindTag} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.bindTag] as Map<String, dynamic>?);
    return _data;
  }

  /// 解绑标签
  /// 解绑指定目标的标签。
  ///
  /// 注意
  ///
  /// 支持解绑设备、账号和别名的标签，解绑类型有参数target指定。
  /// 解绑标签只是解除设备和标签的绑定关系，不等同于删除标签，即该App下标签依然存在，系统当前不支持删除标签。
  /// 解绑标签在10分钟内生效。
  ///
  /// 返回
  ///
  /// [AliyunPushResponse<String>] - 解绑标签结果
  ///
  Future<AliyunPushResponse<String>> unbindTag({
    required AliyunPushTarget target,
    List<String> tags = const <String>[],
    String? alias,
  }) async {
    final _req = {'target': target.index + 1, 'tags': tags, 'alias': alias};
    AliyunPushLog.v('${AliyunPushMethod.unbindTag} req: $_req');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunPushMethod.unbindTag, _req);
    AliyunPushLog.v('${AliyunPushMethod.unbindTag} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.unbindTag] as Map<String, dynamic>?);
    return _data;
  }

  /// 查询标签
  /// 查询目标绑定标签，当前仅支持查询设备标签；
  /// 标签绑定成功且生效（10分钟内）后即可查询。
  ///
  /// 参数
  ///
  /// [target] : [AliyunPushTarget] - 标签
  ///
  /// 返回
  ///
  /// [AliyunPushResponse<String>] - 查询标签结果
  ///
  Future<AliyunPushResponse<String>> listTags(AliyunPushTarget target) async {
    final _req = {'target': target};
    AliyunPushLog.v('${AliyunPushMethod.listTags} req: $_req');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunPushMethod.listTags, _req);
    AliyunPushLog.v('${AliyunPushMethod.listTags} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.listTags] as Map<String, dynamic>?);
    return _data;
  }

  /// 添加别名
  /// 为设备添加别名。
  ///
  /// 注意
  ///
  /// 单个设备最多添加128个别名，同一个别名最多可被添加到128个设备。
  /// 别名支持的最大长度为128字节。
  ///
  /// 参数
  ///
  /// [alias] : [String] - 别名
  ///
  /// 返回
  ///
  /// [AliyunPushResponse<String>] - 添加别名结果
  ///
  Future<AliyunPushResponse<String>> addAlias(String alias) async {
    final _req = {'alias': alias};
    AliyunPushLog.v('${AliyunPushMethod.addAlias} req: $_req');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunPushMethod.addAlias, _req);
    AliyunPushLog.v('${AliyunPushMethod.addAlias} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.addAlias] as Map<String, dynamic>?);
    return _data;
  }

  /// 删除别名
  /// 删除设备别名。
  /// 支持删除指定别名和删除全部别名。
  ///
  /// 参数
  ///
  /// [alias] : [String] - 别名
  ///
  /// 返回
  ///
  /// [AliyunPushResponse<String>] - 删除别名结果
  ///
  Future<AliyunPushResponse<String>> removeAlias(String alias) async {
    final _req = {'alias': alias};
    AliyunPushLog.v('${AliyunPushMethod.removeAlias} req: $_req');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunPushMethod.removeAlias, _req);
    AliyunPushLog.v('${AliyunPushMethod.removeAlias} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.removeAlias] as Map<String, dynamic>?);
    return _data;
  }

  /// 查询别名
  /// 查询设备别名。
  ///
  /// 注意
  ///
  /// 查询结果可从回调onSuccess(response)的response中获取。
  ///
  /// 返回
  ///
  /// [AliyunPushResponse<String>] - 查询别名结果
  ///
  Future<AliyunPushResponse<String>> listAliases() async {
    final _result = await _channel
        .invokeMethod<Map<String, dynamic>>(AliyunPushMethod.listAliases);
    AliyunPushLog.v('${AliyunPushMethod.listAliases} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.listAliases] as Map<String, dynamic>?);
    return _data;
  }

  /// 设置通知声音，仅在android下有效
  /// 设置推送通知声音文件路径。注意android 8.0以上需要使用NotificationChannel配置声音。
  ///
  /// 注意
  ///
  /// 若不调用本接口，默认获取资源ID为R.raw.alicloud_notification_sound的资源文件。
  /// 若没有获取到指定声音文件，取设备设置的消息声音。
  ///
  /// 参数
  ///
  /// [filePath] : [String] - 别名
  ///
  /// 返回
  ///
  /// [AliyunPushResponse<String>] - 设置通知声音结果
  ///
  Future<AliyunPushResponse<String>> setNotificationSoundFilePath(
      String filePath) async {
    final _req = {'filePath': filePath};
    AliyunPushLog.v(
        '${AliyunPushMethod.setNotificationSoundFilePath} req: $_req');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunPushMethod.setNotificationSoundFilePath, _req);
    AliyunPushLog.v(
        '${AliyunPushMethod.setNotificationSoundFilePath} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.setNotificationSoundFilePath]
            as Map<String, dynamic>?);
    return _data;
  }

  /// 设置通知栏图标
  /// 设置推送通知栏图标资源Bitmap。
  ///
  /// 注意
  ///
  /// 若不调用本接口，默认获取id为R.drawable.alicloud_notification_largeicon的资源文件。
  /// 若没有获取到指定图标文件，取App启动图标。
  ///
  /// 接口定义
  ///
  /// void setNotificationLargeIcon(Bitmap icon);
  ///

  /// 设置状态栏图标
  /// 设置推送状态栏图标资源id。
  ///
  /// 注意
  /// 若不调用本接口，默认获取R.drawable.alicloud_notification_smallicon的资源文件。
  /// 若没有获取到指定资源文件id，取App启动图标。
  ///
  /// 接口定义
  ///
  /// void setNotificationSmallIcon(int iconId);
  ///

  /// 设置免打扰时段，仅在android下有效
  /// 设置免打扰时间段，过滤所有通知与消息。
  ///
  /// 注意
  ///
  /// 免打扰时段仅支持设置一次，多次调用以最后一次调用设置时段为准。
  /// SDK版本V2.3.5以下，设置免打扰时间段为00:00-00:00，可取消免打扰功能。
  /// 全天免打扰可以设置为“0:0-23:59”。
  /// 免打扰时段设置对小米辅助弹窗通知无效。
  ///
  /// 参数
  ///
  /// [startHour] : [int] - 免打扰的起始时间（小时），24小时制，取值范围：0-23。
  /// [starMinute] : [int] - 免打扰起始时间（分钟），取值范围：0-59。
  /// [endHour] : [int] - 免打扰的结束时间（小时），24小时制，取值范围：0-23。
  /// [endMinute] : [int] - 免打扰结束时间（分钟），取值范围：0-59。
  ///
  /// 返回
  ///
  /// [AliyunPushResponse<String>] - 设置免打扰时段结果
  ///
  Future<AliyunPushResponse<String>> setDoNotDisturb({
    required int startHour,
    required int starMinute,
    required int endHour,
    required int endMinute,
  }) async {
    final _req = {
      'startHour': startHour,
      'starMinute': starMinute,
      'endHour': endHour,
      'endMinute': endMinute,
    };
    AliyunPushLog.v('${AliyunPushMethod.setDoNotDisturb} req: $_req');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunPushMethod.setDoNotDisturb, _req);
    AliyunPushLog.v('${AliyunPushMethod.setDoNotDisturb} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.setDoNotDisturb] as Map<String, dynamic>?);
    return _data;
  }

  /// 关闭免打扰功能，仅在android下有效
  ///
  /// 注意
  ///
  /// 免打扰功能是默认关闭的。
  /// 没有对应的开发免打扰功能接口，调用设置免打扰功能时间段功能后自动打开免打扰功能。
  ///
  /// 返回
  ///
  /// [AliyunPushResponse<String>] - 关闭免打扰功能结果
  ///
  Future<AliyunPushResponse<String>> closeDoNotDisturbMode() async {
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunPushMethod.closeDoNotDisturbMode);
    AliyunPushLog.v(
        '${AliyunPushMethod.closeDoNotDisturbMode} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.closeDoNotDisturbMode]
            as Map<String, dynamic>?);
    return _data;
  }

  /// 删除所有通知，仅在android下有效
  /// 删除推送SDK创建的所有通知。厂商通道的通知无法控制删除。
  ///
  /// 注意
  ///
  /// 若需要实现精准删除特性通知，可在onNotification回调中获取通知id，自行删除。
  ///
  /// 返回
  ///
  /// [AliyunPushResponse<String>] - 删除所有通知结果
  ///
  Future<AliyunPushResponse<String>> clearNotifications() async {
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunPushMethod.clearNotifications);
    AliyunPushLog.v('${AliyunPushMethod.clearNotifications} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.clearNotifications] as Map<String, dynamic>?);
    return _data;
  }

  /// 绑定电话号码，仅在android下有效
  /// 将设备与电话号码绑定。
  ///
  /// 参数
  ///
  /// [phoneNumber] : [String] - 绑定电话号码
  ///
  /// 返回
  ///
  /// [AliyunPushResponse<String>] - 绑定电话号码结果
  ///
  Future<AliyunPushResponse<String>> bindPhoneNumber(String phoneNumber) async {
    final _req = {'phoneNumber': phoneNumber};
    AliyunPushLog.v('${AliyunPushMethod.bindPhoneNumber} req: $_req');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunPushMethod.bindPhoneNumber, _req);
    AliyunPushLog.v('${AliyunPushMethod.bindPhoneNumber} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.bindPhoneNumber] as Map<String, dynamic>?);
    return _data;
  }

  /// 解绑电话号码，仅在android下有效
  /// 解除当前设备与电话号码的绑定关系。
  ///
  /// 返回
  ///
  /// [AliyunPushResponse<String>] - 解绑电话号码结果
  ///
  Future<AliyunPushResponse<String>> unbindPhoneNumber() async {
    final _result = await _channel
        .invokeMethod<Map<String, dynamic>>(AliyunPushMethod.unbindPhoneNumber);
    AliyunPushLog.v('${AliyunPushMethod.unbindPhoneNumber} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.unbindPhoneNumber] as Map<String, dynamic>?);
    return _data;
  }

  /// 设置推送通知显示方式，仅在ios下有效
  ///
  /// 参数
  ///
  /// [sound] : [bool] - 声音
  /// [alert] : [bool] - 弹窗
  /// [badge] : [bool] - 角标
  ///
  Future<AliyunPushResponse<String>> configureNotificationPresentationOption({
    bool sound = true,
    bool alert = true,
    bool badge = true,
  }) async {
    final _req = {'sound': sound, 'alert': alert, 'badge': badge};
    AliyunPushLog.v(
        '${AliyunPushMethod.configureNotificationPresentationOption} req: $_req');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunPushMethod.configureNotificationPresentationOption, _req);
    AliyunPushLog.v(
        '${AliyunPushMethod.configureNotificationPresentationOption} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.configureNotificationPresentationOption]
            as Map<String, dynamic>?);
    return _data;
  }

  /// 打开小米推送，仅在android下有效
  ///
  /// 注意
  ///
  /// 辅助通道注册务必在Application中执行且放在推送SDK初始化代码之后，否则可能导致辅助通道注册失败。
  ///
  /// 参数
  ///
  /// [appID] : [String] - 应用id
  /// [appKey] : [String] - 应用签名
  ///
  Future<AliyunPushResponse<String>> registerMiPush({
    required String appID,
    required String appKey,
  }) async {
    final _req = {'appID': appID, 'appKey': appKey};
    AliyunPushLog.v('${AliyunPushMethod.registerMiPush} req: $_req');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunPushMethod.registerMiPush, _req);
    AliyunPushLog.v('${AliyunPushMethod.registerMiPush} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.registerMiPush] as Map<String, dynamic>?);
    return _data;
  }

  /// 打开华为推送，仅在android下有效
  ///
  /// 注意
  ///
  /// 辅助通道注册务必在Application中执行且放在推送SDK初始化代码之后，否则可能导致辅助通道注册失败。
  /// 添加 <meta-data android:name="com.huawei.hms.client.appid" android:value="appid=xxxxxx" />
  ///
  Future<AliyunPushResponse<String>> registerHuaWeiPush() async {
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunPushMethod.registerHuaWeiPush);
    AliyunPushLog.v('${AliyunPushMethod.registerHuaWeiPush} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.registerHuaWeiPush] as Map<String, dynamic>?);
    return _data;
  }

  /// 打开vivo推送，仅在android下有效
  ///
  /// 注意
  ///
  /// 辅助通道注册务必在Application中执行且放在推送SDK初始化代码之后，否则可能导致辅助通道注册失败。
  /// 添加 <meta-data android:name="com.vivo.push.api_key" android:value="请填写vivo平台上注册应用的appKey" />
  /// 添加 <meta-data android:name="com.vivo.push.app_id" android:value="请填写vivo平台上注册应用的appID" />
  ///
  Future<AliyunPushResponse<String>> registerVivoPush() async {
    final _result = await _channel
        .invokeMethod<Map<String, dynamic>>(AliyunPushMethod.registerVivoPush);
    AliyunPushLog.v('${AliyunPushMethod.registerVivoPush} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.registerVivoPush] as Map<String, dynamic>?);
    return _data;
  }

  /// 打开oppo推送，仅在android下有效
  ///
  /// 注意
  ///
  /// 辅助通道注册务必在Application中执行且放在推送SDK初始化代码之后，否则可能导致辅助通道注册失败。
  ///
  /// 参数
  ///
  /// [appID] : [String] - 应用id
  /// [appKey] : [String] - 应用签名
  ///
  Future<AliyunPushResponse<String>> registerOppoPush({
    required String appID,
    required String appKey,
  }) async {
    final _req = {'appID': appID, 'appKey': appKey};
    AliyunPushLog.v('${AliyunPushMethod.registerOppoPush} req: $_req');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunPushMethod.registerOppoPush, _req);
    AliyunPushLog.v('${AliyunPushMethod.registerOppoPush} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.registerOppoPush] as Map<String, dynamic>?);
    return _data;
  }

  /// 打开魅族推送，仅在android下有效
  ///
  /// 注意
  ///
  /// 辅助通道注册务必在Application中执行且放在推送SDK初始化代码之后，否则可能导致辅助通道注册失败。
  ///
  /// 参数
  ///
  /// [appID] : [String] - 应用id
  /// [appKey] : [String] - 应用签名
  ///
  Future<AliyunPushResponse<String>> registerMeiZuPush({
    required String appID,
    required String appKey,
  }) async {
    final _req = {'appID': appID, 'appKey': appKey};
    AliyunPushLog.v('${AliyunPushMethod.registerMeiZuPush} req: $_req');
    final _result = await _channel.invokeMethod<Map<String, dynamic>>(
        AliyunPushMethod.registerMeiZuPush, _req);
    AliyunPushLog.v('${AliyunPushMethod.registerMeiZuPush} result: $_result');
    AliyunPushResponse.hasErrorFromResult(_result);
    final _data = AliyunPushResponse<String>.fromJson(
        _result?[AliyunPushMethod.registerMeiZuPush] as Map<String, dynamic>?);
    return _data;
  }

  /// 销毁
  void dispose() {
    _aliyunPushRegisterController.close();
    _aliyunPushMessageController.close();
    _aliyunPushNotificationController.close();
    _aliyunPushNotificationRemovedController.close();
    _aliyunPushNotificationClickedWithNoActionController.close();
    _aliyunPushNotificationReceivedInAppController.close();
  }
}
