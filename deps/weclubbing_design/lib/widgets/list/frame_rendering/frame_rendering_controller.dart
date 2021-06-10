import 'dart:collection';

import 'package:flutter/services.dart';

/// 分帧构建状态
enum _DSFrameRenderingLayoutAndPaintStatus {
  idle,
  layout,
  paint,
}

/// 分帧构建管理器
class DSFrameRenderingController {
  /// 构造
  DSFrameRenderingController({
    this.reverse = false,
  });

  /// 分帧列表
  final LinkedList<_DSFrameRenderingAction> _list =
      LinkedList<_DSFrameRenderingAction>();

  /// 是否运行中
  bool _isRunning = false;

  /// 是否运行中
  bool get isRunning => _isRunning;

  /// 是否后加入的事件先执行
  final bool reverse;

  /// 依赖于this的
  DSFrameRenderingController? _dependent;

  // this依赖于的
  DSFrameRenderingController? _dependency;

  /// this依赖于 dependency
  void dependOn(DSFrameRenderingController? dependency) {
    if (dependency != null) {
      dependency._dependent = this;
      _dependency = dependency;
    }
  }

  /// 删除依赖，this不再依赖其他FrameRenderingController
  void removeDependent() {
    _dependency?._dependent = null;
    _dependency = null;
  }

  void _stop() {
    _isRunning = false;
    _dependent?._stop();
  }

  void _start() {
    if (!_isRunning) {
      _dependent?._stop();
      if (!canStart()) return;
      _isRunning = true;
      // 用 future，因为此时可能没有帧刷新了，所以此处不能用 ServicesBinding.instance.addPostFrameCallback
      Future.delayed(
          const Duration(
            milliseconds: 16,
          ), () {
        _actionNext();
      });
    }
  }

  /// 如果往上遍历_dependency有任务待执行，则该manager不能start
  bool canStart() {
    if (_dependency == null) {
      return true;
    }
    bool b = true;
    DSFrameRenderingController? parentController = _dependency;
    while (parentController != null) {
      if (parentController._list.isNotEmpty == true) {
        b = false;
        break;
      }
      parentController = parentController._dependency;
    }
    return b;
  }

  /// 添加分帧渲染动作
  void add(_DSFrameRenderingAction info) {
    _list.add(info);
    _start();
  }

  void _actionNext() {
    if (!_isRunning) return;
    if (_list.isNotEmpty) {
      final _DSFrameRenderingAction info =
          reverse == true ? _list.last : _list.first;
      if (info is DSFrameRenderingLayoutAndPaintAction) {
        if (info.nextStatus == _DSFrameRenderingLayoutAndPaintStatus.idle) {
          info.currentStatus = _DSFrameRenderingLayoutAndPaintStatus.idle;
          info.tryUnlink();
          _actionNext();
        } else {
          bool waitNextFrame = false;
          if (info.nextStatus == _DSFrameRenderingLayoutAndPaintStatus.layout) {
            info.currentStatus = _DSFrameRenderingLayoutAndPaintStatus.layout;
            info.nextStatus = _DSFrameRenderingLayoutAndPaintStatus.paint;
            waitNextFrame = info.markNeedsLayout();
          } else if (info.nextStatus ==
              _DSFrameRenderingLayoutAndPaintStatus.paint) {
            info.currentStatus = _DSFrameRenderingLayoutAndPaintStatus.paint;
            info.nextStatus = _DSFrameRenderingLayoutAndPaintStatus.idle;
            waitNextFrame = info.markNeedsPaint();
          }
          if (waitNextFrame) {
            ServicesBinding.instance!.addPostFrameCallback((_) {
              _actionNext();
            });
          } else {
            _actionNext();
          }
        }
      } else if (info is DSFrameRenderingAction) {
        final bool b = info.callback.call();
        info.tryUnlink();
        if (b == true) {
          ServicesBinding.instance!.addPostFrameCallback((_) {
            _actionNext();
          });
        } else {
          _actionNext();
        }
      } else {
        _actionNext();
      }
    } else {
      _isRunning = false;
      _dependent?._start();
    }
  }
}

/// 分帧渲染回调
typedef DSFrameRenderingCallback = bool Function();

/// 分帧回调
class _DSFrameRenderingAction extends LinkedListEntry<_DSFrameRenderingAction> {
  /// 释放
  void tryUnlink() {
    if (list != null) {
      unlink();
    }
  }
}

/// 分帧回调
class DSFrameRenderingAction extends _DSFrameRenderingAction {
  /// 构造
  DSFrameRenderingAction({
    required this.callback,
  });

  /// 分帧渲染回调
  final DSFrameRenderingCallback callback;
}

///
class DSFrameRenderingLayoutAndPaintAction extends _DSFrameRenderingAction {
  ///
  DSFrameRenderingLayoutAndPaintAction({
    required this.markNeedsLayout,
    required this.markNeedsPaint,
    this.currentStatus = _DSFrameRenderingLayoutAndPaintStatus.idle,
    this.nextStatus = _DSFrameRenderingLayoutAndPaintStatus.idle,
  });

  ///
  _DSFrameRenderingLayoutAndPaintStatus nextStatus;

  ///
  _DSFrameRenderingLayoutAndPaintStatus currentStatus;

  ///
  final DSFrameRenderingCallback markNeedsLayout;

  ///
  final DSFrameRenderingCallback markNeedsPaint;
}
