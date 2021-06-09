import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

import 'package:value_layout_builder/value_layout_builder.dart';

import 'package:weclubbing/design_widgets/list/rendering/sliver_sticky_header.dart';

/// Signature used by [DSSliverStickyHeader.builder] to build the header
/// when the sticky header state has changed.
typedef DSSliverStickyHeaderWidgetBuilder = Widget Function(
  BuildContext context,
  DSSliverStickyHeaderState state,
);

/// A
class DSStickyHeaderController with ChangeNotifier {
  /// The offset to use in order to jump to the first item
  /// of current the sticky header.
  ///
  /// If there is no sticky headers, this is 0.
  double get stickyHeaderScrollOffset => _stickyHeaderScrollOffset;
  double _stickyHeaderScrollOffset = 0;

  /// This setter should only be used by flutter_sticky_header package.
  set stickyHeaderScrollOffset(double value) {
    if (_stickyHeaderScrollOffset != value) {
      _stickyHeaderScrollOffset = value;
      notifyListeners();
    }
  }
}

/// The [DSStickyHeaderController] for descendant widgets that don't specify one
/// explicitly.
///
/// [DSDefaultStickyHeaderController] is an inherited widget that is used to share a
/// [DSStickyHeaderController] with [DSSliverStickyHeader]s. It's used when sharing an
/// explicitly created [DSStickyHeaderController] isn't convenient because the sticky
/// headers are created by a stateless parent widget or by different parent
/// widgets.
class DSDefaultStickyHeaderController extends StatefulWidget {
  ///
  const DSDefaultStickyHeaderController({
    Key? key,
    required this.child,
  }) : super(key: key);

  /// The widget below this widget in the tree.
  ///
  /// Typically a [Scaffold] whose [AppBar] includes a [TabBar].
  ///
  /// {@macro flutter.widgets.child}
  final Widget child;

  /// The closest instance of this class that encloses the given context.
  ///
  /// Typical usage:
  ///
  /// ```dart
  /// StickyHeaderController controller = DefaultStickyHeaderController.of(context);
  /// ```
  static DSStickyHeaderController? of(BuildContext context) {
    final _DSStickyHeaderControllerScope? scope = context
        .dependOnInheritedWidgetOfExactType<_DSStickyHeaderControllerScope>();
    return scope?.controller;
  }

  @override
  _DSDefaultStickyHeaderControllerState createState() =>
      _DSDefaultStickyHeaderControllerState();
}

class _DSDefaultStickyHeaderControllerState
    extends State<DSDefaultStickyHeaderController> {
  DSStickyHeaderController? _controller;

  @override
  void initState() {
    super.initState();
    _controller = DSStickyHeaderController();
  }

  @override
  void dispose() {
    _controller!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _DSStickyHeaderControllerScope(
      controller: _controller,
      child: widget.child,
    );
  }
}

class _DSStickyHeaderControllerScope extends InheritedWidget {
  const _DSStickyHeaderControllerScope({
    Key? key,
    this.controller,
    required Widget child,
  }) : super(key: key, child: child);

  final DSStickyHeaderController? controller;

  @override
  bool updateShouldNotify(_DSStickyHeaderControllerScope old) {
    return controller != old.controller;
  }
}

/// State describing how a sticky header is rendered.
@immutable
class DSSliverStickyHeaderState {
  ///
  const DSSliverStickyHeaderState({
    required this.scrollPercentage,
    required this.isPinned,
  });

  ///
  final double scrollPercentage;

  ///
  final bool isPinned;

  @override
  bool operator ==(dynamic other) {
    if (identical(this, other)) return true;
    if (other is! DSSliverStickyHeaderState) return false;
    final DSSliverStickyHeaderState typedOther = other;
    return scrollPercentage == typedOther.scrollPercentage &&
        isPinned == typedOther.isPinned;
  }

  @override
  int get hashCode {
    return hashValues(scrollPercentage, isPinned);
  }
}

/// A sliver that displays a header before its sliver.
/// The header scrolls off the viewport only when the sliver does.
///
/// Place this widget inside a [CustomScrollView] or similar.
class DSSliverStickyHeader extends RenderObjectWidget {
  /// Creates a sliver that displays the [header] before its [sliver], unless
  /// [overlapsContent] it's true.
  /// The [header] stays pinned when it hits the start of the viewport until
  /// the [sliver] scrolls off the viewport.
  ///
  /// The [overlapsContent] and [sticky] arguments must not be null.
  ///
  /// If a [DSStickyHeaderController] is not provided, then the value of
  /// [DSDefaultStickyHeaderController.of] will be used.
  const DSSliverStickyHeader({
    Key? key,
    this.header,
    this.sliver,
    this.overlapsContent = false,
    this.sticky = true,
    this.controller,
  }) : super(key: key);

  /// Creates a widget that builds the header of a [DSSliverStickyHeader]
  /// each time its scroll percentage changes.
  ///
  /// The [builder], [overlapsContent] and [sticky] arguments must not be null.
  ///
  /// If a [DSStickyHeaderController] is not provided, then the value of
  /// [DSDefaultStickyHeaderController.of] will be used.
  DSSliverStickyHeader.builder({
    Key? key,
    required DSSliverStickyHeaderWidgetBuilder builder,
    Widget? sliver,
    bool overlapsContent = false,
    bool sticky = true,
    DSStickyHeaderController? controller,
  }) : this(
          key: key,
          header: ValueLayoutBuilder<DSSliverStickyHeaderState>(
            builder: (context, constraints) =>
                builder(context, constraints.value),
          ),
          sliver: sliver,
          overlapsContent: overlapsContent,
          sticky: sticky,
          controller: controller,
        );

  /// The header to display before the sliver.
  final Widget? header;

  /// The sliver to display after the header.
  final Widget? sliver;

  /// Whether the header should be drawn on top of the sliver
  /// instead of before.
  final bool overlapsContent;

  /// Whether to stick the header.
  /// Defaults to true.
  final bool sticky;

  /// The controller used to interact with this sliver.
  ///
  /// If a [DSStickyHeaderController] is not provided, then the value of [DSDefaultStickyHeaderController.of]
  /// will be used.
  final DSStickyHeaderController? controller;

  @override
  DSRenderSliverStickyHeader createRenderObject(BuildContext context) {
    return DSRenderSliverStickyHeader(
      overlapsContent: overlapsContent,
      sticky: sticky,
      controller: controller ?? DSDefaultStickyHeaderController.of(context),
    );
  }

  @override
  DSSliverStickyHeaderRenderObjectElement createElement() =>
      DSSliverStickyHeaderRenderObjectElement(this);

  @override
  void updateRenderObject(
    BuildContext context,
    DSRenderSliverStickyHeader renderObject,
  ) {
    renderObject
      ..overlapsContent = overlapsContent
      ..sticky = sticky
      ..controller = controller ?? DSDefaultStickyHeaderController.of(context);
  }
}

///
class DSSliverStickyHeaderRenderObjectElement extends RenderObjectElement {
  /// Creates an element that uses the given widget as its configuration.
  DSSliverStickyHeaderRenderObjectElement(DSSliverStickyHeader widget)
      : super(widget);

  @override
  DSSliverStickyHeader get widget => super.widget as DSSliverStickyHeader;

  Element? _header;

  Element? _sliver;

  @override
  void visitChildren(ElementVisitor visitor) {
    if (_header != null) visitor(_header!);
    if (_sliver != null) visitor(_sliver!);
  }

  @override
  void forgetChild(Element child) {
    super.forgetChild(child);
    if (child == _header) _header = null;
    if (child == _sliver) _sliver = null;
  }

  @override
  void mount(Element? parent, dynamic newSlot) {
    super.mount(parent, newSlot);
    _header = updateChild(_header, widget.header, 0);
    _sliver = updateChild(_sliver, widget.sliver, 1);
  }

  @override
  void update(DSSliverStickyHeader newWidget) {
    super.update(newWidget);
    assert(widget == newWidget);
    _header = updateChild(_header, widget.header, 0);
    _sliver = updateChild(_sliver, widget.sliver, 1);
  }

  @override
  void insertRenderObjectChild(RenderObject child, int? slot) {
    final DSRenderSliverStickyHeader renderObject =
        this.renderObject as DSRenderSliverStickyHeader;
    if (slot == 0) renderObject.header = child as RenderBox?;
    if (slot == 1) renderObject.child = child as RenderSliver?;
    assert(renderObject == this.renderObject);
  }

  @override
  void moveRenderObjectChild(
      RenderObject child, dynamic slot, dynamic newSlot) {
    assert(false);
  }

  @override
  void removeRenderObjectChild(RenderObject child, dynamic slot) {
    final DSRenderSliverStickyHeader renderObject =
        this.renderObject as DSRenderSliverStickyHeader;
    if (renderObject.header == child) renderObject.header = null;
    if (renderObject.child == child) renderObject.child = null;
    assert(renderObject == this.renderObject);
  }
}
