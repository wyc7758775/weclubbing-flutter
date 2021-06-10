part of 'overlay.dart';

///
class DSOverlayKeyboardVisibility extends StatefulWidget {
  ///
  final void Function(bool open) onKeyboardVisibilityChanged;

  ///
  final Widget child;

  ///
  const DSOverlayKeyboardVisibility({
    Key? key,
    required this.onKeyboardVisibilityChanged,
    required this.child,
  }) : super(key: key);

  @override
  _DSOverlayKeyboardVisibilityState createState() =>
      _DSOverlayKeyboardVisibilityState();
}

class _DSOverlayKeyboardVisibilityState
    extends State<DSOverlayKeyboardVisibility> with WidgetsBindingObserver {
  @override
  void initState() {
    WidgetsBinding.instance!.addObserver(this);
    super.initState();
  }

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    if (MediaQuery.of(context).viewInsets.bottom == 0) {
      widget.onKeyboardVisibilityChanged(false);
    } else {
      widget.onKeyboardVisibilityChanged(true);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance!.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
