part of 'loader.dart';

/// 数据加载组件状态
///                                    -> offline(判断网络状态) -
/// initState(初始化) -> loading(加载中) -> error(出错)          -> done(结束)
///     |                              -> empty(空数据)        -
///     |                                         |
///     -----------<------重新加载--------<--------|
///
enum DSLoaderState {
  /// 1、初始化
  initState,

  /// 2、加载中
  loading,

  /// 3、离线 -> 刷新 -> 1
  offline,

  /// 3、出错 -> 刷新 -> 1
  error,

  /// 3、空 -> 刷新 -> 1
  empty,

  /// 4、结束
  done,
}

/// 数据加载组件状态事件
class DSLoaderEvent {
  /// 构造
  const DSLoaderEvent({
    required this.state,
    this.message,
  });

  /// 初始化事件
  const DSLoaderEvent.initState({
    this.message,
  }) : state = DSLoaderState.initState;

  /// 加载中事件
  const DSLoaderEvent.loading({
    this.message,
  }) : state = DSLoaderState.loading;

  /// 离线事件
  const DSLoaderEvent.offline({
    this.message,
  }) : state = DSLoaderState.offline;

  /// 出错事件
  const DSLoaderEvent.error({
    this.message,
  }) : state = DSLoaderState.error;

  /// 空事件
  const DSLoaderEvent.empty({
    this.message,
  }) : state = DSLoaderState.empty;

  /// 结束事件
  const DSLoaderEvent.done({
    this.message,
  }) : state = DSLoaderState.done;

  /// 状态
  final DSLoaderState state;

  /// 提示
  final String? message;

  @override
  String toString() {
    return 'DSLoaderEvent: state($state) message($message)';
  }
}
