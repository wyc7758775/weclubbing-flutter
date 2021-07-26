// ignore_for_file: avoid_setters_without_getters

import 'package:flutter/widgets.dart';

/// 滚动焦点回调
/// focus为是否存在焦点(手指按下放开状态)
typedef DSRefresherScrollFocusCallback = void Function(bool focus);

/// 滚动事件监听器
class DSRefresherScrollNotificationListener extends StatefulWidget {
  /// 构造
  const DSRefresherScrollNotificationListener({
    Key? key,
    required this.child,
    this.onNotification,
    this.onFocus,
  }) : super(key: key);

  /// 子元素
  final Widget child;

  /// 通知回调
  final NotificationListenerCallback<ScrollNotification>? onNotification;

  /// 滚动焦点回调
  final DSRefresherScrollFocusCallback? onFocus;

  @override
  _DSRefresherScrollNotificationListenerState createState() {
    return _DSRefresherScrollNotificationListenerState();
  }
}

///
class _DSRefresherScrollNotificationListenerState
    extends State<DSRefresherScrollNotificationListener> {
  /// 焦点状态
  bool _focusState = false;

  /// 构造
  set _focus(bool focus) {
    _focusState = focus;
    if (widget.onFocus != null) widget.onFocus!(_focusState);
  }

  // 处理滚动通知
  void _handleScrollNotification(ScrollNotification notification) {
    if (notification is ScrollStartNotification) {
      if (notification.dragDetails != null) {
        _focus = true;
      }
    } else if (notification is ScrollUpdateNotification) {
      if (_focusState && notification.dragDetails == null) _focus = false;
    } else if (notification is ScrollEndNotification) {
      if (_focusState) _focus = false;
    }
  }

  @override
  Widget build(BuildContext context) =>
      NotificationListener<ScrollNotification>(
        onNotification: (ScrollNotification notification) {
          _handleScrollNotification(notification);
          if (widget.onNotification == null) {
            return true;
          }
          return widget.onNotification!(notification);
        },
        child: widget.child,
      );
}
