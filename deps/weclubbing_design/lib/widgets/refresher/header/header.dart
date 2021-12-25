// ignore_for_file: avoid_positional_boolean_parameters

import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import '../refresher.dart';

/// Header
abstract class DSRefresherHeader {
  /// Header容器高度
  final double extent;

  /// 触发刷新高度
  final double triggerDistance;

  /// 是否浮动
  final bool float;

  /// 完成延时
  final Duration? completeDuration;

  /// 是否开启无限刷新
  final bool enableInfiniteRefresh;

  /// 开启震动反馈
  final bool enableHapticFeedback;

  /// 越界滚动(enableInfiniteRefresh为true生效)
  final bool overScroll;

  ///
  DSRefresherHeader({
    this.extent = 60.0,
    this.triggerDistance = 70.0,
    this.float = false,
    this.completeDuration,
    this.enableInfiniteRefresh = false,
    this.enableHapticFeedback = false,
    this.overScroll = true,
  });

  /// 构造器
  Widget builder(
      BuildContext context,
      DSRefresher easyRefresh,
      ValueNotifier<bool> focusNotifier,
      ValueNotifier<DSRefresherTaskState> taskNotifier,
      ValueNotifier<bool> callRefreshNotifier) {
    return DSRefresherSliverRefreshControl(
      refreshIndicatorExtent: extent,
      refreshTriggerPullDistance: triggerDistance,
      builder: contentBuilder,
      completeDuration: completeDuration,
      onRefresh: easyRefresh.onRefresh,
      focusNotifier: focusNotifier,
      taskNotifier: taskNotifier,
      callRefreshNotifier: callRefreshNotifier,
      taskIndependence: easyRefresh.taskIndependence,
      enableControlFinishRefresh: easyRefresh.enableControlFinishRefresh,
      enableInfiniteRefresh: enableInfiniteRefresh && !float,
      enableHapticFeedback: enableHapticFeedback,
      headerFloat: float,
      bindRefreshIndicator: (finishRefresh, resetRefreshState) {
        if (easyRefresh.controller != null) {
          easyRefresh.controller!.finishRefreshCallBack = finishRefresh;
          easyRefresh.controller!.resetRefreshStateCallBack = resetRefreshState;
        }
      },
    );
  }

  /// Header构造器
  Widget contentBuilder(
      BuildContext context,
      DSRefresherRefreshMode refreshState,
      double pulledExtent,
      double refreshTriggerPullDistance,
      double refreshIndicatorExtent,
      AxisDirection axisDirection,
      bool float,
      Duration? completeDuration,
      bool enableInfiniteRefresh,
      bool success,
      bool noMore);
}

/// 通知器Header
class DSRefresherNotificationHeader extends DSRefresherHeader {
  /// Header
  final DSRefresherHeader header;

  /// 通知器
  final DSRefresherLinkHeaderNotifier notifier;

  ///
  DSRefresherNotificationHeader({
    required this.header,
    required this.notifier,
  }) : super(
          extent: header.extent,
          triggerDistance: header.triggerDistance,
          float: header.float,
          completeDuration: header.completeDuration,
          enableInfiniteRefresh: header.enableInfiniteRefresh,
          enableHapticFeedback: header.enableHapticFeedback,
        );

  @override
  Widget contentBuilder(
      BuildContext context,
      DSRefresherRefreshMode refreshState,
      double pulledExtent,
      double refreshTriggerPullDistance,
      double refreshIndicatorExtent,
      AxisDirection axisDirection,
      bool float,
      Duration? completeDuration,
      bool enableInfiniteRefresh,
      bool success,
      bool noMore) {
    // 发起通知
    notifier.contentBuilder(
        context,
        refreshState,
        pulledExtent,
        refreshTriggerPullDistance,
        refreshIndicatorExtent,
        axisDirection,
        float,
        completeDuration,
        enableInfiniteRefresh,
        success,
        noMore);
    return header.contentBuilder(
        context,
        refreshState,
        pulledExtent,
        refreshTriggerPullDistance,
        refreshIndicatorExtent,
        axisDirection,
        float,
        completeDuration,
        enableInfiniteRefresh,
        success,
        noMore);
  }
}

/// 通用Header
class DSRefresherCustomHeader extends DSRefresherHeader {
  /// Header构造器
  final DSRefresherRefreshControlBuilder headerBuilder;

  ///
  DSRefresherCustomHeader({
    double extent = 60.0,
    double triggerDistance = 70.0,
    bool float = false,
    Duration? completeDuration,
    bool enableInfiniteRefresh = false,
    bool enableHapticFeedback = false,
    required this.headerBuilder,
  }) : super(
          extent: extent,
          triggerDistance: triggerDistance,
          float: float,
          completeDuration: completeDuration,
          enableInfiniteRefresh: enableInfiniteRefresh,
          enableHapticFeedback: enableHapticFeedback,
        );

  @override
  Widget contentBuilder(
      BuildContext context,
      DSRefresherRefreshMode refreshState,
      double pulledExtent,
      double refreshTriggerPullDistance,
      double refreshIndicatorExtent,
      AxisDirection axisDirection,
      bool float,
      Duration? completeDuration,
      bool enableInfiniteRefresh,
      bool success,
      bool noMore) {
    return headerBuilder(
        context,
        refreshState,
        pulledExtent,
        refreshTriggerPullDistance,
        refreshIndicatorExtent,
        axisDirection,
        float,
        completeDuration,
        enableInfiniteRefresh,
        success,
        noMore);
  }
}

/// 链接通知器
class DSRefresherLinkHeaderNotifier extends ChangeNotifier {
  ///
  late BuildContext context;

  ///
  DSRefresherRefreshMode refreshState = DSRefresherRefreshMode.inactive;

  ///
  double pulledExtent = 0.0;

  ///
  late double refreshTriggerPullDistance;

  ///
  late double refreshIndicatorExtent;

  ///
  late AxisDirection axisDirection;

  ///
  late bool float;

  ///
  Duration? completeDuration;

  ///
  late bool enableInfiniteRefresh;

  ///
  bool success = true;

  ///
  bool noMore = false;

  ///
  void contentBuilder(
      BuildContext context,
      DSRefresherRefreshMode refreshState,
      double pulledExtent,
      double refreshTriggerPullDistance,
      double refreshIndicatorExtent,
      AxisDirection axisDirection,
      bool float,
      Duration? completeDuration,
      bool enableInfiniteRefresh,
      bool success,
      bool noMore) {
    this.context = context;
    this.refreshState = refreshState;
    this.pulledExtent = pulledExtent;
    this.refreshTriggerPullDistance = refreshTriggerPullDistance;
    this.refreshIndicatorExtent = refreshIndicatorExtent;
    this.axisDirection = axisDirection;
    this.float = float;
    this.completeDuration = completeDuration;
    this.enableInfiniteRefresh = enableInfiniteRefresh;
    this.success = success;
    this.noMore = noMore;
    SchedulerBinding.instance!.addPostFrameCallback((Duration timestamp) {
      notifyListeners();
    });
  }
}

/// 链接器Header
class DSRefresherLinkHeader extends DSRefresherHeader {
  ///
  final DSRefresherLinkHeaderNotifier linkNotifier;

  ///
  DSRefresherLinkHeader(
    this.linkNotifier, {
    double extent = 60.0,
    double triggerDistance = 70.0,
    Duration? completeDuration,
    bool enableHapticFeedback = false,
  }) : super(
          extent: extent,
          triggerDistance: triggerDistance,
          float: true,
          completeDuration: completeDuration,
          enableHapticFeedback: enableHapticFeedback,
        );

  @override
  Widget contentBuilder(
      BuildContext context,
      DSRefresherRefreshMode refreshState,
      double pulledExtent,
      double refreshTriggerPullDistance,
      double refreshIndicatorExtent,
      AxisDirection axisDirection,
      bool float,
      Duration? completeDuration,
      bool enableInfiniteRefresh,
      bool success,
      bool noMore) {
    linkNotifier.contentBuilder(
        context,
        refreshState,
        pulledExtent,
        refreshTriggerPullDistance,
        refreshIndicatorExtent,
        axisDirection,
        float,
        completeDuration,
        enableInfiniteRefresh,
        success,
        noMore);
    return const SizedBox(width: 0.0, height: 0.0);
  }
}

/// 经典Header
class DSRefresherClassicalHeader extends DSRefresherHeader {
  /// Key
  final Key? key;

  /// 方位
  final AlignmentGeometry? alignment;

  /// 提示刷新文字
  final String? refreshText;

  /// 准备刷新文字
  final String? refreshReadyText;

  /// 正在刷新文字
  final String? refreshingText;

  /// 刷新完成文字
  final String? refreshedText;

  /// 刷新失败文字
  final String? refreshFailedText;

  /// 没有更多文字
  final String? noMoreText;

  /// 显示额外信息(默认为时间)
  final bool showInfo;

  /// 更多信息
  final String? infoText;

  /// 背景颜色
  final Color bgColor;

  /// 字体颜色
  final Color textColor;

  /// 更多信息文字颜色
  final Color infoColor;

  ///
  DSRefresherClassicalHeader({
    double extent = 60.0,
    double triggerDistance = 70.0,
    bool float = false,
    Duration? completeDuration = const Duration(milliseconds: 500),
    bool enableInfiniteRefresh = false,
    bool enableHapticFeedback = false,
    bool overScroll = true,
    this.key,
    this.alignment,
    this.refreshText,
    this.refreshReadyText,
    this.refreshingText,
    this.refreshedText,
    this.refreshFailedText,
    this.noMoreText,
    this.showInfo = true,
    this.infoText,
    this.bgColor = Colors.transparent,
    this.textColor = const Color(0xFF27292B),
    this.infoColor = const Color(0xFF2E6DFF),
  }) : super(
          extent: extent,
          triggerDistance: triggerDistance,
          float: float,
          completeDuration: float
              ? completeDuration == null
                  ? const Duration(milliseconds: 400)
                  : completeDuration + const Duration(milliseconds: 400)
              : completeDuration,
          enableInfiniteRefresh: enableInfiniteRefresh,
          enableHapticFeedback: enableHapticFeedback,
          overScroll: overScroll,
        );

  @override
  Widget contentBuilder(
      BuildContext context,
      DSRefresherRefreshMode refreshState,
      double pulledExtent,
      double refreshTriggerPullDistance,
      double refreshIndicatorExtent,
      AxisDirection axisDirection,
      bool float,
      Duration? completeDuration,
      bool enableInfiniteRefresh,
      bool success,
      bool noMore) {
    return _DSRefresherClassicalHeaderWidget(
      key: key,
      classicalHeader: this,
      refreshState: refreshState,
      pulledExtent: pulledExtent,
      refreshTriggerPullDistance: refreshTriggerPullDistance,
      refreshIndicatorExtent: refreshIndicatorExtent,
      axisDirection: axisDirection,
      float: float,
      completeDuration: completeDuration,
      enableInfiniteRefresh: enableInfiniteRefresh,
      success: success,
      noMore: noMore,
    );
  }
}

/// 经典Header组件
class _DSRefresherClassicalHeaderWidget extends StatefulWidget {
  ///
  final DSRefresherClassicalHeader classicalHeader;

  ///
  final DSRefresherRefreshMode refreshState;

  ///
  final double pulledExtent;

  ///
  final double refreshTriggerPullDistance;

  ///
  final double refreshIndicatorExtent;

  ///
  final AxisDirection axisDirection;

  ///
  final bool float;

  ///
  final Duration? completeDuration;

  ///
  final bool enableInfiniteRefresh;

  ///
  final bool success;

  ///
  final bool noMore;

  ///
  const _DSRefresherClassicalHeaderWidget(
      {Key? key,
      required this.refreshState,
      required this.classicalHeader,
      required this.pulledExtent,
      required this.refreshTriggerPullDistance,
      required this.refreshIndicatorExtent,
      required this.axisDirection,
      required this.float,
      required this.completeDuration,
      required this.enableInfiniteRefresh,
      required this.success,
      required this.noMore})
      : super(key: key);

  @override
  _DSRefresherClassicalHeaderWidgetState createState() =>
      _DSRefresherClassicalHeaderWidgetState();
}

///
class _DSRefresherClassicalHeaderWidgetState
    extends State<_DSRefresherClassicalHeaderWidget>
    with TickerProviderStateMixin<_DSRefresherClassicalHeaderWidget> {
  // 是否到达触发刷新距离
  bool _overTriggerDistance = false;

  bool get overTriggerDistance => _overTriggerDistance;

  set overTriggerDistance(bool over) {
    if (_overTriggerDistance != over) {
      _overTriggerDistance
          ? _readyController.forward()
          : _restoreController.forward();
      _overTriggerDistance = over;
    }
  }

  /// 文本
  String get _refreshText {
    return widget.classicalHeader.refreshText ?? '下拉刷新';
  }

  String get _refreshReadyText {
    return widget.classicalHeader.refreshReadyText ?? '释放刷新';
  }

  String get _refreshingText {
    return widget.classicalHeader.refreshingText ?? '刷新中...';
  }

  String get _refreshedText {
    return widget.classicalHeader.refreshedText ?? '刷新完成';
  }

  String get _refreshFailedText {
    return widget.classicalHeader.refreshFailedText ?? '刷新失败';
  }

  String get _noMoreText {
    return widget.classicalHeader.noMoreText ?? '没有更多了';
  }

  String get _infoText {
    return widget.classicalHeader.infoText ?? '更新于 %T';
  }

  // 是否刷新完成
  bool _refreshFinish = false;

  ///
  set refreshFinish(bool finish) {
    if (_refreshFinish != finish) {
      if (finish && widget.float) {
        Future.delayed(
            widget.completeDuration! - const Duration(milliseconds: 400), () {
          if (mounted) {
            _floatBackController.forward();
          }
        });
        Future.delayed(widget.completeDuration!, () {
          _floatBackDistance = null;
          _refreshFinish = false;
        });
      }
      _refreshFinish = finish;
    }
  }

  ///
  bool get refreshFinish => _refreshFinish;

  // 动画
  late AnimationController _readyController;
  late Animation<double> _readyAnimation;
  late AnimationController _restoreController;
  late Animation<double> _restoreAnimation;
  late AnimationController _floatBackController;
  late Animation<double> _floatBackAnimation;

  // Icon旋转度
  double _iconRotationValue = 1.0;

  // 浮动时,收起距离
  double? _floatBackDistance;

  // 显示文字
  String get _showText {
    if (widget.noMore) return _noMoreText;
    if (widget.enableInfiniteRefresh) {
      if (widget.refreshState == DSRefresherRefreshMode.refreshed ||
          widget.refreshState == DSRefresherRefreshMode.inactive ||
          widget.refreshState == DSRefresherRefreshMode.drag) {
        return _finishedText;
      } else {
        return _refreshingText;
      }
    }
    switch (widget.refreshState) {
      case DSRefresherRefreshMode.refresh:
        return _refreshingText;
      case DSRefresherRefreshMode.armed:
        return _refreshingText;
      case DSRefresherRefreshMode.refreshed:
        return _finishedText;
      case DSRefresherRefreshMode.done:
        return _finishedText;
      default:
        if (overTriggerDistance) {
          return _refreshReadyText;
        } else {
          return _refreshText;
        }
    }
  }

  // 刷新结束文字
  String get _finishedText {
    if (!widget.success) return _refreshFailedText;
    if (widget.noMore) return _noMoreText;
    return _refreshedText;
  }

  // 刷新结束图标
  IconData get _finishedIcon {
    if (!widget.success) return Icons.error_outline;
    if (widget.noMore) return Icons.hourglass_empty;
    return Icons.done;
  }

  // 更新时间
  late DateTime _dateTime;

  // 获取更多信息
  String get _infoTextStr {
    if (widget.refreshState == DSRefresherRefreshMode.refreshed) {
      _dateTime = DateTime.now();
    }
    final String fillChar = _dateTime.minute < 10 ? "0" : "";
    return _infoText.replaceAll(
        "%T", "${_dateTime.hour}:$fillChar${_dateTime.minute}");
  }

  @override
  void initState() {
    super.initState();
    // 初始化时间
    _dateTime = DateTime.now();
    // 准备动画
    _readyController = AnimationController(
        duration: const Duration(milliseconds: 200), vsync: this);
    _readyAnimation = Tween(begin: 0.5, end: 1.0).animate(_readyController)
      ..addListener(() {
        setState(() {
          if (_readyAnimation.status != AnimationStatus.dismissed) {
            _iconRotationValue = _readyAnimation.value;
          }
        });
      });
    _readyAnimation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _readyController.reset();
      }
    });
    // 恢复动画
    _restoreController = AnimationController(
        duration: const Duration(milliseconds: 200), vsync: this);
    _restoreAnimation = Tween(begin: 1.0, end: 0.5).animate(_restoreController)
      ..addListener(() {
        setState(() {
          if (_restoreAnimation.status != AnimationStatus.dismissed) {
            _iconRotationValue = _restoreAnimation.value;
          }
        });
      });
    _restoreAnimation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _restoreController.reset();
      }
    });
    // float收起动画
    _floatBackController = AnimationController(
        duration: const Duration(milliseconds: 300), vsync: this);
    _floatBackAnimation = Tween(begin: widget.refreshIndicatorExtent, end: 0.0)
        .animate(_floatBackController)
      ..addListener(() {
        setState(() {
          if (_floatBackAnimation.status != AnimationStatus.dismissed) {
            _floatBackDistance = _floatBackAnimation.value;
          }
        });
      });
    _floatBackAnimation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _floatBackController.reset();
      }
    });
  }

  @override
  void dispose() {
    _readyController.dispose();
    _restoreController.dispose();
    _floatBackController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 是否为垂直方向
    final bool isVertical = widget.axisDirection == AxisDirection.down ||
        widget.axisDirection == AxisDirection.up;
    // 是否反向
    final bool isReverse = widget.axisDirection == AxisDirection.up ||
        widget.axisDirection == AxisDirection.left;
    // 是否到达触发刷新距离
    overTriggerDistance =
        widget.refreshState != DSRefresherRefreshMode.inactive &&
            widget.pulledExtent >= widget.refreshTriggerPullDistance;
    if (widget.refreshState == DSRefresherRefreshMode.refreshed) {
      refreshFinish = true;
    }
    return Stack(
      children: <Widget>[
        Positioned(
          top: !isVertical
              ? 0.0
              : isReverse
                  ? _floatBackDistance == null
                      ? 0.0
                      : (widget.refreshIndicatorExtent - _floatBackDistance!)
                  : null,
          bottom: !isVertical
              ? 0.0
              : !isReverse
                  ? _floatBackDistance == null
                      ? 0.0
                      : (widget.refreshIndicatorExtent - _floatBackDistance!)
                  : null,
          left: isVertical
              ? 0.0
              : isReverse
                  ? _floatBackDistance == null
                      ? 0.0
                      : (widget.refreshIndicatorExtent - _floatBackDistance!)
                  : null,
          right: isVertical
              ? 0.0
              : !isReverse
                  ? _floatBackDistance == null
                      ? 0.0
                      : (widget.refreshIndicatorExtent - _floatBackDistance!)
                  : null,
          child: Container(
            alignment: widget.classicalHeader.alignment ??
                (isVertical
                    ? isReverse
                        ? Alignment.topCenter
                        : Alignment.bottomCenter
                    : !isReverse
                        ? Alignment.centerRight
                        : Alignment.centerLeft),
            width: isVertical
                ? double.infinity
                : _floatBackDistance == null
                    ? (widget.refreshIndicatorExtent > widget.pulledExtent
                        ? widget.refreshIndicatorExtent
                        : widget.pulledExtent)
                    : widget.refreshIndicatorExtent,
            height: isVertical
                ? _floatBackDistance == null
                    ? (widget.refreshIndicatorExtent > widget.pulledExtent
                        ? widget.refreshIndicatorExtent
                        : widget.pulledExtent)
                    : widget.refreshIndicatorExtent
                : double.infinity,
            color: widget.classicalHeader.bgColor,
            child: SizedBox(
              height:
                  isVertical ? widget.refreshIndicatorExtent : double.infinity,
              width:
                  !isVertical ? widget.refreshIndicatorExtent : double.infinity,
              child: isVertical
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: _buildContent(isVertical, isReverse),
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: _buildContent(isVertical, isReverse),
                    ),
            ),
          ),
        ),
      ],
    );
  }

  // 构建显示内容
  List<Widget> _buildContent(bool isVertical, bool isReverse) {
    return isVertical
        ? <Widget>[
            Expanded(
              flex: 2,
              child: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 10.0),
                child: (widget.refreshState == DSRefresherRefreshMode.refresh ||
                            widget.refreshState ==
                                DSRefresherRefreshMode.armed) &&
                        !widget.noMore
                    ? SizedBox(
                        width: 20.0,
                        height: 20.0,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.0,
                          valueColor: AlwaysStoppedAnimation(
                            widget.classicalHeader.textColor,
                          ),
                        ),
                      )
                    : widget.refreshState == DSRefresherRefreshMode.refreshed ||
                            widget.refreshState ==
                                DSRefresherRefreshMode.done ||
                            (widget.enableInfiniteRefresh &&
                                widget.refreshState !=
                                    DSRefresherRefreshMode.refreshed) ||
                            widget.noMore
                        ? Icon(
                            _finishedIcon,
                            color: widget.classicalHeader.textColor,
                          )
                        : Transform.rotate(
                            angle: 2 * pi * _iconRotationValue,
                            child: Icon(
                              isReverse
                                  ? Icons.arrow_upward
                                  : Icons.arrow_downward,
                              color: widget.classicalHeader.textColor,
                            ),
                          ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text(
                    _showText,
                    style: TextStyle(
                      fontSize: 16.0,
                      color: widget.classicalHeader.textColor,
                    ).adaptTextStyle,
                  ),
                  if (widget.classicalHeader.showInfo)
                    Container(
                      margin: const EdgeInsets.only(top: 2.0),
                      child: Text(
                        _infoTextStr,
                        style: TextStyle(
                          fontSize: 12.0,
                          color: widget.classicalHeader.infoColor,
                        ).adaptTextStyle,
                      ),
                    )
                  else
                    Container(),
                ],
              ),
            ),
            const Expanded(flex: 2, child: SizedBox()),
          ]
        : <Widget>[
            Container(
              child: widget.refreshState == DSRefresherRefreshMode.refresh ||
                      widget.refreshState == DSRefresherRefreshMode.armed
                  ? SizedBox(
                      width: 20.0,
                      height: 20.0,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.0,
                        valueColor: AlwaysStoppedAnimation(
                          widget.classicalHeader.textColor,
                        ),
                      ),
                    )
                  : widget.refreshState == DSRefresherRefreshMode.refreshed ||
                          widget.refreshState == DSRefresherRefreshMode.done ||
                          (widget.enableInfiniteRefresh &&
                              widget.refreshState !=
                                  DSRefresherRefreshMode.refreshed) ||
                          widget.noMore
                      ? Icon(
                          _finishedIcon,
                          color: widget.classicalHeader.textColor,
                        )
                      : Transform.rotate(
                          angle: 2 * pi * _iconRotationValue,
                          child: Icon(
                            isReverse ? Icons.arrow_back : Icons.arrow_forward,
                            color: widget.classicalHeader.textColor,
                          ),
                        ),
            )
          ];
  }
}

/// 首次刷新Header
class DSRefresherFirstRefreshHeader extends DSRefresherHeader {
  /// 子组件
  final Widget child;

  ///
  DSRefresherFirstRefreshHeader(this.child)
      : super(
          extent: double.infinity,
          triggerDistance: 60.0,
          float: true,
          enableInfiniteRefresh: false,
          enableHapticFeedback: false,
        );

  @override
  Widget contentBuilder(
      BuildContext context,
      DSRefresherRefreshMode refreshState,
      double pulledExtent,
      double refreshTriggerPullDistance,
      double refreshIndicatorExtent,
      AxisDirection axisDirection,
      bool float,
      Duration? completeDuration,
      bool enableInfiniteRefresh,
      bool success,
      bool noMore) {
    return (refreshState == DSRefresherRefreshMode.armed ||
                refreshState == DSRefresherRefreshMode.refresh) &&
            pulledExtent >
                refreshTriggerPullDistance + DSRefresher.callOverExtent
        ? child
        : Container();
  }
}
