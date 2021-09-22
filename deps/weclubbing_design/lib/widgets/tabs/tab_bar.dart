part of 'tabs.dart';

///
class DSTabBar extends StatefulWidget implements PreferredSizeWidget {
  ///
  const DSTabBar({
    Key? key,
    required this.tabs,
    this.controller,
    this.isScrollable = false,
    this.padding,
    this.indicatorColor,
    this.automaticIndicatorColorAdjustment = true,
    this.indicatorWeight = 2.0,
    this.indicatorPadding = EdgeInsets.zero,
    this.indicator,
    this.indicatorSize,
    this.labelColor,
    this.labelStyle,
    this.labelPadding,
    this.unselectedLabelColor,
    this.unselectedLabelStyle,
    this.dragStartBehavior = DragStartBehavior.start,
    this.onTap,
    this.physics,
    this.scrollDirection = Axis.horizontal,
    this.foregroundIndicator = false,
    this.strokeCap = StrokeCap.round,
    this.mainAxisAlignment,
  }) : super(key: key);

  ///
  final bool foregroundIndicator;

  ///
  final List<Widget> tabs;

  ///
  final TabController? controller;

  ///
  final bool isScrollable;
  final EdgeInsetsGeometry? padding;

  ///
  final Color? indicatorColor;

  ///
  final double indicatorWeight;

  ///
  final EdgeInsetsGeometry indicatorPadding;

  ///
  final Decoration? indicator;

  ///
  final bool automaticIndicatorColorAdjustment;

  ///
  final TabBarIndicatorSize? indicatorSize;

  ///
  final Color? labelColor;

  ///
  final Color? unselectedLabelColor;

  ///
  final TextStyle? labelStyle;

  ///
  final EdgeInsetsGeometry? labelPadding;

  ///
  final TextStyle? unselectedLabelStyle;

  ///
  final DragStartBehavior dragStartBehavior;

  ///
  final ValueChanged<int>? onTap;

  ///
  final ScrollPhysics? physics;

  ///
  final Axis scrollDirection;

  ///
  final StrokeCap strokeCap;

  ///
  final MainAxisAlignment? mainAxisAlignment;

  @override
  Size get preferredSize {
    for (final Widget item in tabs) {
      if (item is Tab) {
        final Tab tab = item;
        if ((tab.text != null || tab.child != null) && tab.icon != null) {
          return Size.fromHeight(_kTextAndIconTabHeight + indicatorWeight);
        }
      }
    }
    return Size.fromHeight(_kTabHeight + indicatorWeight);
  }

  @override
  _DSTabBarState createState() => _DSTabBarState();
}

class _DSTabBarState extends State<DSTabBar> {
  ScrollController? _scrollController;
  TabController? _controller;
  _IndicatorPainter? _indicatorPainter;
  int? _currentIndex;
  late double _tabStripWidth;
  late List<GlobalKey> _tabKeys;

  @override
  void initState() {
    super.initState();
    _tabKeys = widget.tabs.map((Widget tab) => GlobalKey()).toList();
  }

  Decoration get _indicator {
    if (widget.indicator != null) {
      return widget.indicator!;
    }
    final DSTabBarThemeData tabBarTheme = DSTabBarTheme.of(context);
    if (tabBarTheme.indicator != null) {
      return tabBarTheme.indicator!;
    }

    Color color = widget.indicatorColor ??
        DSTabBarTheme
            .of(context)
            .indicatorColor ??
        Colors.transparent;
    if (widget.automaticIndicatorColorAdjustment &&
        color.value == Material
            .of(context)
            ?.color
            ?.value) {
      color = Colors.white;
    }

    return DSTabBarLineIndicator(
      insets: widget.indicatorPadding,
      borderSide: BorderSide(width: widget.indicatorWeight, color: color),
      scrollDirection: widget.scrollDirection,
      strokeCap: widget.strokeCap,
    );
  }

  bool get _controllerIsValid => _controller?.animation != null;

  void _updateTabController() {
    final TabController? newController =
        widget.controller ?? DefaultTabController.of(context);
    assert(() {
      if (newController == null) {
        throw FlutterError('No TabController for ${widget.runtimeType}.\n'
            'When creating a ${widget
            .runtimeType}, you must either provide an explicit '
            'TabController using the "controller" property, or you must ensure that there '
            'is a DefaultTabController above the ${widget.runtimeType}.\n'
            'In this case, there was neither an explicit controller nor a default controller.');
      }
      return true;
    }());

    if (newController == _controller) {
      return;
    }

    if (_controllerIsValid) {
      _controller!.animation!.removeListener(_handleTabControllerAnimationTick);
      _controller!.removeListener(_handleTabControllerTick);
    }
    _controller = newController;
    if (_controller != null) {
      _controller!.animation!.addListener(_handleTabControllerAnimationTick);
      _controller!.addListener(_handleTabControllerTick);
      _currentIndex = _controller!.index;
    }
  }

  void _initIndicatorPainter() {
    _indicatorPainter = !_controllerIsValid
        ? null
        : _IndicatorPainter(
      controller: _controller!,
      indicator: _indicator,
      indicatorSize:
      widget.indicatorSize ?? DSTabBarTheme
          .of(context)
          .indicatorSize,
      tabKeys: _tabKeys,
      old: _indicatorPainter,
      scrollDirection: widget.scrollDirection,
      mainAxisAlignment: widget.mainAxisAlignment,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    assert(debugCheckHasMaterial(context));
    _updateTabController();
    _initIndicatorPainter();
  }

  @override
  void didUpdateWidget(DSTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      _updateTabController();
      _initIndicatorPainter();
    } else if (widget.indicatorColor != oldWidget.indicatorColor ||
        widget.indicatorWeight != oldWidget.indicatorWeight ||
        widget.indicatorSize != oldWidget.indicatorSize ||
        widget.indicator != oldWidget.indicator ||
        widget.mainAxisAlignment != oldWidget.mainAxisAlignment) {
      _initIndicatorPainter();
    }

    if (widget.tabs.length > oldWidget.tabs.length) {
      final int delta = widget.tabs.length - oldWidget.tabs.length;
      _tabKeys.addAll(List<GlobalKey>.generate(delta, (int n) => GlobalKey()));
    } else if (widget.tabs.length < oldWidget.tabs.length) {
      _tabKeys.removeRange(widget.tabs.length, oldWidget.tabs.length);
    }
  }

  @override
  void dispose() {
    _indicatorPainter!.dispose();
    if (_controllerIsValid) {
      _controller!.animation!.removeListener(_handleTabControllerAnimationTick);
      _controller!.removeListener(_handleTabControllerTick);
    }
    _controller = null;
    super.dispose();
  }

  int get maxTabIndex => _indicatorPainter!.maxTabIndex;

  double _tabScrollOffset(int? index, double viewportWidth, double minExtent,
      double maxExtent) {
    if (!widget.isScrollable) {
      return 0.0;
    }
    double tabCenter = _indicatorPainter!.centerOf(index!);
    switch (Directionality.of(context)) {
      case TextDirection.rtl:
        tabCenter = _tabStripWidth - tabCenter;
        break;
      case TextDirection.ltr:
        break;
    }
    return (tabCenter - viewportWidth / 2.0).clamp(minExtent, maxExtent);
  }

  double _tabCenteredScrollOffset(int? index) {
    final ScrollPosition position = _scrollController!.position;
    return _tabScrollOffset(index, position.viewportDimension,
        position.minScrollExtent, position.maxScrollExtent);
  }

  double _initialScrollOffset(double viewportWidth, double minExtent,
      double maxExtent) {
    return _tabScrollOffset(_currentIndex, viewportWidth, minExtent, maxExtent);
  }

  void _scrollToCurrentIndex() {
    final double offset = _tabCenteredScrollOffset(_currentIndex);
    _scrollController!
        .animateTo(offset, duration: kTabScrollDuration, curve: Curves.ease);
  }

  void _scrollToControllerValue() {
    final double? leadingPosition = _currentIndex! > 0
        ? _tabCenteredScrollOffset(_currentIndex! - 1)
        : null;
    final double middlePosition = _tabCenteredScrollOffset(_currentIndex);
    final double? trailingPosition = _currentIndex! < maxTabIndex
        ? _tabCenteredScrollOffset(_currentIndex! + 1)
        : null;

    final double index = _controller!.index.toDouble();
    final double value = _controller!.animation!.value;
    double? offset;
    if (value == index - 1.0) {
      offset = leadingPosition ?? middlePosition;
    } else if (value == index + 1.0) {
      offset = trailingPosition ?? middlePosition;
    } else if (value == index) {
      offset = middlePosition;
    } else if (value < index) {
      offset = leadingPosition == null
          ? middlePosition
          : ui.lerpDouble(middlePosition, leadingPosition, index - value);
    } else {
      offset = trailingPosition == null
          ? middlePosition
          : ui.lerpDouble(middlePosition, trailingPosition, value - index);
    }

    _scrollController!.jumpTo(offset!);
  }

  void _handleTabControllerAnimationTick() {
    assert(mounted);
    if (!_controller!.indexIsChanging && widget.isScrollable) {
      _currentIndex = _controller!.index;
      _scrollToControllerValue();
    }
  }

  void _handleTabControllerTick() {
    if (_controller!.index != _currentIndex) {
      _currentIndex = _controller!.index;
      if (widget.isScrollable) {
        _scrollToCurrentIndex();
      }
    }
    setState(() {});
  }

  void _saveTabOffsets(List<double> tabOffsets, TextDirection textDirection,
      double width) {
    _tabStripWidth = width;
    _indicatorPainter?.saveTabOffsets(tabOffsets, textDirection);
  }

  void _handleTap(int index) {
    assert(index >= 0 && index < widget.tabs.length);
    _controller!.animateTo(index);
    if (widget.onTap != null) {
      widget.onTap!(index);
    }
  }

  Widget _buildStyledTab(Widget child, bool selected,
      Animation<double> animation) {
    return _TabStyle(
      animation: animation,
      selected: selected,
      labelColor: widget.labelColor,
      labelStyle: widget.labelStyle,
      unselectedLabelColor: widget.unselectedLabelColor,
      unselectedLabelStyle: widget.unselectedLabelStyle,
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    assert(debugCheckHasMaterialLocalizations(context));
    assert(() {
      if (_controller!.length != widget.tabs.length) {
        throw FlutterError(
            "Controller's length property (${_controller!
                .length}) does not match the "
                "number of tabs (${widget.tabs
                .length}) present in TabBar's tabs property.");
      }
      return true;
    }());
    final MaterialLocalizations localizations =
    MaterialLocalizations.of(context);
    if (_controller!.length == 0) {
      return widget.scrollDirection == Axis.horizontal
          ? Container(
        height: _kTabHeight + widget.indicatorWeight,
      )
          : Container(
        width: _kTabHeight + widget.indicatorWeight,
      );
    }

    final DSTabBarThemeData tabBarTheme = DSTabBarTheme.of(context);

    final List<Widget> wrappedTabs = <Widget>[
      for (int index = 0; index < widget.tabs.length; index += 1)
        Center(
          heightFactor: 1.0,
          child: Padding(
            padding: widget.labelPadding ??
                tabBarTheme.labelPadding ??
                kTabLabelPadding,
            child: KeyedSubtree(
              key: _tabKeys[index],
              child: widget.tabs[index],
            ),
          ),
        )
    ];

    if (_controller != null) {
      final int previousIndex = _controller!.previousIndex;

      if (_controller!.indexIsChanging) {
        assert(_currentIndex != previousIndex);
        final Animation<double> animation = _ChangeAnimation(_controller!);
        wrappedTabs[_currentIndex!] =
            _buildStyledTab(wrappedTabs[_currentIndex!], true, animation);
        wrappedTabs[previousIndex] =
            _buildStyledTab(wrappedTabs[previousIndex], false, animation);
      } else {
        final int tabIndex = _currentIndex!;
        final Animation<double> centerAnimation =
        _DragAnimation(_controller!, tabIndex);
        wrappedTabs[tabIndex] =
            _buildStyledTab(wrappedTabs[tabIndex], true, centerAnimation);
        if (_currentIndex! > 0) {
          final int tabIndex = _currentIndex! - 1;
          final Animation<double> previousAnimation =
          ReverseAnimation(_DragAnimation(_controller!, tabIndex));
          wrappedTabs[tabIndex] =
              _buildStyledTab(wrappedTabs[tabIndex], false, previousAnimation);
        }
        if (_currentIndex! < widget.tabs.length - 1) {
          final int tabIndex = _currentIndex! + 1;
          final Animation<double> nextAnimation =
          ReverseAnimation(_DragAnimation(_controller!, tabIndex));
          wrappedTabs[tabIndex] =
              _buildStyledTab(wrappedTabs[tabIndex], false, nextAnimation);
        }
      }
    }

    final int tabCount = widget.tabs.length;
    for (int index = 0; index < tabCount; index += 1) {
      wrappedTabs[index] = DSTouchable(
        onPress: () {
          _handleTap(index);
        },
        child: Padding(
          padding: EdgeInsets.only(bottom: widget.indicatorWeight),
          child: Stack(
            children: <Widget>[
              _TabStyle(
                animation: kAlwaysDismissedAnimation,
                selected: false,
                labelColor: widget.labelColor,
                unselectedLabelColor: widget.unselectedLabelColor,
                labelStyle: widget.labelStyle,
                unselectedLabelStyle: widget.unselectedLabelStyle,
                child: wrappedTabs[index],
              ),
              Semantics(
                selected: index == _currentIndex,
                label: localizations.tabLabel(
                    tabIndex: index + 1, tabCount: tabCount),
              ),
            ],
          ),
        ),
      );
      if (!widget.isScrollable && widget.mainAxisAlignment == null) {
        wrappedTabs[index] = Expanded(child: wrappedTabs[index]);
      }
    }

    Widget tabBar = CustomPaint(
      painter: widget.foregroundIndicator ? null : _indicatorPainter,
      foregroundPainter: widget.foregroundIndicator ? _indicatorPainter : null,
      child: _TabLabelBar(
        onPerformLayout: _saveTabOffsets,
        scrollDirection: widget.scrollDirection,
        mainAxisAlignment:
        widget.mainAxisAlignment ?? MainAxisAlignment.start,
        children: wrappedTabs,
      ),
    );

    if (widget.isScrollable) {
      _scrollController ??= _TabBarScrollController(this);
      tabBar = SingleChildScrollView(
        dragStartBehavior: widget.dragStartBehavior,
        scrollDirection: widget.scrollDirection,
        controller: _scrollController,
        padding: widget.padding,
        physics: widget.physics,
        child: tabBar,
      );
    } else if (widget.padding != null) {
      tabBar = Padding(
        padding: widget.padding!,
        child: tabBar,
      );
    }

    return _DSTabBarScope(parent: widget, child: tabBar);
  }
}

///
class _DSTabBarScope extends InheritedWidget {
  /// 构造
  const _DSTabBarScope({
    Key? key,
    required this.parent,
    required Widget child,
  }) : super(key: key, child: child);

  /// 父节点
  final DSTabBar parent;

  /// 上下文
  static _DSTabBarScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<_DSTabBarScope>();
    if (scope == null) {
      throw 'DSTabBarTab must be a child widget of DSTabBar';
    }
    return scope;
  }

  @override
  bool updateShouldNotify(_DSTabBarScope oldWidget) {
    return parent != oldWidget.parent;
  }
}
