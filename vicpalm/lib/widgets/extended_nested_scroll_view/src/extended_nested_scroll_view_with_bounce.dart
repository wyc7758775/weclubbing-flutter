part of 'extended_nested_scroll_view.dart';

///
class ExtendedNestedScrollViewWithBounce extends ExtendedNestedScrollView {
  ///
  const ExtendedNestedScrollViewWithBounce({
    Key? key,
    ScrollController? controller,
    Axis scrollDirection = Axis.vertical,
    bool reverse = false,
    ScrollPhysics? physics,
    required NestedScrollViewHeaderSliversBuilder headerSliverBuilder,
    required Widget body,
    DragStartBehavior dragStartBehavior = DragStartBehavior.start,
    bool floatHeaderSlivers = false,
    Clip clipBehavior = Clip.hardEdge,
    String? restorationId,
    ScrollBehavior? scrollBehavior,
    NestedScrollViewPinnedHeaderSliverHeightBuilder?
        pinnedHeaderSliverHeightBuilder,
    bool onlyOneScrollInBody = true,
    this.scrollToTopInBodyWhenOuterScroll = true,
  }) : super(
          key: key,
          controller: controller,
          scrollDirection: scrollDirection,
          reverse: reverse,
          physics: physics,
          headerSliverBuilder: headerSliverBuilder,
          body: body,
          dragStartBehavior: dragStartBehavior,
          floatHeaderSlivers: floatHeaderSlivers,
          clipBehavior: clipBehavior,
          restorationId: restorationId,
          scrollBehavior: scrollBehavior,
          pinnedHeaderSliverHeightBuilder: pinnedHeaderSliverHeightBuilder,
          onlyOneScrollInBody: onlyOneScrollInBody,
        );

  ///
  final bool scrollToTopInBodyWhenOuterScroll;

  @override
  List<Widget> _buildSlivers(BuildContext context,
      ScrollController innerController, bool bodyIsScrolled) {
    return <Widget>[
      ...headerSliverBuilder(context, bodyIsScrolled),
      _ExtendedSliverFillRemainingWithScrollable(
        child: PrimaryScrollController(
          controller: innerController,
          child: body,
        ),
      ),
    ];
  }

  @override
  ExtendedNestedScrollViewWithBounceState createState() =>
      ExtendedNestedScrollViewWithBounceState();
}

///
class ExtendedNestedScrollViewWithBounceState
    extends ExtendedNestedScrollViewState {
  @override
  void initState() {
    super.initState();
    _coordinator = _ExtendedNestedScrollViewWithBounceCoordinator(
      this,
      widget.controller,
      _handleHasScrolledBodyChanged,
      widget.floatHeaderSlivers,
      widget.pinnedHeaderSliverHeightBuilder,
      widget.scrollDirection,
      widget.onlyOneScrollInBody,
      (widget as ExtendedNestedScrollViewWithBounce)
          .scrollToTopInBodyWhenOuterScroll,
    );
  }
}

class _ExtendedNestedScrollViewWithBounceCoordinator
    extends _ExtendedNestedScrollCoordinator {
  _ExtendedNestedScrollViewWithBounceCoordinator(
    ExtendedNestedScrollViewState state,
    ScrollController? parent,
    VoidCallback onHasScrolledBodyChanged,
    bool floatHeaderSlivers,
    NestedScrollViewPinnedHeaderSliverHeightBuilder?
        pinnedHeaderSliverHeightBuilder,
    Axis scrollDirection,
    bool onlyOneScrollInBody,
    this.scrollToTopInBodyWhenOuterScroll,
  ) : super(
          state,
          parent,
          onHasScrolledBodyChanged,
          floatHeaderSlivers,
          pinnedHeaderSliverHeightBuilder,
          onlyOneScrollInBody,
          scrollDirection,
        ) {
    final double initialScrollOffset = _parent?.initialScrollOffset ?? 0.0;
    _outerController = _ExtendedNestedScrollViewWithBounceController(
      this,
      initialScrollOffset: initialScrollOffset,
      debugLabel: 'outer',
    );
    _innerController = _ExtendedNestedScrollViewWithBounceController(
      this,
      initialScrollOffset: 0.0,
      debugLabel: 'inner',
    );
  }

  ///
  final bool scrollToTopInBodyWhenOuterScroll;

  bool _hasShouldScrollToTopInnerPositions = false;

  Iterable<_ExtendedNestedScrollPosition> get _shouldScrollToTopInnerPositions {
    return _innerController.nestedPositions.where(
        (_ExtendedNestedScrollPosition element) =>
            !element.isActived && element.pixels.notZero);
  }

  /// 内部列表位置
  _NestedScrollPosition? get _innerPosition {
    if (!_innerController.hasClients ||
        _innerController.nestedPositions.isEmpty) return null;
    // 选出与当前滑动惯性反向的最远处的innerPosition（如果滑动惯性不为零）
    _NestedScrollPosition? innerPosition;
    if (userScrollDirection != ScrollDirection.idle) {
      for (final _NestedScrollPosition position in _innerPositions) {
        if (innerPosition != null) {
          // 上滑
          if (userScrollDirection == ScrollDirection.reverse) {
            if (innerPosition.pixels < position.pixels) continue;
          } else {
            if (innerPosition.pixels > position.pixels) continue;
          }
        }
        innerPosition = position;
      }
    }
    return innerPosition;
  }

  void _scrollToTopInBodyWhenOuterScroll() {
    if (scrollToTopInBodyWhenOuterScroll &&
        _hasShouldScrollToTopInnerPositions) {
      _hasShouldScrollToTopInnerPositions = false;
      for (final _NestedScrollPosition position
          in _shouldScrollToTopInnerPositions) {
        position.localJumpTo(0);
      }
    }
  }

  @override
  Drag drag(DragStartDetails details, VoidCallback dragCancelCallback) {
    _hasShouldScrollToTopInnerPositions =
        _shouldScrollToTopInnerPositions.isNotEmpty;
    return super.drag(details, dragCancelCallback);
  }

  @override
  _NestedScrollMetrics _getMetrics(
      _NestedScrollPosition innerPosition, double velocity) {
    return _NestedScrollMetrics(
      // 最小位置
      minScrollExtent: _outerPosition!.minScrollExtent,
      // 最大位置
      maxScrollExtent: _outerPosition!.maxScrollExtent +
          (innerPosition.maxScrollExtent - innerPosition.minScrollExtent),
      // 当前位置
      pixels: unnestOffset(innerPosition.pixels, innerPosition),
      // 可视区域长度
      viewportDimension: _outerPosition!.viewportDimension,
      axisDirection: _outerPosition!.axisDirection,
      minRange: 0,
      maxRange: 0,
      correctionOffset: 0,
    );
  }

  /// 把in/out位置映射到Coordinator
  @override
  double unnestOffset(double value, _NestedScrollPosition source) {
    if (source == _outerPosition) {
      if (_innerPosition != null &&
          _innerPosition!.pixels > _innerPosition!.minScrollExtent) {
        // inner在滚动，以inner位置为基准
        return source.maxScrollExtent +
            _innerPosition!.pixels -
            _innerPosition!.minScrollExtent;
      }
      return value;
    } else {
      if (_outerPosition!.pixels < _outerPosition!.maxScrollExtent) {
        _scrollToTopInBodyWhenOuterScroll();
        // outer在滚动，以outer位置为基准
        return _outerPosition!.pixels;
      }
      return _outerPosition!.maxScrollExtent + (value - source.minScrollExtent);
    }
  }

  /// 把Coordinator位置映射到in/out
  @override
  double nestOffset(double value, _NestedScrollPosition target) {
    if (target == _outerPosition) {
      if (value > _outerPosition!.maxScrollExtent) {
        // 不允许outer底部overscroll
        return _outerPosition!.maxScrollExtent;
      }
      return value;
    } else {
      if (value < _outerPosition!.maxScrollExtent) {
        _scrollToTopInBodyWhenOuterScroll();
        // 不允许inner顶部overscroll
        return target.minScrollExtent;
      }
      return (target.minScrollExtent +
          (value - _outerPosition!.maxScrollExtent));
    }
  }

  /// 消耗用户手势滑动量
  @override
  void applyUserOffset(double delta) {
    updateUserScrollDirection(
        delta > 0.0 ? ScrollDirection.forward : ScrollDirection.reverse);
    if (_innerPositions.isEmpty) {
      // 不在outer scroll范围内
      _outerPosition!.applyFullDragUpdate(delta);
    } else if (delta < 0.0) {
      // 完整上滑量
      double outerDelta = delta;
      for (final position in _innerPositions) {
        // 下拉顶部状态的 inner overscroll
        if (position.pixels < position.minScrollExtent) {
          // 内部Clamp（回到顶部为止）消耗上滑
          final double potentialOuterDelta =
              position.applyClampedDragUpdate(delta);
          // 内部只能消耗上滑量
          if (potentialOuterDelta < 0) {
            outerDelta = math.max(outerDelta, potentialOuterDelta);
          }
        }
      }
      if (outerDelta.notZero) {
        // 外部Clamp（到达底部为止）消耗上滑
        final double innerDelta = _outerPosition!.applyClampedDragUpdate(
          outerDelta,
        );
        // 剩余上滑量由内部全量消耗
        if (innerDelta.notZero) {
          for (final position in _innerPositions) {
            position.applyFullDragUpdate(innerDelta);
          }
        }
      }
    } else {
      // 完整下滑量
      double innerDelta = delta;
      if (_floatHeaderSlivers) {
        // 首先外部Clamp（到达顶部为止）消耗下滑
        innerDelta = _outerPosition!.applyClampedDragUpdate(delta);
      }
      // 剩余下滑量（内部滑动到顶部）
      if (innerDelta.notZero) {
        double outerDelta = 0.0; // 应该为正值（外部只能消耗下滑量）
        for (final position in _innerPositions) {
          // 内部Clamp（到达顶部为止）消耗下滑
          final double overscroll = position.applyClampedDragUpdate(innerDelta);
          if (overscroll > 0) {
            // 外部只能消耗下滑量
            outerDelta = math.max(outerDelta, overscroll);
          }
        }
        if (outerDelta.notZero) {
          // 外部全量消耗剩余消耗下滑
          _outerPosition!.applyFullDragUpdate(outerDelta);
        }
      }
    }
  }
}

class _ExtendedNestedScrollViewWithBounceController
    extends _ExtendedNestedScrollController {
  _ExtendedNestedScrollViewWithBounceController(
    _ExtendedNestedScrollViewWithBounceCoordinator coordinator, {
    double initialScrollOffset = 0.0,
    String? debugLabel,
  }) : super(coordinator,
            initialScrollOffset: initialScrollOffset, debugLabel: debugLabel);

  @override
  ScrollPosition createScrollPosition(
    ScrollPhysics physics,
    ScrollContext context,
    ScrollPosition? oldPosition,
  ) {
    return _ExtendedNestedScrollViewWithBouncePosition(
      coordinator: coordinator,
      physics: physics,
      context: context,
      initialPixels: initialScrollOffset,
      oldPosition: oldPosition,
      debugLabel: debugLabel,
    );
  }

  @override
  _ExtendedNestedScrollViewWithBounceCoordinator get coordinator =>
      super.coordinator as _ExtendedNestedScrollViewWithBounceCoordinator;

  @override
  Iterable<_ExtendedNestedScrollViewWithBouncePosition> get nestedPositions =>
      kDebugMode ? _debugNestedPositions : _releaseNestedPositions;

  @override
  Iterable<_ExtendedNestedScrollViewWithBouncePosition>
      get _debugNestedPositions {
    return Iterable.castFrom<ScrollPosition,
        _ExtendedNestedScrollViewWithBouncePosition>(positions);
  }

  @override
  Iterable<_ExtendedNestedScrollViewWithBouncePosition>
      get _releaseNestedPositions sync* {
    yield* Iterable.castFrom<ScrollPosition,
        _ExtendedNestedScrollViewWithBouncePosition>(positions);
  }
}

class _ExtendedNestedScrollViewWithBouncePosition
    extends _ExtendedNestedScrollPosition {
  _ExtendedNestedScrollViewWithBouncePosition({
    required ScrollPhysics physics,
    required ScrollContext context,
    double initialPixels = 0.0,
    ScrollPosition? oldPosition,
    String? debugLabel,
    required _ExtendedNestedScrollViewWithBounceCoordinator coordinator,
  }) : super(
            physics: physics,
            context: context,
            initialPixels: initialPixels,
            oldPosition: oldPosition,
            debugLabel: debugLabel,
            coordinator: coordinator);

  @override
  _ExtendedNestedScrollViewWithBounceCoordinator get coordinator =>
      super.coordinator as _ExtendedNestedScrollViewWithBounceCoordinator;

  @override
  ScrollActivity createBallisticScrollActivity(
    Simulation? simulation, {
    required _NestedBallisticScrollActivityMode mode,
    _NestedScrollMetrics? metrics,
  }) {
    if (simulation == null) return IdleScrollActivity(this);
    switch (mode) {
      case _NestedBallisticScrollActivityMode.outer:
      case _NestedBallisticScrollActivityMode.inner:
        return _ExtendedNestedInnerBallisticScrollActivity(
          coordinator,
          this,
          simulation,
          context.vsync,
        );
      case _NestedBallisticScrollActivityMode.independent:
        return BallisticScrollActivity(this, simulation, context.vsync);
    }
  }
}
