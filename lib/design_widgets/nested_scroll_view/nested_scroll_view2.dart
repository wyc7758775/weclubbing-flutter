// import 'dart:async';
// import 'dart:math' as math;
//
// import 'package:flutter/gestures.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/painting.dart';
// import 'package:flutter/physics.dart';
// import 'package:flutter/rendering.dart';
// import 'package:flutter/scheduler.dart';
// import 'package:flutter/widgets.dart';
//
// import 'package:weclubbing/design_widgets/nested_scroll_view/nested_scroll_view_inner_scroll_position_key_widget.dart';
//
// /// 头部构建器类型
// typedef NestedScrollViewHeaderSliversBuilder = List<Widget> Function(
//     BuildContext context, bool innerBoxIsScrolled);
//
// /// TODO(extra): extra
// typedef NestedScrollViewPinnedHeaderSliverHeightBuilder = double Function();
//
// /// TODO(extra): extra
// typedef NestedScrollViewInnerScrollPositionKeyBuilder = Key Function();
//
// /// 嵌套滚动
// class NestedScrollView extends StatefulWidget {
//   ///
//   const NestedScrollView({
//     Key? key,
//     this.controller,
//     this.scrollDirection = Axis.vertical,
//     this.reverse = false,
//     this.physics,
//     this.innerScrollPositionKeyBuilder,
//     this.pinnedHeaderSliverHeightBuilder,
//     required this.headerSliverBuilder,
//     required this.body,
//     this.dragStartBehavior = DragStartBehavior.start,
//     this.floatHeaderSlivers = false,
//     this.clipBehavior = Clip.hardEdge,
//     this.restorationId,
//   })  : assert(scrollDirection != null),
//         assert(reverse != null),
//         assert(headerSliverBuilder != null),
//         assert(body != null),
//         assert(floatHeaderSlivers != null),
//         assert(clipBehavior != null),
//         super(key: key);
//
//   /// 外层滚动的控制器
//   final ScrollController? controller;
//
//   /// 滚动方向
//   final Axis scrollDirection;
//
//   /// 是否反转
//   final bool reverse;
//
//   /// 滚动动作
//   final ScrollPhysics? physics;
//
//   /// 头部构建器
//   final NestedScrollViewHeaderSliversBuilder headerSliverBuilder;
//
//   /// TODO(extra): extra
//   final NestedScrollViewPinnedHeaderSliverHeightBuilder?
//       pinnedHeaderSliverHeightBuilder;
//
//   /// TODO(extra): extra
//   final NestedScrollViewInnerScrollPositionKeyBuilder?
//       innerScrollPositionKeyBuilder;
//
//   /// 内容（内层滚动）
//   final Widget body;
//
//   /// {@macro flutter.widgets.scrollable.dragStartBehavior}
//   final DragStartBehavior dragStartBehavior;
//
//   /// 头部是否浮动
//   final bool floatHeaderSlivers;
//
//   /// TODO(absorber): absorber
//   /// {@macro flutter.widgets.Clip}
//   ///
//   /// Defaults to [Clip.hardEdge].
//   final Clip clipBehavior;
//
//   /// {@macro flutter.widgets.scrollable.restorationId}
//   final String? restorationId;
//
//   /// Returns the [SliverOverlapAbsorberHandle] of the nearest ancestor
//   /// [NestedScrollView].
//   ///
//   /// This is necessary to configure the [SliverOverlapAbsorber] and
//   /// [SliverOverlapInjector] widgets.
//   ///
//   /// For sample code showing how to use this method, see the [NestedScrollView]
//   /// documentation.
//   static SliverOverlapAbsorberHandle sliverOverlapAbsorberHandleFor(
//       BuildContext context) {
//     final _InheritedNestedScrollView target = context
//         .dependOnInheritedWidgetOfExactType<_InheritedNestedScrollView>();
//     assert(target != null,
//         'NestedScrollView.sliverOverlapAbsorberHandleFor must be called with a context that contains a NestedScrollView.');
//     return target.state._absorberHandle;
//   }
//
//   /// 构建 slivers，嵌套内容
//   List<Widget> _buildSlivers(BuildContext context,
//       ScrollController innerController, bool bodyIsScrolled) {
//     return <Widget>[
//       ...headerSliverBuilder(context, bodyIsScrolled),
//       SliverFillRemaining(
//         child: PrimaryScrollController(
//           controller: innerController,
//           child: body,
//         ),
//       ),
//     ];
//   }
//
//   @override
//   NestedScrollViewState createState() => NestedScrollViewState();
// }
//
// class NestedScrollViewState extends State<NestedScrollView> {
//   /// TODO(absorber): absorber
//   final SliverOverlapAbsorberHandle _absorberHandle =
//       SliverOverlapAbsorberHandle();
//
//   /// 内层滚动控制器
//   ScrollController get innerController => _coordinator._innerController;
//
//   /// 外层滚动控制器
//   ScrollController get outerController => _coordinator._outerController;
//
//   /// 滚动协调器
//   _NestedScrollCoordinator _coordinator;
//
//   /// 内层滚动位置列表
//   Iterable<_NestedScrollPosition> get innerScrollPositions =>
//       _coordinator.innerScrollPositions.cast<_NestedScrollPosition>();
//
//   /// 当前内层滚动位置（第一个）
//   _NestedScrollPosition get currentInnerPosition =>
//       _coordinator.currentInnerPositions.first;
//
//   /// 初始化状态
//   @override
//   void initState() {
//     super.initState();
//
//     /// 初始化协调器
//     _coordinator = _NestedScrollCoordinator(
//       this,
//       widget.controller,
//       _handleHasScrolledBodyChanged,
//
//       /// TODO(extra): extra
//       widget.pinnedHeaderSliverHeightBuilder,
//
//       /// TODO(extra): extra
//       widget.innerScrollPositionKeyBuilder,
//       widget.floatHeaderSlivers,
//     );
//   }
//
//   /// 结构更新
//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     _coordinator.setParent(widget.controller);
//   }
//
//   /// 更新
//   @override
//   void didUpdateWidget(NestedScrollView oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     if (oldWidget.controller != widget.controller)
//       _coordinator.setParent(widget.controller);
//   }
//
//   /// 销毁
//   @override
//   void dispose() {
//     _coordinator.dispose();
//     _coordinator = null;
//     super.dispose();
//   }
//
//   /// 中间变量，用来判断前后变化，从而更新当前视图
//   bool _lastHasScrolledBody;
//
//   /// 内层是否包含滚动元素回调，以更新当前视图
//   void _handleHasScrolledBodyChanged() {
//     if (!mounted) {
//       return;
//     }
//     final bool newHasScrolledBody = _coordinator.hasScrolledBody;
//     if (_lastHasScrolledBody != newHasScrolledBody) {
//       setState(() {});
//     }
//   }
//
//   /// 渲染
//   @override
//   Widget build(BuildContext context) {
//     /// 局部刷新
//     return _InheritedNestedScrollView(
//       state: this,
//       child: Builder(
//         builder: (BuildContext context) {
//           _lastHasScrolledBody = _coordinator.hasScrolledBody;
//           return _NestedScrollViewCustomScrollView(
//             dragStartBehavior: widget.dragStartBehavior,
//             scrollDirection: widget.scrollDirection,
//             reverse: widget.reverse,
//
//             /// TODO(physics): physics
//             physics: widget.physics != null
//                 ? widget.physics.applyTo(const BouncingScrollPhysics())
//                 : const BouncingScrollPhysics(),
//             // physics: widget.physics != null
//             //     ? widget.physics.applyTo(const ClampingScrollPhysics())
//             //     : const ClampingScrollPhysics(),
//             controller: _coordinator._outerController,
//             slivers: widget._buildSlivers(
//               context,
//               _coordinator._innerController,
//               _lastHasScrolledBody,
//             ),
//
//             /// TODO(absorber): absorber
//             handle: _absorberHandle,
//             clipBehavior: widget.clipBehavior,
//             restorationId: widget.restorationId,
//           );
//         },
//       ),
//     );
//   }
// }
//
// /// 外层滚动 CustomScrollView
// class _NestedScrollViewCustomScrollView extends CustomScrollView {
//   const _NestedScrollViewCustomScrollView({
//     @required Axis scrollDirection,
//     @required bool reverse,
//     @required ScrollPhysics physics,
//     @required ScrollController controller,
//     @required List<Widget> slivers,
//     @required this.handle,
//     @required Clip clipBehavior,
//     DragStartBehavior dragStartBehavior = DragStartBehavior.start,
//     String restorationId,
//   }) : super(
//           scrollDirection: scrollDirection,
//           reverse: reverse,
//           physics: physics,
//           controller: controller,
//           slivers: slivers,
//           dragStartBehavior: dragStartBehavior,
//           restorationId: restorationId,
//           clipBehavior: clipBehavior,
//         );
//
//   final SliverOverlapAbsorberHandle handle;
//
//   /// 构建视窗
//   @override
//   Widget buildViewport(
//     BuildContext context,
//     ViewportOffset offset,
//     AxisDirection axisDirection,
//     List<Widget> slivers,
//   ) {
//     assert(!shrinkWrap);
//     return NestedScrollViewViewport(
//       axisDirection: axisDirection,
//       offset: offset,
//       slivers: slivers,
//       handle: handle,
//       clipBehavior: clipBehavior,
//     );
//   }
// }
//
// /// 局部刷新控件
// class _InheritedNestedScrollView extends InheritedWidget {
//   const _InheritedNestedScrollView({
//     Key key,
//     @required this.state,
//     @required Widget child,
//   })  : assert(state != null),
//         assert(child != null),
//         super(key: key, child: child);
//
//   final NestedScrollViewState state;
//
//   @override
//   bool updateShouldNotify(_InheritedNestedScrollView old) => state != old.state;
// }
//
// /// 嵌套滚动指标 FixedScrollMetrics
// class _NestedScrollMetrics extends FixedScrollMetrics {
//   _NestedScrollMetrics({
//     @required double minScrollExtent,
//     @required double maxScrollExtent,
//     @required double pixels,
//     @required double viewportDimension,
//     @required AxisDirection axisDirection,
//     @required this.minRange,
//     @required this.maxRange,
//     @required this.correctionOffset,
//   }) : super(
//           minScrollExtent: minScrollExtent,
//           maxScrollExtent: maxScrollExtent,
//           pixels: pixels,
//           viewportDimension: viewportDimension,
//           axisDirection: axisDirection,
//         );
//
//   @override
//   _NestedScrollMetrics copyWith({
//     double minScrollExtent,
//     double maxScrollExtent,
//     double pixels,
//     double viewportDimension,
//     AxisDirection axisDirection,
//     double minRange,
//     double maxRange,
//     double correctionOffset,
//   }) {
//     return _NestedScrollMetrics(
//       minScrollExtent: minScrollExtent ?? this.minScrollExtent,
//       maxScrollExtent: maxScrollExtent ?? this.maxScrollExtent,
//       pixels: pixels ?? this.pixels,
//       viewportDimension: viewportDimension ?? this.viewportDimension,
//       axisDirection: axisDirection ?? this.axisDirection,
//       minRange: minRange ?? this.minRange,
//       maxRange: maxRange ?? this.maxRange,
//       correctionOffset: correctionOffset ?? this.correctionOffset,
//     );
//   }
//
//   /// 最小范围
//   final double minRange;
//
//   /// 最大范围
//   final double maxRange;
//
//   /// 偏移补偿
//   final double correctionOffset;
// }
//
// /// 嵌套滚动活动获取器类型
// typedef _NestedScrollActivityGetter = ScrollActivity Function(
//     _NestedScrollPosition position);
//
// /// 嵌套滚动协调器
// class _NestedScrollCoordinator
//     implements ScrollActivityDelegate, ScrollHoldController {
//   _NestedScrollCoordinator(
//     this._state,
//     this._parent,
//     this._onHasScrolledBodyChanged,
//     this.pinnedHeaderSliverHeightBuilder,
//     this.innerScrollPositionKeyBuilder,
//     this._floatHeaderSlivers,
//   ) {
//     /// 初始偏移
//     final double initialScrollOffset = _parent?.initialScrollOffset ?? 0.0;
//
//     /// 初始化外层滚动控制器
//     _outerController = _NestedScrollController(this,
//         initialScrollOffset: initialScrollOffset, debugLabel: 'outer');
//
//     /// 初始化内层滚动控制器
//     _innerController = _NestedScrollController(
//       this,
//       initialScrollOffset: 0.0,
//       debugLabel: 'inner',
//     );
//   }
//
//   final NestedScrollViewState _state;
//   ScrollController _parent;
//   final VoidCallback _onHasScrolledBodyChanged;
//   final NestedScrollViewPinnedHeaderSliverHeightBuilder
//       pinnedHeaderSliverHeightBuilder;
//   final NestedScrollViewInnerScrollPositionKeyBuilder
//       innerScrollPositionKeyBuilder;
//   final bool _floatHeaderSlivers;
//
//   /// 外层滚动控制器
//   _NestedScrollController _outerController;
//
//   /// 内层滚动控制器
//   _NestedScrollController _innerController;
//
//   /// 外层滚动位置
//   _NestedScrollPosition get _outerPosition {
//     if (!_outerController.hasClients) {
//       return null;
//     }
//     return _outerController.nestedPositions.single;
//   }
//
//   /// TODO 内层滚动位置列表
//   Iterable<ScrollPosition> get innerScrollPositions => _innerPositions;
//
//   /// TODO 内层滚动位置列表
//   Iterable<_NestedScrollPosition> get _innerPositions {
//     return _innerController.nestedPositions;
//   }
//
//   /// TODO 内层滚动位置列表
//   Iterable<_NestedScrollPosition> get currentInnerPositions =>
//       _currentInnerPositions;
//
//   /// TODO 内层滚动位置列表
//   Iterable<_NestedScrollPosition> get _currentInnerPositions {
//     return _innerController
//         .getCurrentNestedPositions(innerScrollPositionKeyBuilder);
//   }
//
//   /// 内层是否可滚动
//   bool get canScrollBody {
//     final _NestedScrollPosition outer = _outerPosition;
//     if (outer == null) {
//       return true;
//     }
//     return outer.haveDimensions && outer.extentAfter == 0.0;
//   }
//
//   /// 内层是否存在滚动元素
//   bool get hasScrolledBody {
//     for (final _NestedScrollPosition position in _currentInnerPositions) {
//       assert(position.minScrollExtent != null && position.physics != null);
//       if (position.pixels > position.minScrollExtent) {
//         return true;
//       }
//     }
//     return false;
//   }
//
//   /// TODO
//   void updateShadow() {
//     if (_onHasScrolledBodyChanged != null) {
//       _onHasScrolledBodyChanged();
//     }
//   }
//
//   /// 用户滚动方向
//   ScrollDirection get userScrollDirection => _userScrollDirection;
//   ScrollDirection _userScrollDirection = ScrollDirection.idle;
//
//   /// 更新用户滚动方向（内外滚动）
//   void updateUserScrollDirection(ScrollDirection value) {
//     assert(value != null);
//     if (userScrollDirection == value) {
//       return;
//     }
//     _userScrollDirection = value;
//     _outerPosition.didUpdateScrollDirection(value);
//     for (final _NestedScrollPosition position in _currentInnerPositions)
//       position.didUpdateScrollDirection(value);
//   }
//
//   /// 滚动拖拽控制器
//   ScrollDragController _currentDrag;
//
//   /// 绑定活动器
//   void beginActivity(ScrollActivity newOuterActivity,
//       _NestedScrollActivityGetter innerActivityGetter) {
//     _outerPosition.beginActivity(newOuterActivity);
//     bool scrolling = newOuterActivity.isScrolling;
//     for (final _NestedScrollPosition position in _currentInnerPositions) {
//       final ScrollActivity newInnerActivity = innerActivityGetter(position);
//       position.beginActivity(newInnerActivity);
//       scrolling = scrolling && newInnerActivity.isScrolling;
//     }
//     _currentDrag?.dispose();
//     _currentDrag = null;
//     if (!scrolling) {
//       updateUserScrollDirection(ScrollDirection.idle);
//     }
//   }
//
//   /// 滚动方向（外层）
//   @override
//   AxisDirection get axisDirection => _outerPosition.axisDirection;
//
//   /// 创建闲置活动器
//   static IdleScrollActivity _createIdleScrollActivity(
//       _NestedScrollPosition position) {
//     return IdleScrollActivity(position);
//   }
//
//   /// 闲置
//   @override
//   void goIdle() {
//     beginActivity(
//         _createIdleScrollActivity(_outerPosition), _createIdleScrollActivity);
//   }
//
//   /// 惯性滚动
//   @override
//   void goBallistic(double velocity) {
//     beginActivity(
//       createOuterBallisticScrollActivity(velocity),
//       (_NestedScrollPosition position) =>
//           createInnerBallisticScrollActivity(position, velocity),
//     );
//   }
//
//   /// 创建外层惯性滚动活动器
//   ScrollActivity createOuterBallisticScrollActivity(double velocity) {
//     _NestedScrollPosition innerPosition;
//     if (velocity != 0.0) {
//       for (final _NestedScrollPosition position in _currentInnerPositions) {
//         if (innerPosition != null) {
//           if (velocity > 0.0) {
//             if (innerPosition.pixels < position.pixels) {
//               continue;
//             }
//           } else {
//             assert(velocity < 0.0);
//             if (innerPosition.pixels > position.pixels) {
//               continue;
//             }
//           }
//         }
//         innerPosition = position;
//       }
//     }
//
//     if (innerPosition == null) {
//       // It's either just us or a velocity=0 situation.
//       return _outerPosition.createBallisticScrollActivity(
//         _outerPosition.physics
//             .createBallisticSimulation(_outerPosition, velocity),
//         mode: _NestedBallisticScrollActivityMode.independent,
//       );
//     }
//
//     final _NestedScrollMetrics metrics = _getMetrics(innerPosition, velocity);
//
//     return _outerPosition.createBallisticScrollActivity(
//       _outerPosition.physics.createBallisticSimulation(metrics, velocity),
//       mode: _NestedBallisticScrollActivityMode.outer,
//       metrics: metrics,
//     );
//   }
//
//   /// 创建内层惯性滚动活动器
//   @protected
//   ScrollActivity createInnerBallisticScrollActivity(
//       _NestedScrollPosition position, double velocity) {
//     return position.createBallisticScrollActivity(
//       position.physics.createBallisticSimulation(
//         velocity == 0
//             ? position as ScrollMetrics
//             : _getMetrics(position, velocity),
//         velocity,
//       ),
//       mode: _NestedBallisticScrollActivityMode.inner,
//     );
//   }
//
//   /// TODO
//   _NestedScrollMetrics _getMetrics(
//       _NestedScrollPosition innerPosition, double velocity) {
//     assert(innerPosition != null);
//     double pixels, minRange, maxRange, correctionOffset;
//     double extra = 0.0;
//     if (innerPosition.pixels == innerPosition.minScrollExtent) {
//       pixels = _outerPosition.pixels.clamp(
//               _outerPosition.minScrollExtent, _outerPosition.maxScrollExtent)
//           as double; // TODO(ianh): gracefully handle out-of-range outer positions
//       minRange = _outerPosition.minScrollExtent;
//       maxRange = _outerPosition.maxScrollExtent;
//       assert(minRange <= maxRange);
//       correctionOffset = 0.0;
//     } else {
//       assert(innerPosition.pixels != innerPosition.minScrollExtent);
//       if (innerPosition.pixels < innerPosition.minScrollExtent) {
//         pixels = innerPosition.pixels -
//             innerPosition.minScrollExtent +
//             _outerPosition.minScrollExtent;
//       } else {
//         assert(innerPosition.pixels > innerPosition.minScrollExtent);
//         pixels = innerPosition.pixels -
//             innerPosition.minScrollExtent +
//             _outerPosition.maxScrollExtent;
//       }
//       if ((velocity > 0.0) &&
//           (innerPosition.pixels > innerPosition.minScrollExtent)) {
//         // This handles going forward (fling up) and inner list is scrolled past
//         // zero. We want to grab the extra pixels immediately to shrink.
//         extra = _outerPosition.maxScrollExtent - _outerPosition.pixels;
//         assert(extra >= 0.0);
//         minRange = pixels;
//         maxRange = pixels + extra;
//         assert(minRange <= maxRange);
//         correctionOffset = _outerPosition.pixels - pixels;
//       } else if ((velocity < 0.0) &&
//           (innerPosition.pixels < innerPosition.minScrollExtent)) {
//         // This handles going backward (fling down) and inner list is
//         // underscrolled. We want to grab the extra pixels immediately to grow.
//         extra = _outerPosition.pixels - _outerPosition.minScrollExtent;
//         assert(extra >= 0.0);
//         minRange = pixels - extra;
//         maxRange = pixels;
//         assert(minRange <= maxRange);
//         correctionOffset = _outerPosition.pixels - pixels;
//       } else {
//         // This handles going forward (fling up) and inner list is
//         // underscrolled, OR, going backward (fling down) and inner list is
//         // scrolled past zero. We want to skip the pixels we don't need to grow
//         // or shrink over.
//         if (velocity > 0.0) {
//           // shrinking
//           extra = _outerPosition.minScrollExtent - _outerPosition.pixels;
//         } else if (velocity < 0.0) {
//           assert(velocity < 0.0);
//           // growing
//           extra = _outerPosition.pixels -
//               (_outerPosition.maxScrollExtent - _outerPosition.minScrollExtent);
//         } else {
//           extra = 0.0;
//         }
//         assert(extra <= 0.0);
//         minRange = _outerPosition.minScrollExtent;
//         maxRange = _outerPosition.maxScrollExtent + extra;
//         assert(minRange <= maxRange);
//         correctionOffset = 0.0;
//       }
//     }
//     return _NestedScrollMetrics(
//       minScrollExtent: _outerPosition.minScrollExtent,
//       maxScrollExtent: _outerPosition.maxScrollExtent +
//           innerPosition.maxScrollExtent -
//           innerPosition.minScrollExtent +
//           extra,
//       pixels: pixels,
//       viewportDimension: _outerPosition.viewportDimension,
//       axisDirection: _outerPosition.axisDirection,
//       minRange: minRange,
//       maxRange: maxRange,
//       correctionOffset: correctionOffset,
//     );
//   }
//
//   /// TODO
//   double unnestOffset(double value, _NestedScrollPosition source) {
//     if (source == _outerPosition)
//       return value.clamp(
//               _outerPosition.minScrollExtent, _outerPosition.maxScrollExtent)
//           as double;
//     if (value < source.minScrollExtent)
//       return value - source.minScrollExtent + _outerPosition.minScrollExtent;
//     return value - source.minScrollExtent + _outerPosition.maxScrollExtent;
//   }
//
//   /// TODO
//   double nestOffset(double value, _NestedScrollPosition target) {
//     if (target == _outerPosition)
//       return value.clamp(
//               _outerPosition.minScrollExtent, _outerPosition.maxScrollExtent)
//           as double;
//     if (value < _outerPosition.minScrollExtent)
//       return value - _outerPosition.minScrollExtent + target.minScrollExtent;
//     if (value > _outerPosition.maxScrollExtent)
//       return value - _outerPosition.maxScrollExtent + target.minScrollExtent;
//     return target.minScrollExtent;
//   }
//
//   /// TODO
//   void updateCanDrag() {
//     if (!_outerPosition.haveDimensions) {
//       return;
//     }
//     double maxInnerExtent = 0.0;
//     for (final _NestedScrollPosition position in _currentInnerPositions) {
//       if (!position.haveDimensions) {
//         return;
//       }
//       maxInnerExtent = math.max(
//           maxInnerExtent, position.maxScrollExtent - position.minScrollExtent);
//     }
//     _outerPosition.updateCanDrag(maxInnerExtent);
//   }
//
//   /// TODO
//   Future<void> animateTo(
//     double to, {
//     @required Duration duration,
//     @required Curve curve,
//   }) async {
//     final DrivenScrollActivity outerActivity =
//         _outerPosition.createDrivenScrollActivity(
//       nestOffset(to, _outerPosition),
//       duration,
//       curve,
//     );
//     final List<Future<void>> resultFutures = <Future<void>>[outerActivity.done];
//     beginActivity(
//       outerActivity,
//       (_NestedScrollPosition position) {
//         final DrivenScrollActivity innerActivity =
//             position.createDrivenScrollActivity(
//           nestOffset(to, position),
//           duration,
//           curve,
//         );
//         resultFutures.add(innerActivity.done);
//         return innerActivity;
//       },
//     );
//     await Future.wait<void>(resultFutures);
//   }
//
//   /// TODO
//   void jumpTo(double to) {
//     goIdle();
//     _outerPosition.localJumpTo(nestOffset(to, _outerPosition));
//     for (final _NestedScrollPosition position in _currentInnerPositions)
//       position.localJumpTo(nestOffset(to, position));
//     goBallistic(0.0);
//   }
//
//   void pointerScroll(double delta) {
//     assert(delta != 0.0);
//
//     goIdle();
//     updateUserScrollDirection(
//         delta < 0.0 ? ScrollDirection.forward : ScrollDirection.reverse);
//
//     if (_innerPositions.isEmpty) {
//       // Does not enter overscroll.
//       _outerPosition!.applyClampedPointerSignalUpdate(delta);
//     } else if (delta > 0.0) {
//       // Dragging "up" - delta is positive
//       // Prioritize getting rid of any inner overscroll, and then the outer
//       // view, so that the app bar will scroll out of the way asap.
//       double outerDelta = delta;
//       for (final _NestedScrollPosition position in _innerPositions) {
//         if (position.pixels < 0.0) {
//           // This inner position is in overscroll.
//           final double potentialOuterDelta =
//               position.applyClampedPointerSignalUpdate(delta);
//           // In case there are multiple positions in varying states of
//           // overscroll, the first to 'reach' the outer view above takes
//           // precedence.
//           outerDelta = math.max(outerDelta, potentialOuterDelta);
//         }
//       }
//       if (outerDelta != 0.0) {
//         final double innerDelta =
//             _outerPosition!.applyClampedPointerSignalUpdate(outerDelta);
//         if (innerDelta != 0.0) {
//           for (final _NestedScrollPosition position in _innerPositions)
//             position.applyClampedPointerSignalUpdate(innerDelta);
//         }
//       }
//     } else {
//       // Dragging "down" - delta is negative
//       double innerDelta = delta;
//       // Apply delta to the outer header first if it is configured to float.
//       if (_floatHeaderSlivers)
//         innerDelta = _outerPosition!.applyClampedPointerSignalUpdate(delta);
//
//       if (innerDelta != 0.0) {
//         // Apply the innerDelta, if we have not floated in the outer scrollable,
//         // any leftover delta after this will be passed on to the outer
//         // scrollable by the outerDelta.
//         double outerDelta = 0.0; // it will go negative if it changes
//         for (final _NestedScrollPosition position in _innerPositions) {
//           final double overscroll =
//               position.applyClampedPointerSignalUpdate(innerDelta);
//           outerDelta = math.min(outerDelta, overscroll);
//         }
//         if (outerDelta != 0.0)
//           _outerPosition!.applyClampedPointerSignalUpdate(outerDelta);
//       }
//     }
//     goBallistic(0.0);
//   }
//
//   /// TODO
//   @override
//   double setPixels(double newPixels) {
//     assert(false);
//     return 0.0;
//   }
//
//   /// TODO
//   ScrollHoldController hold(VoidCallback holdCancelCallback) {
//     beginActivity(
//       HoldScrollActivity(
//           delegate: _outerPosition, onHoldCanceled: holdCancelCallback),
//       (_NestedScrollPosition position) =>
//           HoldScrollActivity(delegate: position),
//     );
//     return this;
//   }
//
//   /// TODO
//   @override
//   void cancel() {
//     goBallistic(0.0);
//   }
//
//   /// TODO
//   Drag drag(DragStartDetails details, VoidCallback dragCancelCallback) {
//     final ScrollDragController drag = ScrollDragController(
//       delegate: this,
//       details: details,
//       onDragCanceled: dragCancelCallback,
//     );
//     beginActivity(
//       DragScrollActivity(_outerPosition, drag),
//       (_NestedScrollPosition position) => DragScrollActivity(position, drag),
//     );
//     assert(_currentDrag == null);
//     _currentDrag = drag;
//     return drag;
//   }
//
//   /// 获取真实滚动偏移
//   @override
//   void applyUserOffset(double delta) {
//     /// 更新滚动方向
//     updateUserScrollDirection(
//         delta > 0.0 ? ScrollDirection.forward : ScrollDirection.reverse);
//     assert(delta != 0.0);
//
//     // 内层无滚动，外层整体滚动
//     if (_innerPositions.isEmpty) {
//       _outerPosition.applyFullDragUpdate(delta);
//     }
//     // 向上滚动
//     else if (delta < 0.0) {
//       double outerDelta = delta;
//       // 内层弹性滚动
//       for (final _NestedScrollPosition position in _currentInnerPositions) {
//         // 若当前内层向上滚动且处于超出正常滚动状态
//         if (position.pixels < 0.0) {
//           // 此时为弹性滚动
//           final double potentialOuterDelta =
//               position.applyClampedDragUpdate(delta);
//           // 外层滚动以内层最大位置为准（大于或等于0）
//           outerDelta = math.max(outerDelta, potentialOuterDelta);
//         }
//       }
//       if (outerDelta != 0.0) {
//         // 外层弹性滚动
//         final double innerDelta =
//             _outerPosition.applyClampedDragUpdate(outerDelta);
//         // 内层滚动
//         if (innerDelta != 0.0) {
//           for (final _NestedScrollPosition position in _currentInnerPositions)
//             position.applyFullDragUpdate(innerDelta);
//         }
//       }
//     }
//     // 向下滚动
//     else {
//       double innerDelta = delta;
//       // 如果头部浮动，则首先将delta应用于外层
//       if (_floatHeaderSlivers) {
//         innerDelta = _outerPosition.applyClampedDragUpdate(delta);
//       }
//
//       if (innerDelta != 0.0) {
//         double outerDelta = 0.0; // it will go positive if it changes
//         final List<double> overscrolls = <double>[];
//
//         final List<_NestedScrollPosition> innerPositions =
//             _currentInnerPositions.toList();
//
//         // 内层弹性滚动
//         for (final _NestedScrollPosition position in innerPositions) {
//           final double overscroll = position.applyClampedDragUpdate(delta);
//           outerDelta = overscroll;
//           // outerDelta = math.max(outerDelta, overscroll);
//           overscrolls.add(overscroll);
//         }
//         if (outerDelta != 0.0) {
//           // outerDelta -= _outerPosition.applyFullDragUpdate(outerDelta);
//           outerDelta -= _outerPosition.applyClampedDragUpdate(outerDelta);
//         }
//
//         for (int i = 0; i < innerPositions.length; ++i) {
//           final double remainingDelta = overscrolls[i] - outerDelta;
//           if (remainingDelta > 0.0)
//             innerPositions[i].applyFullDragUpdate(remainingDelta);
//         }
//       }
//     }
//   }
//
//   void setParent(ScrollController value) {
//     _parent = value;
//     updateParent();
//   }
//
//   void updateParent() {
//     _outerPosition
//         ?.setParent(_parent ?? PrimaryScrollController.of(_state.context));
//   }
//
//   @mustCallSuper
//   void dispose() {
//     _currentDrag?.dispose();
//     _currentDrag = null;
//     _outerController.dispose();
//     _innerController.dispose();
//   }
//
//   @override
//   String toString() =>
//       '${objectRuntimeType(this, '_NestedScrollCoordinator')}(outer=$_outerController; inner=$_innerController)';
// }
//
// class _NestedScrollController extends ScrollController {
//   _NestedScrollController(
//     this.coordinator, {
//     double initialScrollOffset = 0.0,
//     String debugLabel,
//   }) : super(initialScrollOffset: initialScrollOffset, debugLabel: debugLabel) {
//     if (debugLabel == 'inner') {
//       scrollPositionKeyMap = <Key, _NestedScrollPosition>{};
//     }
//   }
//
//   /// 嵌套滚动协调器
//   final _NestedScrollCoordinator coordinator;
//
//   /// 嵌套滚动位置map对象
//   Map<Key, _NestedScrollPosition> scrollPositionKeyMap;
//
//   /// 创建滚动位置
//   @override
//   ScrollPosition createScrollPosition(
//     ScrollPhysics physics,
//     ScrollContext context,
//     ScrollPosition oldPosition,
//   ) {
//     return _NestedScrollPosition(
//       coordinator: coordinator,
//       physics: physics,
//       context: context,
//       initialPixels: initialScrollOffset,
//       oldPosition: oldPosition,
//       debugLabel: debugLabel,
//     );
//   }
//
//   @override
//   void attach(ScrollPosition position) {
//     assert(position is _NestedScrollPosition);
//
//     super.attach(position);
//     attachScrollPositionKey(position as _NestedScrollPosition);
//     coordinator.updateParent();
//     coordinator.updateCanDrag();
//     position.addListener(_scheduleUpdateShadow);
//     _scheduleUpdateShadow();
//   }
//
//   @override
//   void detach(ScrollPosition position) {
//     assert(position is _NestedScrollPosition);
//     position.removeListener(_scheduleUpdateShadow);
//     super.detach(position);
//     detachScrollPositionKey(position as _NestedScrollPosition);
//     _scheduleUpdateShadow();
//   }
//
//   void _scheduleUpdateShadow() {
//     SchedulerBinding.instance.addPostFrameCallback((Duration timeStamp) {
//       coordinator.updateShadow();
//     });
//   }
//
//   Iterable<_NestedScrollPosition> get nestedPositions sync* {
//     // TODO(vegorov): use instance method version of castFrom when it is available.
//     yield* Iterable.castFrom<ScrollPosition, _NestedScrollPosition>(positions);
//   }
//
//   // TODO
//   Iterable<_NestedScrollPosition> getCurrentNestedPositions(
//       NestedScrollViewInnerScrollPositionKeyBuilder
//           innerScrollPositionKeyBuilder) {
//     if (innerScrollPositionKeyBuilder != null &&
//         scrollPositionKeyMap.length > 1) {
//       final Key key = innerScrollPositionKeyBuilder();
//       if (scrollPositionKeyMap.containsKey(key)) {
//         return <_NestedScrollPosition>[scrollPositionKeyMap[key]];
//       } else {
//         return nestedPositions;
//       }
//     }
//     return nestedPositions;
//   }
//
//   /// 重置滚动位置key
//   void resetScrollPositionKey() {
//     nestedPositions.forEach(attachScrollPositionKey);
//   }
//
//   /// 重置滚动位置key
//   void attachScrollPositionKey(_NestedScrollPosition position) {
//     if (position != null && scrollPositionKeyMap != null) {
//       final Key key = position.setScrollPositionKey();
//       if (key != null) {
//         if (!scrollPositionKeyMap.containsKey(key)) {
//           scrollPositionKeyMap[key] = position;
//         } else if (scrollPositionKeyMap[key] != position) {
//           position.clearScrollPositionKey();
//           Future<void>.delayed(const Duration(milliseconds: 500), () {
//             attachScrollPositionKey(position);
//           });
//         }
//       }
//     }
//   }
//
//   void detachScrollPositionKey(_NestedScrollPosition position) {
//     if (position != null &&
//         scrollPositionKeyMap != null &&
//         position.key != null &&
//         scrollPositionKeyMap.containsKey(position.key)) {
//       scrollPositionKeyMap.remove(position.key);
//       position.clearScrollPositionKey();
//     }
//   }
// }
//
// /// 嵌套滚动位置
// class _NestedScrollPosition extends ScrollPosition
//     implements ScrollActivityDelegate {
//   _NestedScrollPosition({
//     @required ScrollPhysics physics,
//     @required ScrollContext context,
//     double initialPixels = 0.0,
//     ScrollPosition oldPosition,
//     String debugLabel,
//     @required this.coordinator,
//   }) : super(
//           physics: physics,
//           context: context,
//           oldPosition: oldPosition,
//           debugLabel: debugLabel,
//         ) {
//     if (pixels == null && initialPixels != null) {
//       correctPixels(initialPixels);
//     }
//     if (activity == null) {
//       goIdle();
//     }
//     assert(activity != null);
//     saveScrollOffset(); // in case we didn't restore but could, so that we don't restore it later
//   }
//
//   /// 嵌套滚动协调器
//   final _NestedScrollCoordinator coordinator;
//
//   TickerProvider get vsync => context.vsync;
//
//   /// 滚动控制器
//   ScrollController _parent;
//   Key _key;
//   Key get key {
//     return _key;
//   }
//
//   void setParent(ScrollController value) {
//     _parent?.detach(this);
//     _parent = value;
//     _parent?.attach(this);
//   }
//
//   /// 滚动方向
//   @override
//   AxisDirection get axisDirection => context.axisDirection;
//
//   @override
//   void absorb(ScrollPosition other) {
//     super.absorb(other);
//     activity.updateDelegate(this);
//   }
//
//   @override
//   void restoreScrollOffset() {
//     if (coordinator.canScrollBody) {
//       super.restoreScrollOffset();
//     }
//   }
//
//   @override
//   bool applyContentDimensions(double minScrollExtent, double maxScrollExtent) {
//     if (debugLabel == 'outer' &&
//         coordinator.pinnedHeaderSliverHeightBuilder != null) {
//       maxScrollExtent =
//           maxScrollExtent - coordinator.pinnedHeaderSliverHeightBuilder();
//       maxScrollExtent = math.max(0.0, maxScrollExtent);
//     }
//     return super.applyContentDimensions(minScrollExtent, maxScrollExtent);
//   }
//
//   Key setScrollPositionKey() {
//     final NestedScrollViewInnerScrollPositionKeyWidget keyWidget =
//         (context as ScrollableState)?.context?.findAncestorWidgetOfExactType<
//             NestedScrollViewInnerScrollPositionKeyWidget>();
//     _key = keyWidget?.scrollPositionKey;
//     return _key;
//   }
//
//   void clearScrollPositionKey() {
//     _key = null;
//   }
//
//   /// 根据阻力（弹性）更新位置
//   double applyClampedDragUpdate(double delta) {
//     assert(delta != 0.0);
//     final double min =
//         delta < 0.0 ? -double.infinity : math.min(minScrollExtent, pixels);
//     final double max =
//         delta > 0.0 ? double.infinity : math.max(maxScrollExtent, pixels);
//     final double oldPixels = pixels;
//     final double newPixels = (pixels - delta).clamp(min, max) as double;
//     final double clampedDelta = newPixels - pixels;
//     if (clampedDelta == 0.0) {
//       return delta;
//     }
//     final double overscroll = physics.applyBoundaryConditions(this, newPixels);
//     final double actualNewPixels = newPixels - overscroll;
//     final double offset = actualNewPixels - oldPixels;
//     if (offset != 0.0) {
//       forcePixels(actualNewPixels);
//       didUpdateScrollPositionBy(offset);
//     }
//     return delta + offset;
//   }
//
//   /// 全量更新位置
//   double applyFullDragUpdate(double delta) {
//     assert(delta != 0.0);
//     final double oldPixels = pixels;
//     final double newPixels =
//         pixels - physics.applyPhysicsToUserOffset(this, delta);
//     if (oldPixels == newPixels) return 0.0;
//     final double overscroll = physics.applyBoundaryConditions(this, newPixels);
//     final double actualNewPixels = newPixels - overscroll;
//     if (actualNewPixels != oldPixels) {
//       forcePixels(actualNewPixels);
//       didUpdateScrollPositionBy(actualNewPixels - oldPixels);
//     }
//     if (overscroll != 0.0) {
//       didOverscrollBy(overscroll);
//       return overscroll;
//     }
//     return 0.0;
//   }
//
//   double applyClampedPointerSignalUpdate(double delta) {
//     assert(delta != 0.0);
//     final double min =
//         delta > 0.0 ? -double.infinity : math.min(minScrollExtent, pixels);
//     final double max =
//         delta < 0.0 ? double.infinity : math.max(maxScrollExtent, pixels);
//     final double newPixels = (pixels + delta).clamp(min, max) as double;
//     final double clampedDelta = newPixels - pixels;
//     if (clampedDelta == 0.0) {
//       return delta;
//     }
//     forcePixels(newPixels);
//     didUpdateScrollPositionBy(clampedDelta);
//     return delta - clampedDelta;
//   }
//
//   @override
//   ScrollDirection get userScrollDirection => coordinator.userScrollDirection;
//
//   DrivenScrollActivity createDrivenScrollActivity(
//       double to, Duration duration, Curve curve) {
//     return DrivenScrollActivity(
//       this,
//       from: pixels,
//       to: to,
//       duration: duration,
//       curve: curve,
//       vsync: vsync,
//     );
//   }
//
//   @override
//   double applyUserOffset(double delta) {
//     assert(false);
//     return 0.0;
//   }
//
//   /// 闲置
//   @override
//   void goIdle() {
//     beginActivity(IdleScrollActivity(this));
//   }
//
//   /// 惯性滚动
//   @override
//   void goBallistic(double velocity) {
//     Simulation simulation;
//     if (velocity != 0.0 || outOfRange)
//       simulation = physics.createBallisticSimulation(this, velocity);
//     beginActivity(createBallisticScrollActivity(
//       simulation,
//       mode: _NestedBallisticScrollActivityMode.independent,
//     ));
//   }
//
//   /// 创建惯性滚动活动器
//   ScrollActivity createBallisticScrollActivity(
//     Simulation simulation, {
//     @required _NestedBallisticScrollActivityMode mode,
//     _NestedScrollMetrics metrics,
//   }) {
//     if (simulation == null) {
//       return IdleScrollActivity(this);
//     }
//     assert(mode != null);
//     switch (mode) {
//       case _NestedBallisticScrollActivityMode.outer:
//         assert(metrics != null);
//         if (metrics.minRange == metrics.maxRange)
//           return IdleScrollActivity(this);
//         return _NestedOuterBallisticScrollActivity(
//             coordinator, this, metrics, simulation, context.vsync);
//       case _NestedBallisticScrollActivityMode.inner:
//         return _NestedInnerBallisticScrollActivity(
//             coordinator, this, simulation, context.vsync);
//       case _NestedBallisticScrollActivityMode.independent:
//         return BallisticScrollActivity(this, simulation, context.vsync);
//     }
//     return null;
//   }
//
//   @override
//   Future<void> animateTo(
//     double to, {
//     @required Duration duration,
//     @required Curve curve,
//   }) {
//     return coordinator.animateTo(coordinator.unnestOffset(to, this),
//         duration: duration, curve: curve);
//   }
//
//   @override
//   void jumpTo(double value) {
//     return coordinator.jumpTo(coordinator.unnestOffset(value, this));
//   }
//
//   @override
//   void pointerScroll(double delta) {
//     return coordinator.pointerScroll(delta);
//   }
//
//   @override
//   void jumpToWithoutSettling(double value) {
//     assert(false);
//   }
//
//   void localJumpTo(double value) {
//     if (pixels != value) {
//       final double oldPixels = pixels;
//       forcePixels(value);
//       didStartScroll();
//       didUpdateScrollPositionBy(pixels - oldPixels);
//       didEndScroll();
//     }
//   }
//
//   @override
//   void applyNewDimensions() {
//     super.applyNewDimensions();
//     coordinator.updateCanDrag();
//   }
//
//   void updateCanDrag(double totalExtent) {
//     context.setCanDrag(totalExtent > (viewportDimension - maxScrollExtent) ||
//         minScrollExtent != maxScrollExtent);
//   }
//
//   @override
//   ScrollHoldController hold(VoidCallback holdCancelCallback) {
//     return coordinator.hold(holdCancelCallback);
//   }
//
//   @override
//   Drag drag(DragStartDetails details, VoidCallback dragCancelCallback) {
//     return coordinator.drag(details, dragCancelCallback);
//   }
//
//   @override
//   void dispose() {
//     _parent?.detach(this);
//     super.dispose();
//   }
// }
//
// /// 嵌套惯性滚动活动器类型
// enum _NestedBallisticScrollActivityMode {
//   // 外层
//   outer,
//   // 内层
//   inner,
//   // 独立
//   independent,
// }
//
// /// 内层嵌套惯性滚动活动器
// class _NestedInnerBallisticScrollActivity extends BallisticScrollActivity {
//   _NestedInnerBallisticScrollActivity(
//     this.coordinator,
//     _NestedScrollPosition position,
//     Simulation simulation,
//     TickerProvider vsync,
//   ) : super(position, simulation, vsync);
//
//   /// 嵌套滚动协调器
//   final _NestedScrollCoordinator coordinator;
//
//   /// 代理
//   @override
//   _NestedScrollPosition get delegate => super.delegate as _NestedScrollPosition;
//
//   /// 重置活动器
//   @override
//   void resetActivity() {
//     delegate.beginActivity(
//         coordinator.createInnerBallisticScrollActivity(delegate, velocity));
//   }
//
//   /// 应用新的尺寸
//   @override
//   void applyNewDimensions() {
//     delegate.beginActivity(
//         coordinator.createInnerBallisticScrollActivity(delegate, velocity));
//   }
//
//   /// 移动到
//   @override
//   bool applyMoveTo(double value) {
//     return super.applyMoveTo(coordinator.nestOffset(value, delegate));
//   }
// }
//
// /// 外层嵌套惯性滚动活动器
// class _NestedOuterBallisticScrollActivity extends BallisticScrollActivity {
//   _NestedOuterBallisticScrollActivity(
//     this.coordinator,
//     _NestedScrollPosition position,
//     this.metrics,
//     Simulation simulation,
//     TickerProvider vsync,
//   )   : assert(metrics.minRange != metrics.maxRange),
//         assert(metrics.maxRange > metrics.minRange),
//         super(position, simulation, vsync);
//
//   /// 嵌套滚动协调器
//   final _NestedScrollCoordinator coordinator;
//
//   /// 嵌套滚动指标
//   final _NestedScrollMetrics metrics;
//
//   /// 代理
//   @override
//   _NestedScrollPosition get delegate => super.delegate as _NestedScrollPosition;
//
//   /// 重置活动器
//   @override
//   void resetActivity() {
//     delegate.beginActivity(
//         coordinator.createOuterBallisticScrollActivity(velocity));
//   }
//
//   /// 应用新的尺寸
//   @override
//   void applyNewDimensions() {
//     delegate.beginActivity(
//         coordinator.createOuterBallisticScrollActivity(velocity));
//   }
//
//   /// 移动到
//   @override
//   bool applyMoveTo(double value) {
//     // print(value);
//     // return super.applyMoveTo(coordinator.nestOffset(value, delegate));
//     bool done = false;
//     if (velocity > 0.0) {
//       if (value < metrics.minRange) {
//         return true;
//       }
//       if (value > metrics.maxRange) {
//         value = metrics.maxRange;
//         done = true;
//       }
//     } else if (velocity < 0.0) {
//       if (value > metrics.maxRange) {
//         return true;
//       }
//       if (value < metrics.minRange) {
//         value = metrics.minRange;
//         done = true;
//       }
//     } else {
//       value = value.clamp(metrics.minRange, metrics.maxRange) as double;
//       done = true;
//     }
//     final bool result = super.applyMoveTo(value + metrics.correctionOffset);
//     assert(result);
//     return !done;
//   }
//
//   @override
//   String toString() {
//     return '${objectRuntimeType(this, '_NestedOuterBallisticScrollActivity')}(${metrics.minRange} .. ${metrics.maxRange}; correcting by ${metrics.correctionOffset})';
//   }
// }
//
// class SliverOverlapAbsorberHandle extends ChangeNotifier {
//   /// 计数器
//   int _writers = 0;
//
//   double get layoutExtent => _layoutExtent;
//   double _layoutExtent;
//
//   double get scrollExtent => _scrollExtent;
//   double _scrollExtent;
//
//   /// 设置范围
//   void _setExtents(double layoutValue, double scrollValue) {
//     assert(
//       _writers == 1,
//       'Multiple RenderSliverOverlapAbsorbers have been provided the same SliverOverlapAbsorberHandle.',
//     );
//     _layoutExtent = layoutValue;
//     _scrollExtent = scrollValue;
//   }
//
//   /// 标记需要布局
//   void _markNeedsLayout() => notifyListeners();
//
//   @override
//   String toString() {
//     String extra;
//     switch (_writers) {
//       case 0:
//         extra = ', orphan';
//         break;
//       case 1:
//         // normal case
//         break;
//       default:
//         extra = ', $_writers WRITERS ASSIGNED';
//         break;
//     }
//     return '${objectRuntimeType(this, 'SliverOverlapAbsorberHandle')}($layoutExtent$extra)';
//   }
// }
//
// class SliverOverlapAbsorber extends SingleChildRenderObjectWidget {
//   const SliverOverlapAbsorber({
//     Key key,
//     @required this.handle,
//     Widget sliver,
//   })  : assert(handle != null),
//         super(key: key, child: sliver);
//
//   final SliverOverlapAbsorberHandle handle;
//
//   /// 创建渲染对象
//   @override
//   RenderSliverOverlapAbsorber createRenderObject(BuildContext context) {
//     return RenderSliverOverlapAbsorber(
//       handle: handle,
//     );
//   }
//
//   /// 更新渲染对象
//   @override
//   void updateRenderObject(
//       BuildContext context, RenderSliverOverlapAbsorber renderObject) {
//     renderObject.handle = handle;
//   }
//
//   @override
//   void debugFillProperties(DiagnosticPropertiesBuilder properties) {
//     super.debugFillProperties(properties);
//     properties.add(
//         DiagnosticsProperty<SliverOverlapAbsorberHandle>('handle', handle));
//   }
// }
//
// class RenderSliverOverlapAbsorber extends RenderSliver
//     with RenderObjectWithChildMixin<RenderSliver> {
//   RenderSliverOverlapAbsorber({
//     @required SliverOverlapAbsorberHandle handle,
//     RenderSliver sliver,
//   })  : assert(handle != null),
//         _handle = handle {
//     child = sliver;
//   }
//
//   SliverOverlapAbsorberHandle get handle => _handle;
//   SliverOverlapAbsorberHandle _handle;
//   set handle(SliverOverlapAbsorberHandle value) {
//     assert(value != null);
//     if (handle == value) return;
//     if (attached) {
//       handle._writers -= 1;
//       value._writers += 1;
//       value._setExtents(handle.layoutExtent, handle.scrollExtent);
//     }
//     _handle = value;
//   }
//
//   @override
//   void attach(PipelineOwner owner) {
//     super.attach(owner);
//     handle._writers += 1;
//   }
//
//   @override
//   void detach() {
//     handle._writers -= 1;
//     super.detach();
//   }
//
//   /// 布局
//   @override
//   void performLayout() {
//     assert(
//       handle._writers == 1,
//       'A SliverOverlapAbsorberHandle cannot be passed to multiple RenderSliverOverlapAbsorber objects at the same time.',
//     );
//     if (child == null) {
//       geometry = const SliverGeometry();
//       return;
//     }
//     child.layout(constraints, parentUsesSize: true);
//     final SliverGeometry childLayoutGeometry = child.geometry;
//     geometry = SliverGeometry(
//       scrollExtent: childLayoutGeometry.scrollExtent -
//           childLayoutGeometry.maxScrollObstructionExtent,
//       paintExtent: childLayoutGeometry.paintExtent,
//       paintOrigin: childLayoutGeometry.paintOrigin,
//       layoutExtent: math.max(
//           0,
//           childLayoutGeometry.paintExtent -
//               childLayoutGeometry.maxScrollObstructionExtent),
//       maxPaintExtent: childLayoutGeometry.maxPaintExtent,
//       maxScrollObstructionExtent:
//           childLayoutGeometry.maxScrollObstructionExtent,
//       hitTestExtent: childLayoutGeometry.hitTestExtent,
//       visible: childLayoutGeometry.visible,
//       hasVisualOverflow: childLayoutGeometry.hasVisualOverflow,
//       scrollOffsetCorrection: childLayoutGeometry.scrollOffsetCorrection,
//     );
//     handle._setExtents(
//       childLayoutGeometry.maxScrollObstructionExtent,
//       childLayoutGeometry.maxScrollObstructionExtent,
//     );
//   }
//
//   /// 绘画变换
//   @override
//   void applyPaintTransform(RenderObject child, Matrix4 transform) {
//     // child is always at our origin
//   }
//
//   /// 测试
//   @override
//   bool hitTestChildren(SliverHitTestResult result,
//       {@required double mainAxisPosition, @required double crossAxisPosition}) {
//     if (child != null)
//       return child.hitTest(
//         result,
//         mainAxisPosition: mainAxisPosition,
//         crossAxisPosition: crossAxisPosition,
//       );
//     return false;
//   }
//
//   /// 绘画
//   @override
//   void paint(PaintingContext context, Offset offset) {
//     if (child != null) {
//       context.paintChild(child, offset);
//     }
//   }
//
//   @override
//   void debugFillProperties(DiagnosticPropertiesBuilder properties) {
//     super.debugFillProperties(properties);
//     properties.add(
//         DiagnosticsProperty<SliverOverlapAbsorberHandle>('handle', handle));
//   }
// }
//
// class SliverOverlapInjector extends SingleChildRenderObjectWidget {
//   const SliverOverlapInjector({
//     Key key,
//     @required this.handle,
//     Widget sliver,
//   })  : assert(handle != null),
//         super(key: key, child: sliver);
//
//   final SliverOverlapAbsorberHandle handle;
//
//   /// 创建渲染对象
//   @override
//   RenderSliverOverlapInjector createRenderObject(BuildContext context) {
//     return RenderSliverOverlapInjector(
//       handle: handle,
//     );
//   }
//
//   /// 更新渲染对象
//   @override
//   void updateRenderObject(
//       BuildContext context, RenderSliverOverlapInjector renderObject) {
//     renderObject.handle = handle;
//   }
//
//   @override
//   void debugFillProperties(DiagnosticPropertiesBuilder properties) {
//     super.debugFillProperties(properties);
//     properties.add(
//         DiagnosticsProperty<SliverOverlapAbsorberHandle>('handle', handle));
//   }
// }
//
// class RenderSliverOverlapInjector extends RenderSliver {
//   RenderSliverOverlapInjector({
//     @required SliverOverlapAbsorberHandle handle,
//   })  : assert(handle != null),
//         _handle = handle;
//
//   double _currentLayoutExtent;
//   double _currentMaxExtent;
//
//   SliverOverlapAbsorberHandle get handle => _handle;
//   SliverOverlapAbsorberHandle _handle;
//
//   set handle(SliverOverlapAbsorberHandle value) {
//     assert(value != null);
//     if (handle == value) {
//       return;
//     }
//     if (attached) {
//       handle.removeListener(markNeedsLayout);
//     }
//     _handle = value;
//     if (attached) {
//       handle.addListener(markNeedsLayout);
//       if (handle.layoutExtent != _currentLayoutExtent ||
//           handle.scrollExtent != _currentMaxExtent) markNeedsLayout();
//     }
//   }
//
//   @override
//   void attach(PipelineOwner owner) {
//     super.attach(owner);
//     handle.addListener(markNeedsLayout);
//     if (handle.layoutExtent != _currentLayoutExtent ||
//         handle.scrollExtent != _currentMaxExtent) markNeedsLayout();
//   }
//
//   @override
//   void detach() {
//     handle.removeListener(markNeedsLayout);
//     super.detach();
//   }
//
//   /// 布局
//   @override
//   void performLayout() {
//     _currentLayoutExtent = handle.layoutExtent;
//     _currentMaxExtent = handle.layoutExtent;
//     final double clampedLayoutExtent = math.min(
//       _currentLayoutExtent - constraints.scrollOffset,
//       constraints.remainingPaintExtent,
//     );
//     geometry = SliverGeometry(
//       scrollExtent: _currentLayoutExtent,
//       paintExtent: math.max(0.0, clampedLayoutExtent),
//       maxPaintExtent: _currentMaxExtent,
//     );
//   }
//
//   /// 调试绘画
//   @override
//   void debugPaint(PaintingContext context, Offset offset) {
//     assert(() {
//       if (debugPaintSizeEnabled) {
//         final Paint paint = Paint()
//           ..color = const Color(0xFFCC9933)
//           ..strokeWidth = 3.0
//           ..style = PaintingStyle.stroke;
//         Offset start, end, delta;
//         switch (constraints.axis) {
//           case Axis.vertical:
//             final double x = offset.dx + constraints.crossAxisExtent / 2.0;
//             start = Offset(x, offset.dy);
//             end = Offset(x, offset.dy + geometry.paintExtent);
//             delta = Offset(constraints.crossAxisExtent / 5.0, 0.0);
//             break;
//           case Axis.horizontal:
//             final double y = offset.dy + constraints.crossAxisExtent / 2.0;
//             start = Offset(offset.dx, y);
//             end = Offset(offset.dy + geometry.paintExtent, y);
//             delta = Offset(0.0, constraints.crossAxisExtent / 5.0);
//             break;
//         }
//         for (int index = -2; index <= 2; index += 1) {
//           paintZigZag(
//             context.canvas,
//             paint,
//             start - delta * index.toDouble(),
//             end - delta * index.toDouble(),
//             10,
//             10.0,
//           );
//         }
//       }
//       return true;
//     }());
//   }
//
//   @override
//   void debugFillProperties(DiagnosticPropertiesBuilder properties) {
//     super.debugFillProperties(properties);
//     properties.add(
//         DiagnosticsProperty<SliverOverlapAbsorberHandle>('handle', handle));
//   }
// }
//
// /// 嵌套滚动视窗
// class NestedScrollViewViewport extends Viewport {
//   NestedScrollViewViewport({
//     Key key,
//     AxisDirection axisDirection = AxisDirection.down,
//     AxisDirection crossAxisDirection,
//     double anchor = 0.0,
//     @required ViewportOffset offset,
//     Key center,
//     List<Widget> slivers = const <Widget>[],
//     @required this.handle,
//     Clip clipBehavior = Clip.hardEdge,
//   })  : assert(handle != null),
//         super(
//           key: key,
//           axisDirection: axisDirection,
//           crossAxisDirection: crossAxisDirection,
//           anchor: anchor,
//           offset: offset,
//           center: center,
//           slivers: slivers,
//           clipBehavior: clipBehavior,
//         );
//
//   final SliverOverlapAbsorberHandle handle;
//
//   /// 创建渲染对象
//   @override
//   RenderNestedScrollViewViewport createRenderObject(BuildContext context) {
//     return RenderNestedScrollViewViewport(
//       axisDirection: axisDirection,
//       crossAxisDirection: crossAxisDirection ??
//           Viewport.getDefaultCrossAxisDirection(
//             context,
//             axisDirection,
//           ),
//       anchor: anchor,
//       offset: offset,
//       handle: handle,
//       clipBehavior: clipBehavior,
//     );
//   }
//
//   /// 更新渲染对象
//   @override
//   void updateRenderObject(
//       BuildContext context, RenderNestedScrollViewViewport renderObject) {
//     renderObject
//       ..axisDirection = axisDirection
//       ..crossAxisDirection = crossAxisDirection ??
//           Viewport.getDefaultCrossAxisDirection(
//             context,
//             axisDirection,
//           )
//       ..anchor = anchor
//       ..offset = offset
//       ..handle = handle
//       ..clipBehavior = clipBehavior;
//   }
//
//   @override
//   void debugFillProperties(DiagnosticPropertiesBuilder properties) {
//     super.debugFillProperties(properties);
//     properties.add(
//         DiagnosticsProperty<SliverOverlapAbsorberHandle>('handle', handle));
//   }
// }
//
// /// 渲染嵌套滚动视窗
// class RenderNestedScrollViewViewport extends RenderViewport {
//   RenderNestedScrollViewViewport({
//     AxisDirection axisDirection = AxisDirection.down,
//     @required AxisDirection crossAxisDirection,
//     @required ViewportOffset offset,
//     double anchor = 0.0,
//     List<RenderSliver> children,
//     RenderSliver center,
//     @required SliverOverlapAbsorberHandle handle,
//     Clip clipBehavior = Clip.hardEdge,
//   })  : assert(handle != null),
//         _handle = handle,
//         super(
//           axisDirection: axisDirection,
//           crossAxisDirection: crossAxisDirection,
//           offset: offset,
//           anchor: anchor,
//           children: children,
//           center: center,
//           clipBehavior: clipBehavior,
//         );
//
//   SliverOverlapAbsorberHandle get handle => _handle;
//   SliverOverlapAbsorberHandle _handle;
//
//   /// 发起通知
//   set handle(SliverOverlapAbsorberHandle value) {
//     assert(value != null);
//     if (handle == value) {
//       return;
//     }
//     _handle = value;
//     handle._markNeedsLayout();
//   }
//
//   /// 标记需要布局
//   @override
//   void markNeedsLayout() {
//     handle._markNeedsLayout();
//     super.markNeedsLayout();
//   }
//
//   @override
//   void debugFillProperties(DiagnosticPropertiesBuilder properties) {
//     super.debugFillProperties(properties);
//     properties.add(
//         DiagnosticsProperty<SliverOverlapAbsorberHandle>('handle', handle));
//   }
// }
