part of 'loader.dart';

/// 数据加载控制器
class DSLoaderController with Diagnosticable {
  /// 构造
  DSLoaderController() {
    initState();
  }

  /// 事件流控制器
  final StreamController<DSLoaderEvent> streamController =
      StreamController<DSLoaderEvent>();

  /// 事件流
  Stream<DSLoaderEvent> get streamEvent => streamController.stream;

  /// 最后一次事件
  DSLoaderEvent lastEvent = const DSLoaderEvent.initState();

  /// 是否初始化
  bool get isInitState => lastEvent.state == DSLoaderState.initState;

  /// 是否加载中
  bool get isLoading => lastEvent.state == DSLoaderState.loading;

  /// 是否离线
  bool get isOffline => lastEvent.state == DSLoaderState.offline;

  /// 是否出错
  bool get isError => lastEvent.state == DSLoaderState.error;

  /// 是否空
  bool get isEmpty => lastEvent.state == DSLoaderState.empty;

  /// 是否结束
  bool get isDone => lastEvent.state == DSLoaderState.done;

  /// 初始化事件
  Future<DSLoaderEvent> initState({String? message}) async {
    return setState(state: DSLoaderState.initState, message: message);
  }

  /// 加载中事件
  Future<DSLoaderEvent> loading({String? message}) async {
    return setState(state: DSLoaderState.loading, message: message);
  }

  /// 离线事件
  Future<DSLoaderEvent> offline({String? message}) async {
    return setState(state: DSLoaderState.offline, message: message);
  }

  /// 出错事件
  Future<DSLoaderEvent> error({String? message}) async {
    return setState(state: DSLoaderState.error, message: message);
  }

  /// 空事件
  Future<DSLoaderEvent> empty({String? message}) async {
    return setState(state: DSLoaderState.empty, message: message);
  }

  /// 结束事件
  Future<DSLoaderEvent> done({String? message}) async {
    return setState(state: DSLoaderState.done, message: message);
  }

  /// 设置状态
  Future<DSLoaderEvent> setState({
    required DSLoaderState state,
    String? message,
  }) async {
    final _event = DSLoaderEvent(state: state, message: message);
    streamController.add(_event);
    return _event;
  }

  /// 设置事件
  Future<DSLoaderEvent> setEvent({
    required DSLoaderEvent event,
  }) async {
    streamController.add(event);
    return event;
  }

  /// 销毁
  void dispose() {
    streamController.close();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is DSLoaderController &&
        other.streamController == streamController &&
        other.streamEvent == streamEvent;
  }

  @override
  int get hashCode {
    return hashValues(
      streamController,
      streamEvent,
    );
  }
}
