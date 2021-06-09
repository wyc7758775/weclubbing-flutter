part of 'widget.dart';

/// 对话框Widget
class DSOverlayDialog extends StatefulWidget {
  ///
  const DSOverlayDialog({
    Key? key,
    this.title,
    this.content,
    this.actions,
    required this.cancel,
  }) : super(key: key);

  ///
  final String? title;

  ///
  final String? content;

  ///
  final List<DSOverlayDialogAction>? actions;

  ///
  final DSOverlayFutureFunc cancel;

  @override
  _DSOverlayDialog createState() => _DSOverlayDialog();
}

///
class _DSOverlayDialog extends State<DSOverlayDialog> {
  @override
  Widget build(BuildContext context) {
    final List<DSOverlayDialogAction> actions = [];
    if (widget.actions != null && widget.actions!.isNotEmpty) {
      for (final action in widget.actions!) {
        actions.add(
          action.copyWith(
            onPress: () async {
              await widget.cancel();
              action.onPressed?.call();
            },
          ),
        );
      }
    }
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return CupertinoAlertDialog(
          title: widget.title != null ? Text(widget.title!) : null,
          content: widget.content != null ? Text(widget.content!) : null,
          actions: actions,
        );
      },
    );
  }
}
