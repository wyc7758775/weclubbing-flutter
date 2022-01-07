import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:collection/collection.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_socket/models/socket_push_base_model.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_socket/models/socket_push_to_group_model.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_socket/models/socket_push_to_user_model.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_socket/utils/mixin.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_socket/utils/types.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// 装填回调函数类型
typedef WBSocketStatusListenerCallback = void Function(WBSocketStatus status);

/// 推送消息回调函数类型
typedef WBSocketMessageListenerCallback = void Function(
  WBSocketPushBaseModel old,
  WBSocketPushBaseModel next,
  Map<String, dynamic>? json,
);

/// 推送消息回调函数类型，返回 [bool] 表示是否需要回复服务端已收到sid&st
typedef WBSocketMessageListenerCallbackForServer = bool Function(
  WBSocketPushBaseModel old,
  WBSocketPushBaseModel next,
  Map<String, dynamic>? json,
);

/// 长连接控制器(tcp)
class WBSocketController extends GetxController with WBSocketUtilMixin {
  /// 构造
  WBSocketController();

  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 连接超时时间，5s
  final _timeoutDuration = const Duration(seconds: 5);

  /// 心跳间隔时间，10s一次
  final _pingInterval = const Duration(seconds: 10);

  /// 重连间隔时间 5s
  final _reconnectDuration = const Duration(seconds: 5);

  /// ping 任务定时器
  Timer? _timer;

  /// 是否开启日志
  bool get _enableLog => true;

  /// 连接实例
  Socket? _socket;

  /// 是否已连接
  bool _isConnectSocket = false;

  /// 是否需要重新连接
  bool _shouldReconnectSocket = false;

  /// 是否重连中
  bool _isReconnectingSocket = false;

  /// 是否已登录
  bool _isSign = false;

  /// 是否已开启连接
  bool get _hasSocket => _socket != null;

  /// 是否有权限
  bool get _hasAuth =>
      _signController.isSignIn && _signController.userId != null;

  /// 是否已开启连接且有权限
  bool get _hasSocketAndAuth => _hasSocket && _hasAuth;

  /// 是否已开启连接且有权限且已连接
  bool get _hasSocketAndAuthAndConnect => _hasSocketAndAuth && _isConnectSocket;

  /// 是否已开启连接且有权限且已连接且已登录
  bool get _hasSocketAndAuthAndConnectAndSign =>
      _hasSocketAndAuthAndConnect && _isSign;

  /// 客户端推送事件
  final _pushEventsOfTypeFromClient = <WBSocketPushBaseModel>[].obs;

  /// 服务器推送返回事件
  final _pushEventsOfTypeFromServer = <WBSocketPushBaseModel>[].obs;

  /// 消息推送监听事件
  final _messageListeners = <WBSocketMessageSubscription>[];

  /// 连接状态事件
  final _statusListeners = <WBSocketStatusSubscription>[];

  /// 连接状态
  WBSocketStatus get status => _status.value;
  final _status = WBSocketStatus.none.obs;

  Worker? _statusWorker;

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 销毁
  @override
  void onClose() {
    super.onClose();
    stop();
  }

  /// 初始化
  Future<void> init() async {
    /// 初始化时，发布环境默认开启socket，调试环境默认不开启需手动开启
    if (kReleaseMode) {
      start();
      _signController.signInNotifier.addListener(start);
    }
  }

  /// 启动、登录监听
  void start() {
    _statusWorker ??= ever<WBSocketStatus>(_status, (value) {
      _debugPrint('socket status: $value ${_statusListeners.length}');
      for (final e in _statusListeners) {
        e.listener(value);
      }
    });

    final _isSignIn = _signController.signInNotifier.value;
    if (_isSignIn) {
      _shouldReconnectSocket = true;
      connectSocket();
    } else {
      _shouldReconnectSocket = false;
      disconnectSocket();
    }
  }

  /// 关闭
  void stop() {
    _shouldReconnectSocket = false;
    disconnectSocket();
    _pushEventsOfTypeFromServer.clear();
    _messageListeners.clear();
    _status(WBSocketStatus.none);
    _statusWorker?.call();
    _statusWorker = null;
    _statusListeners.clear();
  }

  /// 开启心跳任务
  Future<void> startPingTask() async {
    stopPingTask();
    _timer = Timer.periodic(_pingInterval, (_) {
      ping();
    });
  }

  /// 停止心跳任务
  Future<void> stopPingTask() async {
    _timer?.cancel();
    _timer = null;
  }

  /// 连接
  Future<void> connectSocket() async {
    if (!_hasSocket && _hasAuth) {
      _debugPrint('socket connect');
      try {
        _status(WBSocketStatus.connecting);
        _socket = await Socket.connect(
          socketConnectUrl,
          socketConnectPort,
          timeout: _timeoutDuration,
        );
        _status(WBSocketStatus.connected);
        _isConnectSocket = true;
        _socket!.listen(
          _handleSocketEvent,
          onError: _handleSocketError,
          onDone: _handleSocketDone,
        );
        _status(WBSocketStatus.notSign);
        _status(WBSocketStatus.signIn);
        signIn();
        startPingTask();
        return;
      } catch (error, stackTrace) {
        Logger().error(
          'socket connect error',
          error: error,
          stackTrace: stackTrace,
        );
        _handleSocketError(error, stackTrace);
      }
    }
  }

  /// 处理远端数据
  void _handleSocketEvent(dynamic message) {
    _debugPrint('socket listen: $message');
    if (message != null && message is List<int> && message.isNotEmpty) {
      // 心跳回执
      if (isPing(message)) {
        _debugPrint('socket ping done: ${parseData(message)}');
      }
      // 推送回执
      if (isPush(message)) {
        final _json = parseData(message);
        _debugPrint('socket push done: $_json');
        // && _json['type'] != null && _json['type'] is int
        if (_json != null) {
          _handleSocketPushEventOfType(
            _json,
            (_json['type'] ?? _json['typeCode'] ?? _json['typemsg']) as int?,
          );
        }
      }
      // 登录回执
      if (isSignIn(message)) {
        _debugPrint('socket signIn done: ${parseData(message)}');
        _status(WBSocketStatus.signed);
        _isSign = true;
      }
    }
  }

  /// 处理远端数据
  void _handleSocketPushEventOfType(Map<String, dynamic> data, int? type) {
    _debugPrint('socket listen: data($data) type($type)');
    late WBSocketPushBaseModel _next;
    switch (type) {
      case 3:
        // [SocketPushType.toUser]
        _next = WBSocketPushToUserModel.fromJson(data);
        break;
      case 1:
        // [SocketPushType.toGroupNoneResponse]
        _next = WBSocketPushToGroupModel.fromJson(data);
        break;
      case 4:
        // [SocketPushType.toGroupNeedResponse]
        _next = WBSocketPushToGroupModel.fromJson(data);
        break;
      default:
        _next = WBSocketPushBaseModel.fromJson(data);
        break;
    }
    _debugPrint('socket listen next model: ${_next.toJson()}');
    // 存在cid&ct，代表客户端发送数据后，服务端回执
    if (_next.cid != null && _next.ct != null) {
      // 查询客户端缓存
      final _old = _pushEventsOfTypeFromClient
          .lastWhereOrNull((e) => e.cid == _next.cid && e.ct == _next.ct);
      _debugPrint('socket listen old model: ${_old?.toJson()}');
      if (_old != null) {
        // 同步监听回调
        _pushEventsOfTypeFromServer.add(_next);
      }
    }
    // 存在sid&st，代表服务端派发
    if (_next.sid != null && _next.st != null) {
      // 是否需要发送回执
      bool _shouldReply = false;
      // 异步监听回调
      for (final e in _messageListeners) {
        if (e.type == _next.type) {
          final __shouldReply = e.listener(_next, _next, data);
          if (__shouldReply) {
            _shouldReply = __shouldReply;
          }
        }
      }
      // 若存在_sid,_st，需原路推送_sid,_st
      if (_shouldReply) {
        _debugPrint('socket replay');
        push(_next, reply: true);
      }
    }
  }

  /// 出错重连
  void _handleSocketError(Object error, StackTrace stackTrace) {
    Logger().error(
      'socket error',
      error: error,
      stackTrace: stackTrace,
    );
    _status(WBSocketStatus.none);
    _isConnectSocket = false;
    reconnectSocket();
  }

  /// 中断重连
  void _handleSocketDone() {
    _debugPrint('socket done');
    _status(WBSocketStatus.none);
    _isConnectSocket = false;
    reconnectSocket();
  }

  /// 重连
  Future<void> reconnectSocket() async {
    if (_shouldReconnectSocket && !_isReconnectingSocket) {
      _debugPrint('socket prepare reconnect');
      disconnectSocket();
      _isReconnectingSocket = true;
      Future<void>.delayed(_reconnectDuration).then((_) async {
        _debugPrint('socket reconnect');
        await connectSocket();
        _isReconnectingSocket = false;
      });
    }
  }

  /// 断开
  Future<void> disconnectSocket() async {
    if (_hasSocket) {
      _debugPrint('socket disconnect');
      _status(WBSocketStatus.none);
      _socket!.close();
      _socket = null;
      stopPingTask();
    }
  }

  /// 登录
  Future<bool> signIn() async {
    if (_hasSocketAndAuthAndConnect) {
      final _data = <String, dynamic>{
        "ver": "1.1",
        "platform": Platform.operatingSystem.toLowerCase(),
        "userId": _signController.userId
      };
      _debugPrint('socket signIn: $_data');
      try {
        final _bytes = packageData(signInCode, data: _data);
        if (_bytes != null) {
          _socket!.add(_bytes);
          return true;
        }
      } catch (error, stackTrace) {
        Logger().error(
          'socket signIn error',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
    return false;
  }

  /// 心跳
  Future<bool> ping() async {
    if (_hasSocketAndAuthAndConnectAndSign) {
      _debugPrint('socket ping');
      try {
        _socket!.add(pingBytes);
        return true;
      } catch (error, stackTrace) {
        Logger().error(
          'socket ping error',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
    return false;
  }

  /// 推送
  Future<bool> push(
    WBSocketPushBaseModel data, {
    bool reply = false,
  }) async {
    _debugPrint('socket push no auth',
        enable: !_hasSocketAndAuthAndConnectAndSign);
    if (_hasSocketAndAuthAndConnectAndSign) {
      final _data = reply ? data.toReply() : data.toJson();
      _debugPrint('socket push data: $_data');
      Worker? _worker;
      try {
        final _bytes = packageData(pushCode, data: _data);
        if (_bytes != null) {
          _pushEventsOfTypeFromClient.add(data);
          // 判断包含cid&ct开启同步
          if (!reply && data.cid != null && data.ct != null) {
            // 同步
            final _completer = Completer<bool>();
            // 清除
            void _remove() {
              // 销毁
              _worker?.dispose();
              _worker = null;
              // 删除
              _pushEventsOfTypeFromClient
                  .removeWhere((e) => e.cid == data.cid && e.ct == data.ct);
              _pushEventsOfTypeFromServer
                  .removeWhere((e) => e.cid == data.cid && e.ct == data.ct);
            }

            // 监听
            _worker = ever<List<WBSocketPushBaseModel>>(
                _pushEventsOfTypeFromServer, (list) {
              // 判断是否为当前push
              if (list.indexWhere(
                      (e) => e.cid == data.cid && e.ct == data.ct) >=
                  0) {
                // 清除
                _remove();
                // 返回
                _completer.complete(true);
              }
            });
            // 发送
            _socket!.add(_bytes);
            // 设置超时时间，等待返回
            return _completer.future.timeout(_timeoutDuration, onTimeout: () {
              // 清除
              _remove();
              return false;
            });
          }
          _socket!.add(_bytes);
        }
      } catch (error, stackTrace) {
        Logger().error(
          'socket push error',
          error: error,
          stackTrace: stackTrace,
        );
      }
    }
    return false;
  }

  /// 推送给用户
  Future<bool> pushToUser(WBSocketPushToUserModel model) async {
    return push(model);
  }

  /// 推送给群组
  /// [forceNeedResponse] 强制需要响应
  Future<bool> pushToGroupWithModel(
    WBSocketPushToGroupModel model, {
    bool forceNeedResponse = true,
  }) async {
    if (model.type == WBSocketPushType.setGroup ||
        model.type == WBSocketPushType.toGroupNeedResponse ||
        model.type == WBSocketPushType.toGroupNoneResponse) {
      if (forceNeedResponse) {
        model.type = WBSocketPushType.toGroupNeedResponse;
      }
      await Future<void>.delayed(const Duration(milliseconds: 250));
      return push(model);
    }
    return false;
  }

  /// 推送给群组
  /// [forceNeedResponse] 强制需要响应
  Future<bool> pushToGroupWithData(
    String groupId, {
    Map<String, dynamic>? data,
    WBSocketPushType type = WBSocketPushType.toGroupNeedResponse,
    bool forceNeedResponse = true,
  }) async {
    try {
      String? _json;
      if (data != null) {
        _json = json.encode(data);
      }
      return pushToGroupWithModel(
        WBSocketPushToGroupModel(
          groupId: groupId,
          type: type,
          text: _json,
        ),
        forceNeedResponse: forceNeedResponse,
      );
    } catch (error, stackTrace) {
      Logger().error(
        'socket pushToGroupWithData error',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return false;
  }

  /// 加入群组
  Future<bool> joinGroup(
    String groupId, {
    Map<String, dynamic>? data,
  }) async {
    final _success = await pushToGroupWithData(
      groupId,
      type: WBSocketPushType.setGroup,
      forceNeedResponse: false,
    );
    if (!_success) {
      return _success;
    }
    return pushToGroupWithData(groupId);
  }

  /// 推送文件给群组
  /// [forceNeedResponse] 强制需要响应
  Future<bool> pushFileToGroup(
    String groupId, {
    Map<String, dynamic>? data,
  }) async {
    if (data != null) {
      data['type'] = WBSocketMsgPushType.liveFile;
      data['typeCode'] = WBSocketMsgPushType.liveFile;
    }
    return pushToGroupWithData(groupId, data: data);
  }

  /// 推送商品给群组
  /// [forceNeedResponse] 强制需要响应
  Future<bool> pushProductToGroup(
    String groupId, {
    Map<String, dynamic>? data,
  }) async {
    if (data != null) {
      data['type'] = WBSocketMsgPushType.liveProduct;
      data['typeCode'] = WBSocketMsgPushType.liveProduct;
    }
    return pushToGroupWithData(groupId, data: data);
  }

  /// 推送红包给群组
  /// [forceNeedResponse] 强制需要响应
  Future<bool> pushGiftToGroup(
    String groupId, {
    Map<String, dynamic>? data,
  }) async {
    if (data != null) {
      data['type'] = WBSocketMsgPushType.liveGift;
      data['typeCode'] = WBSocketMsgPushType.liveGift;
    }
    return pushToGroupWithData(groupId, data: data);
  }

  /// 添加监听
  WBSocketMessageSubscription on(WBSocketPushType type,
      WBSocketMessageListenerCallbackForServer listener) {
    WBSocketMessageSubscription? _subscription = _messageListeners
        .lastWhereOrNull((e) => e.type == type && e.listener == listener);
    if (_subscription == null) {
      void _worker() {
        _messageListeners.removeWhere((e) => e.listener == listener);
      }

      _subscription = WBSocketMessageSubscription(
        type: type,
        worker: _worker,
        listener: listener,
      );
      _messageListeners.add(_subscription);
      return _subscription;
    }
    return _subscription;
  }

  /// 添加个人监听
  WBSocketMessageSubscription onUser(
      WBSocketMessageListenerCallbackForServer listener) {
    return on(WBSocketPushType.toUser, listener);
  }

  /// 添加群组监听
  WBSocketMessageSubscription onGroup(
      WBSocketMessageListenerCallbackForServer listener) {
    final _workers = <WBSocketMessageSubscription>[];
    _workers.add(
      on(
        WBSocketPushType.toGroupNoneResponse,
        listener,
      ),
    );
    _workers.add(
      on(
        WBSocketPushType.toGroupNeedResponse,
        listener,
      ),
    );
    return WBSocketMessageSubscription(
      type: WBSocketPushType.toGroupNeedResponse,
      worker: () {
        for (final e in _workers) {
          e.cancel();
        }
      },
      listener: listener,
    );
  }

  /// 添加群组文件监听
  WBSocketMessageSubscription onFileFromGroup(
      WBSocketMessageListenerCallback listener) {
    final _workers = <WBSocketMessageSubscription>[];
    bool _listener(
      WBSocketPushBaseModel old,
      WBSocketPushBaseModel next,
      Map<String, dynamic>? json,
    ) {
      if (next.textData != null &&
          (next.textData!['type'] ?? next.textData!['typeCode']).toString() ==
              WBSocketMsgPushType.liveFile) {
        listener(old, next, json);
        return true;
      }
      return false;
    }

    _workers.add(
      on(
        WBSocketPushType.toGroupNoneResponse,
        _listener,
      ),
    );
    _workers.add(
      on(
        WBSocketPushType.toGroupNeedResponse,
        _listener,
      ),
    );
    return WBSocketMessageSubscription(
      type: WBSocketPushType.toGroupNeedResponse,
      worker: () {
        for (final e in _workers) {
          e.cancel();
        }
      },
      listener: _listener,
    );
  }

  /// 添加群组商品监听
  WBSocketMessageSubscription onProductFromGroup(
      WBSocketMessageListenerCallback listener) {
    final _workers = <WBSocketMessageSubscription>[];
    bool _listener(
      WBSocketPushBaseModel old,
      WBSocketPushBaseModel next,
      Map<String, dynamic>? json,
    ) {
      if (next.textData != null &&
          (next.textData!['type'] ?? next.textData!['typeCode']).toString() ==
              WBSocketMsgPushType.liveProduct) {
        listener(old, next, json);
        return true;
      }
      return false;
    }

    _workers.add(
      on(
        WBSocketPushType.toGroupNoneResponse,
        _listener,
      ),
    );
    _workers.add(
      on(
        WBSocketPushType.toGroupNeedResponse,
        _listener,
      ),
    );
    return WBSocketMessageSubscription(
      type: WBSocketPushType.toGroupNeedResponse,
      worker: () {
        for (final e in _workers) {
          e.cancel();
        }
      },
      listener: _listener,
    );
  }

  /// 添加群组红包监听
  WBSocketMessageSubscription onGiftFromGroup(
      WBSocketMessageListenerCallback listener) {
    final _workers = <WBSocketMessageSubscription>[];
    bool _listener(
      WBSocketPushBaseModel old,
      WBSocketPushBaseModel next,
      Map<String, dynamic>? jsonMap,
    ) {
      if (next.textData != null &&
          (next.textData!['type'] ?? next.textData!['typeCode']).toString() ==
              WBSocketMsgPushType.liveGift) {
        listener(old, next, jsonMap);
        return true;
      }
      return false;
    }

    _workers.add(
      on(
        WBSocketPushType.toGroupNoneResponse,
        _listener,
      ),
    );
    _workers.add(
      on(
        WBSocketPushType.toGroupNeedResponse,
        _listener,
      ),
    );
    return WBSocketMessageSubscription(
      type: WBSocketPushType.toGroupNeedResponse,
      worker: () {
        for (final e in _workers) {
          e.cancel();
        }
      },
      listener: _listener,
    );
  }

  /// 连接状态监听
  WBSocketStatusSubscription onStatus(WBSocketStatusListenerCallback listener) {
    WBSocketStatusSubscription? _subscription =
        _statusListeners.lastWhereOrNull((e) => e.listener == listener);
    if (_subscription == null) {
      void _worker() {
        _statusListeners.removeWhere((e) => e.listener == listener);
      }

      _subscription = WBSocketStatusSubscription(
        worker: _worker,
        listener: listener,
      );
      _statusListeners.add(_subscription);
      return _subscription;
    }
    return _subscription;
  }

  /// 打印
  void _debugPrint(String p, {bool enable = true}) {
    if (_enableLog && enable) {
      debugPrint(p);
    }
  }
}

/// 状态监听订阅器
class WBSocketStatusSubscription {
  /// 构造
  WBSocketStatusSubscription({
    required this.worker,
    required this.listener,
  });

  /// 调度
  final VoidCallback worker;

  /// 监听
  WBSocketStatusListenerCallback listener;

  /// 是否已取消
  bool get isCancel => _isCancel;
  bool _isCancel = false;

  /// 取消订阅
  void cancel() {
    if (_isCancel) {
      return;
    }
    _isCancel = true;
    worker();
  }
}

/// 推送消息监听订阅器
class WBSocketMessageSubscription {
  /// 构造
  WBSocketMessageSubscription({
    required this.type,
    required this.worker,
    required this.listener,
  });

  /// 类型
  final WBSocketPushType type;

  /// 调度
  final VoidCallback worker;

  /// 监听
  WBSocketMessageListenerCallbackForServer listener;

  /// 是否已取消
  bool get isCancel => _isCancel;
  bool _isCancel = false;

  /// 取消订阅
  void cancel() {
    if (_isCancel) {
      return;
    }
    _isCancel = true;
    worker();
  }
}
