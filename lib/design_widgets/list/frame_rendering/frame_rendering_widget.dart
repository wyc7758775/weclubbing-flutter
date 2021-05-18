import 'dart:async';

import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

import 'frame_rendering_controller.dart';

/// 分帧渲染组件
class DSFrameRenderingWidget extends StatefulWidget {
  ///
  const DSFrameRenderingWidget({
    Key? key,
    required this.frameRenderingController,
    required this.builder,
    this.placeholder,
    this.isScrollable = false,
  }) : super(key: key);

  /// 分帧渲染管理器
  final DSFrameRenderingController frameRenderingController;

  /// 渲染内容
  final WidgetBuilder builder;

  /// 渲染占位内容
  final Widget? placeholder;

  /// 是否可滚动的
  final bool isScrollable;

  /// 使用默认管理器
  DSFrameRenderingWidget.defaultController({
    required this.builder,
    this.placeholder,
    this.isScrollable = false,
  }) : frameRenderingController = DSFrameRenderingController(reverse: true);

  @override
  _DSFrameRenderingWidgetState createState() => _DSFrameRenderingWidgetState();
}

class _DSFrameRenderingWidgetState extends State<DSFrameRenderingWidget> {
  /// 是否已初始化渲染
  bool _initBuild = false;

  /// 是否分帧渲染
  bool isScheduling = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didUpdateWidget(covariant DSFrameRenderingWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    if (_initBuild == false) {
      scheduleSetState();
      return widget.placeholder ?? const SizedBox.shrink();
    }
    return widget.builder.call(context);
  }

  void scheduleSetState() {
    if (!mounted) {
      isScheduling = false;
      return;
    }
    if (isScheduling) {
      return;
    }
    isScheduling = true;
    if (widget.isScrollable &&
        Scrollable.recommendDeferredLoadingForContext(context)) {
      // 滚动太快了，下一帧再判断是否setState
      SchedulerBinding.instance!.scheduleFrameCallback((_) {
        scheduleMicrotask(() {
          isScheduling = false;
          scheduleSetState();
        });
      });
      return;
    }
    widget.frameRenderingController.add(
      DSFrameRenderingAction(
        callback: () {
          _initBuild = true;
          if (mounted) {
            setState(() {});
            return true;
          }
          return false;
        },
      ),
    );
  }
}
