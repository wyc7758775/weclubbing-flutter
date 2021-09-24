import 'package:flutter/material.dart';

/// The interface for a tooltip builder. This is useful when the user wants to
/// insert the tooltip into a stack rather than an overlay
typedef DSTooltipBuilder = Widget Function(
  BuildContext context,
  Widget? tooltip,

  /// This widget should be placed behind the tooltip. When tapped, it will
  /// collapse the tooltip. When, isModal is set to false, this will always be
  /// null
  Widget? scrim,
);

///
class InheritedDSTooltipArea extends InheritedWidget {
  ///
  final _DSTooltipAreaState data;

  ///
  const InheritedDSTooltipArea({
    Key? key,
    required this.data,
    required Widget child,
  }) : super(key: key, child: child);

  @override
  bool updateShouldNotify(covariant InheritedDSTooltipArea oldWidget) =>
      data != oldWidget.data;
}

///
class DSTooltipArea extends StatefulWidget {
  ///
  final DSTooltipBuilder builder;

  ///
  const DSTooltipArea({Key? key, required this.builder}) : super(key: key);

  /// Used to retrieve the scope of the tooltip. This scope is responsible for
  /// managing the children `Tooltip`s
  static _DSTooltipAreaState of(BuildContext context) {
    var scope =
        context.dependOnInheritedWidgetOfExactType<InheritedDSTooltipArea>();
    assert(
      () {
        if (scope == null) {
          throw FlutterError(
            'TooltipArea operation requested with a context that does not '
            'include a TooltipArea.\n Make sure you wrapped your'
            'Tooltip.entry children inside a TooltipArea',
          );
        }
        return true;
      }(),
    );
    return scope!.data;
  }

  ///
  static _DSTooltipAreaState? maybeOf(BuildContext context) {
    var scope =
        context.dependOnInheritedWidgetOfExactType<InheritedDSTooltipArea>();

    return scope?.data;
  }

  @override
  State<DSTooltipArea> createState() => _DSTooltipAreaState();
}

// FIXME: This is a very flawed idea to be able to get the state of this
// widget by calling `TooltipArea.of(context)`. It shouldn't be possible
// or there should be a layer of abstraction between.
class _DSTooltipAreaState extends State<DSTooltipArea> {
  ///
  Widget? entry;

  ///
  Widget? skrim;

  ///
  void removeEntries() {
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          entry = null;
          skrim = null;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return InheritedDSTooltipArea(
      data: this,
      // This Builder allows direct children to call `TooltipArea.of`
      // without requiring a builder themselves.
      child: Builder(
        builder: (context) {
          return widget.builder(
            context,
            entry,
            skrim,
          );
        },
      ),
    );
  }
}
