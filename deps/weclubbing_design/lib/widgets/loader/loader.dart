import 'dart:async';
import 'dart:math';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import '../image/image.dart';
import '../loading/loading.dart';
import '../refresher/refresher.dart';

part 'common.dart';
part 'loader_controller.dart';
part 'sliver_widget.dart';
part 'widget.dart';

/// 默认刷新头部
final _defaultHeader = DSRefresherClassicalHeader(
  refreshText: '下拉刷新',
  refreshReadyText: '释放立即刷新',
  refreshingText: '刷新中...',
  refreshedText: '刷新完成',
  refreshFailedText: '刷新失败',
  noMoreText: '没有更多了',
  infoText: '最近更新 %T',
);

/// 默认加载尾部
final _defaultFooter = DSRefresherClassicalFooter(
  loadText: '上拉加载',
  loadReadyText: '释放立即加载',
  loadingText: '加载中...',
  loadedText: '加载完成',
  loadFailedText: '加载失败',
  noMoreText: '没有更多了',
  infoText: '最近更新 %T',
);

/// 网络状态监听器
final _connectivity = Connectivity();

/// 数据加载组件
class DSLoader extends StatefulWidget {
  /// 上下文
  static _InheritedDSLoader? of(BuildContext context) =>
      _InheritedDSLoader.of(context);

  /// 数据加载组件
  ///
  /// 最小化使用方式
  /// ```dart
  /// DSLoader(
  ///   request: _request,
  ///   builder: _builder,
  /// );
  /// ```
  ///
  const DSLoader({
    Key? key,
    this.controller,
    this.request,
    this.initialEvent,
    this.enableCheckConnect = true,
    this.autoRequestWhenReconnect = true,
    this.loadingWidget,
    this.offlineWidget,
    this.errorWidget,
    this.emptyWidget,
    this.backgroundColor,
    this.textStyle,
    this.reloadTextStyle,
    required this.builder,
    // this.eventBuilder,
  })  :
        // assert(builder != null || eventBuilder != null),
        withRefresherBuilder = null,
        isRefresher = false,
        enableControlFinishRefresh = false,
        enableControlFinishLoad = false,
        refreshController = null,
        scrollController = null,
        physics = null,
        onRefresh = null,
        onLoad = null,
        taskIndependence = false,
        refresherHeader = null,
        headerIndex = 0,
        refresherFooter = null,
        firstRefresh = true,
        firstRefreshWidget = null,
        topBouncing = true,
        bottomBouncing = true,
        canRefreshWhenNotDone = true,
        super(key: key);

  /// 数据加载组件 + 刷新 [DSRefresher]
  ///
  /// 最小化使用方式
  /// ```dart
  /// DSLoader.withRefresher(
  ///   request: _request,
  ///   builder: _builder,
  /// );
  /// ```
  ///
  const DSLoader.withRefresher({
    Key? key,
    this.controller,
    this.request,
    this.initialEvent,
    this.enableCheckConnect = true,
    this.autoRequestWhenReconnect = true,
    this.loadingWidget,
    this.offlineWidget,
    this.errorWidget,
    this.emptyWidget,
    this.backgroundColor,
    this.textStyle,
    this.reloadTextStyle,
    this.builder,
    // this.eventBuilder,

    /// [DSRefresher]
    this.withRefresherBuilder,
    this.isRefresher = true,
    this.enableControlFinishRefresh = false,
    this.enableControlFinishLoad = false,
    this.refreshController,
    this.scrollController,
    this.physics,
    this.onRefresh,
    this.onLoad,
    this.taskIndependence = false,
    this.refresherHeader,
    this.headerIndex = 0,
    this.refresherFooter,
    this.firstRefresh = true,
    this.firstRefreshWidget,
    this.topBouncing = true,
    this.bottomBouncing = true,
    this.canRefreshWhenNotDone = true,
  })  :
        // assert(builder != null || eventBuilder != null),
        assert(builder != null || withRefresherBuilder != null),
        super(key: key);

  /// 控制器
  final DSLoaderController? controller;

  /// 请求
  final Future<DSLoaderEvent> Function()? request;

  /// 初始事件
  final DSLoaderEvent? initialEvent;

  /// 是否检查网络
  final bool enableCheckConnect;

  /// 网络恢复时，自动请求
  final bool autoRequestWhenReconnect;

  /// 加载组件
  final Widget? loadingWidget;

  /// 离线组件
  final Widget? offlineWidget;

  /// 错误组件
  final Widget? errorWidget;

  /// 空组件
  final Widget? emptyWidget;

  /// 背景颜色
  final Color? backgroundColor;

  /// 文字样式
  final TextStyle? textStyle;

  /// 重新加载文字样式
  final TextStyle? reloadTextStyle;

  /// 成功构建器，即[DSLoaderEvent.done]时构建
  final WidgetBuilder? builder;

  /// 成功构建器，即[DSLoaderEvent.done]时构建
  final DSRefresherChildBuilder? withRefresherBuilder;

  /// 事件构建器，即自定义[DSLoaderEvent]构建
  // final Widget Function(BuildContext context, DSLoaderEvent event)?
  //     eventBuilder;

  /// [DSRefresher]
  final bool isRefresher;

  /// 是否开启控制结束刷新
  final bool enableControlFinishRefresh;

  /// 是否开启控制结束加载
  final bool enableControlFinishLoad;

  /// 刷新控制器 [DSRefresherController] 可不传，直接使用 [listController]
  final DSRefresherController? refreshController;

  /// 滚动控制器 [ScrollController] 可不传，直接使用 [listController]
  final ScrollController? scrollController;

  /// 滚动动作 [ScrollPhysics]
  final ScrollPhysics? physics;

  /// [DSRefresher.onRefresh] 刷新回调(null为不开启刷新)
  final DSRefresherOnRefreshCallback? onRefresh;

  /// [DSRefresher.onLoad] 加载回调(null为不开启加载)
  final DSRefresherOnLoadCallback? onLoad;

  /// [DSRefresher.taskIndependence]
  final bool taskIndependence;

  /// 刷新头部
  final DSRefresherHeader? refresherHeader;

  /// [DSRefresher.headerIndex]
  final int headerIndex;

  /// 加载尾部
  final DSRefresherFooter? refresherFooter;

  /// 首次进入刷新 [DSRefresher.firstRefresh]
  final bool firstRefresh;

  /// [DSRefresher.firstRefreshWidget]
  final Widget? firstRefreshWidget;

  /// [DSRefresher.emptyWidget]
  // final Widget? emptyWidget;

  /// [DSRefresher.topBouncing]
  final bool topBouncing;

  /// [DSRefresher.bottomBouncing]
  final bool bottomBouncing;

  /// 是否支持未完成时下拉刷新
  final bool canRefreshWhenNotDone;

  @override
  _DSLoaderState createState() => _DSLoaderState();
}

class _DSLoaderState extends State<DSLoader> {
  DSLoaderController? _controller;

  ConnectivityResult _connectivityResult = ConnectivityResult.none;

  StreamSubscription<ConnectivityResult>? _connectivitySubscription;

  bool _isInitState = false;
  bool _isRefreshing = false;
  bool _isFirstRefreshed = false;

  bool get _isConnectivity => _connectivityResult != ConnectivityResult.none;

  late DSLoaderEvent _lastEvent;

  void _setLastEvent(DSLoaderEvent value) {
    _lastEvent = value;
    _controller?.lastEvent = _lastEvent;
  }

  @override
  void initState() {
    super.initState();
    _setLastEvent(widget.enableCheckConnect
        ? (widget.initialEvent ?? const DSLoaderEvent.initState())
        : const DSLoaderEvent.done());
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      _initState();
    });
  }

  @override
  void didUpdateWidget(DSLoader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      _dispose();
      _connectivityResult = ConnectivityResult.none;
      _reset();
    }
  }

  @override
  void dispose() {
    super.dispose();
    _dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _InheritedDSLoader(
      parent: widget,
      state: this,
      child: StreamBuilder<DSLoaderEvent>(
        stream: _controller?.streamEvent,
        initialData: _lastEvent,
        builder: (context, snapshot) {
          _setLastEvent(snapshot.data!);
          // if (widget.eventBuilder != null) {
          //   return widget.eventBuilder!(
          //     context,
          //     snapshot.hasData ? snapshot.data! : const DSLoaderEvent.error(),
          //   );
          // }
          final _data = _lastEvent;
          Widget _widget = const SizedBox.shrink();
          bool _done = false;
          switch (_data.state) {
            case DSLoaderState.initState:
            case DSLoaderState.loading:
              if (_isInitState) {
                _reset();
              }
              _widget = widget.loadingWidget ?? const DSLoaderWidget.loading();
              break;
            case DSLoaderState.offline:
              _widget = widget.offlineWidget ?? const DSLoaderWidget.offline();
              break;
            case DSLoaderState.error:
              _widget = widget.errorWidget ??
                  DSLoaderWidget.error(text: _data.message);
              break;
            case DSLoaderState.empty:
              _widget = widget.emptyWidget ?? const DSLoaderWidget.empty();
              break;
            case DSLoaderState.done:
              _done = true;
              if (widget.builder != null) {
                _widget = widget.builder!(context);
              }
              break;
          }
          if (widget.isRefresher) {
            if (_done) {
              if (widget.withRefresherBuilder != null) {
                return DSRefresher.builder(
                  controller: widget.refreshController,
                  scrollController: widget.scrollController,
                  physics: widget.physics,
                  enableControlFinishRefresh: widget.enableControlFinishRefresh,
                  enableControlFinishLoad: widget.enableControlFinishLoad,
                  taskIndependence: widget.taskIndependence,
                  header: widget.refresherHeader ?? _defaultHeader,
                  footer: widget.refresherFooter ?? _defaultFooter,
                  firstRefresh: false,
                  topBouncing: widget.topBouncing,
                  bottomBouncing: widget.bottomBouncing,
                  onRefresh: widget.onRefresh,
                  onLoad: widget.onLoad,
                  builder: widget.withRefresherBuilder,
                );
              } else {
                return DSRefresher(
                  controller: widget.refreshController,
                  scrollController: widget.scrollController,
                  physics: widget.physics,
                  taskIndependence: widget.taskIndependence,
                  header: widget.refresherHeader ?? _defaultHeader,
                  headerIndex: widget.headerIndex,
                  footer: widget.refresherFooter ?? _defaultFooter,
                  firstRefresh: false,
                  firstRefreshWidget: null,
                  emptyWidget: null,
                  topBouncing: widget.topBouncing,
                  bottomBouncing: widget.bottomBouncing,
                  onRefresh: widget.onRefresh,
                  onLoad: widget.onLoad,
                  child: _widget,
                );
              }
            }
            return DSRefresher.custom(
              controller: widget.refreshController,
              // scrollController: widget.scrollController,
              physics: widget.physics,
              taskIndependence: widget.taskIndependence,
              header: widget.canRefreshWhenNotDone
                  ? (widget.refresherHeader ?? _defaultHeader)
                  : null,
              headerIndex: widget.headerIndex,
              footer: widget.refresherFooter ?? _defaultFooter,
              firstRefresh: false,
              firstRefreshWidget: null,
              emptyWidget: null,
              topBouncing: widget.canRefreshWhenNotDone,
              bottomBouncing: false,
              onRefresh: widget.canRefreshWhenNotDone ? _refresh : null,
              onLoad: null,
              slivers: [
                DSLoaderSliverFillRemaining(child: _widget),
              ],
            );
          }
          return _widget;
        },
      ),
    );
  }

  Future<void> _initState() async {
    if (_isInitState || !mounted) {
      return;
    }
    _controller ??= widget.controller ?? DSLoaderController();
    if (widget.enableCheckConnect && _lastEvent != const DSLoaderEvent.done()) {
      await _controller?.loading();
      setState(() {});
      ConnectivityResult? _result;
      try {
        _result = await _connectivity.checkConnectivity();
      } catch (e) {
        debugPrint('checkConnectivity error: $e');
      }
      _connectivityResult = _result ?? ConnectivityResult.none;
      if (!_isConnectivity) {
        await _controller?.offline();
      } else {
        await _request();
      }
      _connectivitySubscription ??=
          _connectivity.onConnectivityChanged.listen((result) async {
        // 离线时，重新联网自动加载
        final _shouldReset = widget.autoRequestWhenReconnect &&
            !_isConnectivity &&
            _isInitState &&
            _lastEvent.state == DSLoaderState.offline;
        _connectivityResult = result;
        if (_shouldReset) {
          _reset();
        }
      });
    } else {
      await _request();
    }
    _isInitState = true;
  }

  Future<void> _request() async {
    if ((!widget.firstRefresh && !_isFirstRefreshed) ||
        (widget.request == null && widget.controller == null)) {
      _isFirstRefreshed = true;
      await _controller?.done();
      return;
    }
    DSLoaderEvent? _event;
    try {
      _event = await widget.request!();
    } catch (_) {}
    if (_event == null) {
      _controller?.setEvent(event: const DSLoaderEvent.error(message: '请求错误'));
      return;
    }
    if (widget.isRefresher && _isRefreshing) {
      Future<void>.delayed(const Duration(milliseconds: 1250)).then((_) {
        _controller?.setEvent(event: _event!);
      });
    } else {
      await _controller?.setEvent(event: _event);
    }
  }

  Future<void> _refresh() async {
    if (_isRefreshing) {
      return;
    }
    _isRefreshing = true;
    await _reset();
    _isRefreshing = false;
  }

  Future<void> _reset() async {
    _setLastEvent(const DSLoaderEvent.initState());
    _isInitState = false;
    await _initState();
  }

  void _dispose() {
    if (widget.controller == null) {
      _controller?.dispose();
      _controller = null;
    }
    _connectivitySubscription?.cancel();
    _connectivitySubscription = null;
  }
}

/// 作用域
class _InheritedDSLoader extends InheritedWidget {
  /// 构造
  const _InheritedDSLoader({
    Key? key,
    required this.parent,
    required this.state,
    required Widget child,
  }) : super(key: key, child: child);

  /// 父节点
  final DSLoader parent;

  /// state
  final _DSLoaderState state;

  /// 上下文
  static _InheritedDSLoader? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<_InheritedDSLoader>();
  }

  @override
  bool updateShouldNotify(_InheritedDSLoader oldWidget) {
    return parent != oldWidget.parent && state != oldWidget.state;
  }
}
