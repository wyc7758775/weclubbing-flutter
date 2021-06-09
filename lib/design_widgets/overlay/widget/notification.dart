part of 'widget.dart';

/// 通知Widget
class DSOverlayNotification extends StatefulWidget {
  ///
  final Widget child;

  ///
  final Function? slideOffFunc;

  ///
  final List<DismissDirection>? dismissDirections;

  ///
  const DSOverlayNotification({
    Key? key,
    required this.child,
    this.slideOffFunc,
    this.dismissDirections,
  }) : super(key: key);

  @override
  _NotificationState createState() => _NotificationState();
}

class _NotificationState extends State<DSOverlayNotification> {
  Future<bool> confirmDismiss(DismissDirection direction) async {
    widget.slideOffFunc?.call();
    return true;
  }

  Key key = UniqueKey();

  @override
  Widget build(BuildContext context) {
    Widget child = widget.child;

    if (widget.slideOffFunc != null &&
        widget.dismissDirections != null &&
        widget.dismissDirections!.isNotEmpty) {
      // ignore: avoid_function_literals_in_foreach_calls
      widget.dismissDirections!.forEach((direction) {
        child = Dismissible(
          key: key,
          direction: direction,
          confirmDismiss: confirmDismiss,
          child: child,
        );
      });
    }

    return child;
  }
}
