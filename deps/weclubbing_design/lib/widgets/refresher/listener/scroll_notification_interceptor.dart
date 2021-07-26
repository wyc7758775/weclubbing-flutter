import 'package:flutter/widgets.dart';

/// 滚动通知拦截器(用于拦截其他UI组件的滑动事件)
class DSRefresherScrollNotificationInterceptor extends StatelessWidget {
  /// 构造
  const DSRefresherScrollNotificationInterceptor({
    Key? key,
    required this.child,
  }) : super(key: key);

  /// 子元素
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return NotificationListener(
      onNotification: (ScrollNotification notification) {
        return true;
      },
      child: child,
    );
  }
}
