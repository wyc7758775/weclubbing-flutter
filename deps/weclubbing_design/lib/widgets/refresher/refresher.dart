// ignore_for_file: avoid_setters_without_getters

import 'package:flutter/gestures.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

import 'behavior/scroll_behavior.dart';
import 'footer/footer.dart';
import 'footer/load_indicator.dart';
import 'header/header.dart';
import 'header/refresh_indicator.dart';
import 'listener/scroll_notification_listener.dart';
import 'physics/scroll_physics.dart';
import 'widget/empty_widget.dart';

export 'footer/footer.dart';
export 'footer/load_indicator.dart';
export 'header/header.dart';
export 'header/refresh_indicator.dart';
export 'listener/scroll_notification_interceptor.dart';
export 'widget/empty_widget.dart';

/// 子组件构造器
typedef DSRefresherChildBuilder = Widget Function(BuildContext context,
    ScrollPhysics physics, Widget? header, Widget? footer);

/// 下拉刷新, 上拉加载组件
class DSRefresher extends StatefulWidget {
  /// 控制器
  final DSRefresherController? controller;

  /// 滚动动作
  final ScrollPhysics? physics;

  /// 刷新回调(null为不开启刷新)
  final DSRefresherOnRefreshCallback? onRefresh;

  /// 加载回调(null为不开启加载)
  final DSRefresherOnLoadCallback? onLoad;

  /// 是否开启控制结束刷新
  final bool enableControlFinishRefresh;

  /// 是否开启控制结束加载
  final bool enableControlFinishLoad;

  /// 任务独立(刷新和加载状态独立)
  final bool taskIndependence;

  /// Header
  final DSRefresherHeader? header;

  ///
  final int headerIndex;

  /// Footer
  final DSRefresherFooter? footer;

  /// 子组件构造器
  final DSRefresherChildBuilder? builder;

  /// 子组件
  final Widget? child;

  /// 首次刷新
  final bool firstRefresh;

  /// 首次刷新组件
  /// 不设置时使用header
  final Widget? firstRefreshWidget;

  /// 空视图
  /// 当不为null时,只会显示空视图
  /// 保留[headerIndex]以上的内容
  final Widget? emptyWidget;

  /// 顶部回弹(Header的overScroll属性优先，且onRefresh和header都为null时生效)
  final bool topBouncing;

  /// 底部回弹(Footer的overScroll属性优先，且onLoad和footer都为null时生效)
  final bool bottomBouncing;

  /// CustomListView Key
  final Key? listKey;

  /// 滚动行为
  final ScrollBehavior? behavior;

  /// Slivers集合
  final List<Widget>? slivers;

  /// 列表方向
  final Axis scrollDirection;

  /// 反向
  final bool reverse;

  ///
  final ScrollController? scrollController;

  ///
  final bool? primary;

  ///
  final bool shrinkWrap;

  ///
  final Key? center;

  ///
  final double anchor;

  ///
  final double? cacheExtent;

  ///
  final int? semanticChildCount;

  ///
  final DragStartBehavior dragStartBehavior;

  /// 全局默认Header
  static DSRefresherHeader _defaultHeader = DSRefresherClassicalHeader();

  ///
  static set defaultHeader(DSRefresherHeader header) {
    _defaultHeader = header;
  }

  /// 全局默认Footer
  static DSRefresherFooter _defaultFooter = DSRefresherClassicalFooter();

  ///
  static set defaultFooter(DSRefresherFooter footer) {
    _defaultFooter = footer;
  }

  /// 触发时超过距离
  static double callOverExtent = 30.0;

  /// 默认构造器
  /// 将child转换为CustomScrollView可用的slivers
  const DSRefresher({
    Key? key,
    this.controller,
    this.physics,
    this.onRefresh,
    this.onLoad,
    this.enableControlFinishRefresh = false,
    this.enableControlFinishLoad = false,
    this.taskIndependence = false,
    this.scrollController,
    this.header,
    this.footer,
    this.firstRefresh = false,
    this.firstRefreshWidget,
    this.headerIndex = 0,
    this.emptyWidget,
    this.topBouncing = true,
    this.bottomBouncing = true,
    this.behavior = const EmptyOverScrollScrollBehavior(),
    required this.child,
  })  : scrollDirection = Axis.vertical,
        reverse = false,
        builder = null,
        primary = null,
        shrinkWrap = false,
        center = null,
        anchor = 0.0,
        cacheExtent = null,
        slivers = null,
        semanticChildCount = null,
        dragStartBehavior = DragStartBehavior.start,
        listKey = null,
        super(key: key);

  /// custom构造器(推荐)
  /// 直接使用CustomScrollView可用的slivers
  const DSRefresher.custom({
    Key? key,
    this.listKey,
    this.controller,
    this.physics,
    this.onRefresh,
    this.onLoad,
    this.enableControlFinishRefresh = false,
    this.enableControlFinishLoad = false,
    this.taskIndependence = false,
    this.header,
    this.headerIndex = 0,
    this.footer,
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.scrollController,
    this.primary,
    this.shrinkWrap = false,
    this.center,
    this.anchor = 0.0,
    this.cacheExtent,
    this.semanticChildCount,
    this.dragStartBehavior = DragStartBehavior.start,
    this.firstRefresh = false,
    this.firstRefreshWidget,
    this.emptyWidget,
    this.topBouncing = true,
    this.bottomBouncing = true,
    this.behavior = const EmptyOverScrollScrollBehavior(),
    required this.slivers,
  })  : builder = null,
        child = null,
        super(key: key);

  /// 自定义构造器
  /// 用法灵活,但需将physics、header和footer放入列表中
  const DSRefresher.builder({
    Key? key,
    this.controller,
    this.physics,
    this.onRefresh,
    this.onLoad,
    this.enableControlFinishRefresh = false,
    this.enableControlFinishLoad = false,
    this.taskIndependence = false,
    this.scrollController,
    this.header,
    this.footer,
    this.firstRefresh = false,
    this.topBouncing = true,
    this.bottomBouncing = true,
    this.behavior = const EmptyOverScrollScrollBehavior(),
    required this.builder,
  })  : scrollDirection = Axis.vertical,
        reverse = false,
        child = null,
        primary = null,
        shrinkWrap = false,
        center = null,
        anchor = 0.0,
        cacheExtent = null,
        slivers = null,
        semanticChildCount = null,
        dragStartBehavior = DragStartBehavior.start,
        headerIndex = 0,
        firstRefreshWidget = null,
        emptyWidget = null,
        listKey = null,
        super(key: key);

  @override
  DSRefresherState createState() {
    return DSRefresherState();
  }
}

///
class DSRefresherState extends State<DSRefresher> {
  // Physics
  late ScrollPhysics _physics;

  // Header
  DSRefresherHeader get _header {
    if (_enableFirstRefresh && widget.firstRefreshWidget != null) {
      return _firstRefreshHeader!;
    }
    return widget.header ?? DSRefresher._defaultHeader;
  }

  // 是否开启首次刷新
  bool _enableFirstRefresh = false;

  /// 首次刷新组件
  late DSRefresherHeader? _firstRefreshHeader;

  // Footer
  DSRefresherFooter get _footer => widget.footer ?? DSRefresher._defaultFooter;

  // 子组件的ScrollController
  ScrollController? _childScrollController;

  // ScrollController
  ScrollController? get _scrollerController {
    return widget.scrollController ??
        _childScrollController ??
        PrimaryScrollController.of(context)!;
  }

  // 滚动焦点状态
  late ValueNotifier<bool> _focusNotifier;

  // 任务状态
  late ValueNotifier<DSRefresherTaskState> _taskNotifier;

  // 触发刷新状态
  late ValueNotifier<bool> _callRefreshNotifier;

  // 触发加载状态
  late ValueNotifier<bool> _callLoadNotifier;

  // 回弹设置
  late ValueNotifier<DSRefresherBouncingSettings> _bouncingNotifier;

  // 列表未占满时多余长度
  late ValueNotifier<double> _extraExtentNotifier;

  // 初始化
  @override
  void initState() {
    super.initState();
    _focusNotifier = ValueNotifier<bool>(false);
    _taskNotifier = ValueNotifier(DSRefresherTaskState());
    _callRefreshNotifier = ValueNotifier<bool>(false);
    _callLoadNotifier = ValueNotifier<bool>(false);
    _bouncingNotifier = ValueNotifier<DSRefresherBouncingSettings>(
        DSRefresherBouncingSettings());
    _extraExtentNotifier = ValueNotifier<double>(0.0);
    _taskNotifier.addListener(() {
      // 监听首次刷新是否结束
      if (_enableFirstRefresh && !_taskNotifier.value.refreshing) {
        _scrollerController?.jumpTo(0.0);
        setState(() {
          _enableFirstRefresh = false;
        });
      }
    });
    // 判断是否开启首次刷新
    _enableFirstRefresh = widget.firstRefresh && widget.onRefresh != null;
    if (_enableFirstRefresh) {
      if (widget.firstRefreshWidget != null) {
        _firstRefreshHeader =
            DSRefresherFirstRefreshHeader(widget.firstRefreshWidget!);
      }
      SchedulerBinding.instance!.addPostFrameCallback((Duration timestamp) {
        callRefresh();
      });
    }
    _bindController();
    _createPhysics();
  }

  @override
  void didUpdateWidget(DSRefresher oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      _bindController();
    }
    if (oldWidget.onRefresh != widget.onRefresh ||
        oldWidget.onLoad != widget.onLoad ||
        oldWidget.topBouncing != widget.topBouncing ||
        oldWidget.bottomBouncing != widget.bottomBouncing ||
        oldWidget.header != widget.header ||
        oldWidget.footer != widget.footer) {
      _createPhysics();
    }
  }

  /// 销毁
  @override
  void dispose() {
    _focusNotifier.dispose();
    _taskNotifier.dispose();
    _callRefreshNotifier.dispose();
    _callLoadNotifier.dispose();
    _bouncingNotifier.dispose();
    _extraExtentNotifier.dispose();
    super.dispose();
  }

  // 绑定Controller
  void _bindController() {
    // 绑定控制器
    widget.controller?.easyRefreshState = this;
  }

  // 生成滚动物理形式
  void _createPhysics() {
    _bouncingNotifier.value = DSRefresherBouncingSettings(
      top: widget.onRefresh == null
          ? (widget.header == null
              ? widget.topBouncing
              : (widget.header!.overScroll ||
                  !widget.header!.enableInfiniteRefresh))
          : (_header.overScroll || !_header.enableInfiniteRefresh),
      bottom: widget.onLoad == null
          ? (widget.footer == null
              ? widget.bottomBouncing
              : (widget.footer!.overScroll ||
                  !widget.footer!.enableInfiniteLoad))
          : (_footer.overScroll || !_footer.enableInfiniteLoad),
    );
    _physics = widget.physics ??
        DSRefresherPhysics(
          taskNotifier: _taskNotifier,
          bouncingNotifier: _bouncingNotifier,
          extraExtentNotifier: _extraExtentNotifier,
        );
  }

  /// 触发刷新
  void callRefresh({Duration duration = const Duration(milliseconds: 400)}) {
    assert(duration.inMilliseconds > 100,
        "duration must be greater than 100 milliseconds");
    if (_scrollerController == null ||
        // ignore: invalid_use_of_protected_member
        _scrollerController!.positions.isEmpty ||
        _taskNotifier.value.refreshing) return;
    _callRefreshNotifier.value = true;
    _scrollerController!
        .animateTo(-0.0001,
            duration: Duration(milliseconds: duration.inMilliseconds - 100),
            curve: Curves.linear)
        .whenComplete(() {
      _scrollerController!.animateTo(
          -(_header.triggerDistance + DSRefresher.callOverExtent),
          duration: const Duration(milliseconds: 100),
          curve: Curves.linear);
    });
  }

  /// 触发加载
  void callLoad({Duration duration = const Duration(milliseconds: 400)}) {
    assert(duration.inMilliseconds > 100,
        "duration must be greater than 100 milliseconds");
    if (_scrollerController == null ||
        // ignore: invalid_use_of_protected_member
        _scrollerController!.positions.isEmpty ||
        _taskNotifier.value.loading) return;
    // ignore: invalid_use_of_protected_member
    final ScrollPosition position = _scrollerController!.positions.length > 1
        // ignore: invalid_use_of_protected_member
        ? _scrollerController!.positions.elementAt(0)
        : _scrollerController!.position;
    _callLoadNotifier.value = true;
    _scrollerController!
        .animateTo(position.maxScrollExtent,
            duration: Duration(milliseconds: duration.inMilliseconds - 100),
            curve: Curves.linear)
        .whenComplete(() {
      _scrollerController!.animateTo(
          position.maxScrollExtent +
              _footer.triggerDistance +
              DSRefresher.callOverExtent,
          duration: const Duration(milliseconds: 100),
          curve: Curves.linear);
    });
  }

  @override
  Widget build(BuildContext context) {
    // 构建Header和Footer
    final header = widget.onRefresh == null
        ? null
        : _header.builder(context, widget, _focusNotifier, _taskNotifier,
            _callRefreshNotifier);
    final footer = widget.onLoad == null
        ? null
        : _footer.builder(context, widget, _focusNotifier, _taskNotifier,
            _callLoadNotifier, _extraExtentNotifier);
    // 生成slivers
    List<Widget>? slivers;
    if (widget.builder == null) {
      if (widget.slivers != null) {
        slivers = List.from(
          widget.slivers!,
          growable: true,
        );
      } else if (widget.child != null) {
        slivers = _buildSliversByChild();
      }
      // 判断是否有空视图(自定义首次刷新视图不用添加，避免视图层叠)
      if (widget.emptyWidget != null &&
          slivers != null &&
          !(_enableFirstRefresh && widget.firstRefreshWidget != null)) {
        slivers = slivers.sublist(0, widget.headerIndex);
        // 添加空元素避免异常
        slivers.add(SliverList(
          delegate: SliverChildListDelegate([const SizedBox()]),
        ));
        slivers.add(DSRefresherEmptyWidget(
          child: widget.emptyWidget!,
        ));
      }
      // 插入Header和Footer
      if (header != null && slivers != null) {
        slivers.insert(widget.headerIndex, header);
      }
      if (footer != null && slivers != null) {
        slivers.add(footer);
      }
    }
    // 构建列表组件
    Widget listBody;
    if (widget.builder != null) {
      listBody = widget.builder!(context, _physics, header, footer);
    } else if (widget.slivers != null) {
      listBody = CustomScrollView(
        key: widget.listKey,
        physics: _physics,
        slivers: slivers!,
        scrollDirection: widget.scrollDirection,
        reverse: widget.reverse,
        controller: widget.scrollController,
        primary: widget.primary,
        shrinkWrap: widget.shrinkWrap,
        center: widget.center,
        anchor: widget.anchor,
        cacheExtent: widget.cacheExtent,
        semanticChildCount: widget.semanticChildCount,
        dragStartBehavior: widget.dragStartBehavior,
      );
    } else if (widget.child != null) {
      listBody = _buildListBodyByChild(slivers!, header, footer);
    } else {
      listBody = Container();
    }
    return DSRefresherScrollNotificationListener(
      onNotification: (notification) {
        return false;
      },
      onFocus: (focus) {
        _focusNotifier.value = focus;
      },
      child: ScrollConfiguration(
        behavior: widget.behavior ?? ScrollConfiguration.of(context),
        child: listBody,
      ),
    );
  }

  // 将child转换为CustomScrollView可用的slivers
  List<Widget>? _buildSliversByChild() {
    final Widget? child = widget.child;
    List<Widget>? slivers;
    if (child == null) return slivers;
    if (child is ScrollView) {
      if (child is BoxScrollView) {
        // ignore: invalid_use_of_protected_member
        final Widget sliver = child.buildChildLayout(context);
        if (child.padding != null) {
          slivers = [SliverPadding(sliver: sliver, padding: child.padding!)];
        } else {
          slivers = [sliver];
        }
      } else {
        // ignore: invalid_use_of_protected_member
        slivers = List.from(child.buildSlivers(context), growable: true);
      }
    } else if (child is SingleChildScrollView) {
      if (child.child != null) {
        slivers = [
          SliverPadding(
            sliver: SliverList(
              delegate: SliverChildListDelegate([child.child!]),
            ),
            padding: child.padding ?? EdgeInsets.zero,
          )
        ];
      } else {
        slivers = [];
      }
    } else if (child is! Scrollable) {
      slivers = [
        SliverToBoxAdapter(
          child: child,
        )
      ];
    }
    return slivers;
  }

  // 通过child构建列表组件
  Widget _buildListBodyByChild(
      List<Widget> slivers, Widget? header, Widget? footer) {
    final Widget child = widget.child!;
    if (child is ScrollView) {
      _childScrollController = child.controller;
      return CustomScrollView(
        physics: _physics,
        controller: child.controller ?? widget.scrollController,
        cacheExtent: child.cacheExtent,
        key: child.key,
        scrollDirection: child.scrollDirection,
        semanticChildCount: child.semanticChildCount,
        slivers: slivers,
        dragStartBehavior: child.dragStartBehavior,
        reverse: child.reverse,
      );
    } else if (child is SingleChildScrollView) {
      _childScrollController = child.controller;
      return CustomScrollView(
        physics: _physics,
        controller: child.controller ?? widget.scrollController,
        scrollDirection: child.scrollDirection,
        slivers: slivers,
        dragStartBehavior: child.dragStartBehavior,
        reverse: child.reverse,
      );
    } else if (child is Scrollable) {
      _childScrollController = child.controller;
      return Scrollable(
        physics: _physics,
        controller: child.controller ?? widget.scrollController,
        axisDirection: child.axisDirection,
        semanticChildCount: child.semanticChildCount,
        dragStartBehavior: child.dragStartBehavior,
        viewportBuilder: (context, position) {
          final Viewport viewport =
              child.viewportBuilder(context, position) as Viewport;
          // 判断是否有空视图
          if (widget.emptyWidget != null) {
            if (viewport.children.length > (widget.headerIndex) + 1) {
              viewport.children.removeRange(
                  widget.headerIndex, viewport.children.length - 1);
            }
            // 添加空元素避免异常
            viewport.children.add(SliverList(
              delegate: SliverChildListDelegate([const SizedBox()]),
            ));
            viewport.children.add(DSRefresherEmptyWidget(
              child: widget.emptyWidget!,
            ));
          }
          if (header != null) {
            viewport.children.insert(widget.headerIndex, header);
          }
          if (footer != null) {
            viewport.children.add(footer);
          }
          return viewport;
        },
      );
    } else {
      return CustomScrollView(
        physics: _physics,
        controller: widget.scrollController,
        slivers: slivers,
      );
    }
  }
}

/// 任务状态
class DSRefresherTaskState {
  ///
  bool refreshing;

  ///
  bool loading;

  ///
  bool refreshNoMore;

  ///
  bool loadNoMore;

  ///
  DSRefresherTaskState({
    this.refreshing = false,
    this.loading = false,
    this.refreshNoMore = false,
    this.loadNoMore = false,
  });

  ///
  DSRefresherTaskState copy(
      {bool? refreshing,
      bool? loading,
      bool? refreshNoMore,
      bool? loadNoMore}) {
    return DSRefresherTaskState(
      refreshing: refreshing ?? this.refreshing,
      loading: loading ?? this.loading,
      refreshNoMore: refreshNoMore ?? this.refreshNoMore,
      loadNoMore: loadNoMore ?? this.loadNoMore,
    );
  }
}

/// EasyRefresh控制器
class DSRefresherController {
  /// 触发刷新
  void callRefresh({Duration duration = const Duration(milliseconds: 300)}) {
    _easyRefreshState?.callRefresh(duration: duration);
  }

  /// 触发加载
  void callLoad({Duration duration = const Duration(milliseconds: 300)}) {
    _easyRefreshState?.callLoad(duration: duration);
  }

  /// 完成刷新
  DSRefresherFinishRefresh? finishRefreshCallBack;

  ///
  void finishRefresh({
    bool success = true,
    bool noMore = false,
  }) {
    if (finishRefreshCallBack != null) {
      finishRefreshCallBack!(success: success, noMore: noMore);
    }
  }

  /// 完成加载
  FinishLoad? finishLoadCallBack;

  ///
  void finishLoad({
    bool success = true,
    bool noMore = false,
  }) {
    if (finishLoadCallBack != null) {
      finishLoadCallBack!(success: success, noMore: noMore);
    }
  }

  /// 恢复刷新状态(用于没有更多后)
  VoidCallback? resetRefreshStateCallBack;

  ///
  void resetRefreshState() {
    if (resetRefreshStateCallBack != null) {
      resetRefreshStateCallBack!();
    }
  }

  /// 恢复加载状态(用于没有更多后)
  VoidCallback? resetLoadStateCallBack;

  ///
  void resetLoadState() {
    if (resetLoadStateCallBack != null) {
      resetLoadStateCallBack!();
    }
  }

  /// 绑定状态
  set easyRefreshState(DSRefresherState state) {
    _easyRefreshState = state;
  }

  /// 状态
  DSRefresherState? _easyRefreshState;

  ///
  void destroy() {
    _easyRefreshState = null;
    finishRefreshCallBack = null;
    finishLoadCallBack = null;
    resetLoadStateCallBack = null;
    resetRefreshStateCallBack = null;
  }
}
