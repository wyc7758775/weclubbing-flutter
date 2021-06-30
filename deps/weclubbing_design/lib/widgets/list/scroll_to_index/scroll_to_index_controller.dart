import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

/// 默认自动滚动距离
const defaultScrollDistanceOffset = 100.0;

/// 默认时间单元
const defaultDurationUnit = 40;

/// 一毫秒
const _millisecond = Duration(milliseconds: 1);

/// 高亮时间
const _highlightDuration = Duration(seconds: 1);

/// 默认自动滚动时间
const defaultScrollAnimationDuration = Duration(milliseconds: 250);

///
typedef ViewportBoundaryGetter = Rect Function();

///
typedef AxisValueGetter = double Function(Rect rect);

///
Rect defaultViewportBoundaryGetter() => Rect.zero;

/// 滚动到指定项控制器
class ScrollToIndexController {
  /// 构造
  ScrollToIndexController({
    required this.scrollController,
    this.axis = Axis.vertical,
    this.viewportBoundaryGetter = defaultViewportBoundaryGetter,
    this.suggestedRowHeight,
  }) {
    beginGetter = axis == Axis.horizontal ? (r) => r.left : (r) => r.top;
    endGetter = axis == Axis.horizontal ? (r) => r.right : (r) => r.bottom;
  }

  /// 滚动控制器
  final ScrollController scrollController;

  /// 滚动方向
  final Axis axis;

  /// used to make the additional boundary for viewport
  /// e.g. a sticky header which covers the real viewport of a list view
  final ViewportBoundaryGetter viewportBoundaryGetter;

  /// 若所有项高度相同，可快速滚动
  double? suggestedRowHeight;

  /// 获取滚动开始偏移
  late AxisValueGetter beginGetter;

  /// 获取滚动结束偏移
  late AxisValueGetter endGetter;

  /// 列表子项集合
  final Map<int, AutoScrollTagState> _items = <int, AutoScrollTagState>{};

  /// 中间变量
  bool __isAutoScrolling = false;

  /// 是否自动滚动中
  set _isAutoScrolling(bool isAutoScrolling) {
    __isAutoScrolling = isAutoScrolling;
    if (!isAutoScrolling && scrollController.hasClients) {
      scrollController.position.notifyListeners();
    }
  }

  /// 是否自动滚动中
  bool get _isAutoScrolling => __isAutoScrolling;

  /// 是否自动滚动中
  bool get isAutoScrolling => _isAutoScrolling;

  /// 滚动到指定项
  Future scrollToIndex(
    int index, {
    Duration duration = defaultScrollAnimationDuration,
    ScrollToIndexPreferPosition? preferPosition,
  }) async {
    return _scrollToIndex(
      index,
      duration: duration,
      preferPosition: preferPosition,
    );
    // return co<void>(
    //     this,
    //     () => _scrollToIndex(index,
    //         duration: duration, preferPosition: preferPosition));
  }

  /// 滚动到指定项
  Future _scrollToIndex(
    int index, {
    Duration duration = defaultScrollAnimationDuration,
    ScrollToIndexPreferPosition? preferPosition,
  }) async {
    // print(
    //     '_shouldAutoScroll:$_enableAutoScroll,scrollController.hasClients:${scrollController.hasClients}');
    if (!_enableAutoScroll || !scrollController.hasClients) {
      return null;
    }

    // 指定项已渲染时，滚动到该项偏移
    if (_isShowAtIndex(index)) {
      _isAutoScrolling = true;
      await _bringIntoViewportIfNeed(
        index,
        preferPosition,
        (double offset) async {
          await scrollController.animateTo(offset,
              duration: duration, curve: Curves.ease);
          scrollController.position.notifyListeners();
          await _waitForWidgetStateBuild();
          return null;
        },
      );
      _isAutoScrolling = false;
    }
    // 指定项未渲染时，自动滚动使指定项渲染
    else {
      // 滚动偏移
      final double offset = scrollController.offset;
      // 上一次偏移
      double prevOffset = offset - 1;
      // 当前偏移
      double currentOffset = offset;
      // 指定项是否渲染
      bool contains = false;
      // 滚动消费时间
      Duration spentDuration = const Duration();
      // 滚动方向
      double scrollDirection = 0.5; // alignment, default center;
      // 自动滚动时间
      Duration moveDuration = duration ~/ defaultDurationUnit;

      _isAutoScrolling = true;

      bool usedSuggestedRowHeightIfAny = true;

      // 开始自动滚动，直到指定项渲染
      while (
          prevOffset != currentOffset && !(contains = _isShowAtIndex(index))) {
        // 重置上一次偏移
        prevOffset = currentOffset;
        // 距离该项最近的项
        final nearest = _getNearestIndexAtIndex(index);
        // 自动滚动偏移
        final moveOffset = _getAutoScrollOffset(
          index,
          nearest,
          usedSuggestedRowHeightIfAny,
        );
        // print('nearest:$nearest,moveOffset:$moveOffset');
        if (moveOffset < 0) {
          return null;
        }
        final suggestedDuration =
            usedSuggestedRowHeightIfAny && suggestedRowHeight != null
                ? duration
                : null;
        usedSuggestedRowHeightIfAny = false;
        // 滚动方向
        scrollDirection = moveOffset - prevOffset > 0 ? 1 : 0;
        // 重置当前偏移
        currentOffset = moveOffset;
        // 递增消费时间
        spentDuration += suggestedDuration ?? moveDuration;
        // 自动滚动
        await scrollController.animateTo(
          currentOffset,
          duration: suggestedDuration ?? moveDuration,
          curve: Curves.ease,
        );
        scrollController.position.notifyListeners();
        await _waitForWidgetStateBuild();
        // print(
        //     'scrollController.hasClients:${scrollController.hasClients},scrollController.offset:${scrollController.offset},offset:$offset');
        // 若自动滚动完成
        if (!scrollController.hasClients || scrollController.offset == offset) {
          contains = _isShowAtIndex(index);
          break;
        }
      }
      // print('contains:$contains');

      _isAutoScrolling = false;

      // 滚动到该项偏移
      if (contains && scrollController.hasClients) {
        await _bringIntoViewportIfNeed(
          index,
          preferPosition ?? _alignmentToPosition(scrollDirection),
          (finalOffset) async {
            if (finalOffset != scrollController.offset) {
              _isAutoScrolling = true;
              final remainingDuration = duration - spentDuration;
              moveDuration = remainingDuration <= Duration.zero
                  ? _millisecond
                  : remainingDuration;
              await scrollController.animateTo(
                finalOffset,
                duration: moveDuration,
                curve: Curves.ease,
              );
              scrollController.position.notifyListeners();
              await _waitForWidgetStateBuild();

              // 若未到达指定位置，继续滚动3次
              if (scrollController.hasClients &&
                  scrollController.offset != finalOffset) {
                const count = 3;
                for (var i = 0;
                    i < count &&
                        scrollController.hasClients &&
                        offset != finalOffset;
                    i++) {
                  await scrollController.animateTo(
                    finalOffset,
                    duration: _millisecond,
                    curve: Curves.ease,
                  );
                  await _waitForWidgetStateBuild();
                }
              }
              _isAutoScrolling = false;
            }
          },
        );
      }
    }
  }

  ///
  Future highlight(
    int index, {
    bool cancelExistHighlights = true,
    Duration highlightDuration = _highlightDuration,
    bool animated = true,
  }) async {
    final tag = _items[index];
    return tag == null
        ? null
        : await tag.highlight(
            cancelExisting: cancelExistHighlights,
            highlightDuration: highlightDuration,
            animated: animated);
  }

  ///
  void cancelAllHighlights() {
    _cancelAllHighlights();
  }

  /// 指定项是否已渲染
  bool _isShowAtIndex(int index) => _items[index] != null;

  /// 是否需要自动渲染
  bool get _enableAutoScroll => _items.isNotEmpty;

  /// 等待最后帧完成，即自动滚动时，等待滚动即渲染完成
  Future _waitForWidgetStateBuild() => SchedulerBinding.instance!.endOfFrame;

  /// 根据要滚动到的项及其最近的项返回自动滚动偏移
  double _getAutoScrollOffset(
    int targetIndex,
    int _currentNearestIndex,
    bool useSuggested,
  ) {
    assert(targetIndex != _currentNearestIndex);
    // 方向
    final alignment = targetIndex > _currentNearestIndex ? 1.0 : 0.0;
    double? absoluteOffsetToViewport;

    if (_items[_currentNearestIndex] == null) {
      return -1;
    }
    if (useSuggested && suggestedRowHeight != null) {
      final indexDiff = targetIndex - _currentNearestIndex;
      final offsetToLastState =
          _getRevealedOffset(_currentNearestIndex, indexDiff <= 0 ? 0 : 1);
      if (offsetToLastState == null) {
        return -1;
      }
      absoluteOffsetToViewport = math.max(
        offsetToLastState.offset + indexDiff * suggestedRowHeight!,
        0,
      );
    } else {
      final offsetToLastState =
          _getRevealedOffset(_currentNearestIndex, alignment);
      assert(
        (offsetToLastState?.offset ?? 0) >= 0,
        "ERROR: %%%%%%%%%%%%%%: $targetIndex, $_currentNearestIndex, $alignment, $offsetToLastState, ${_items.keys.toList().join(',')}",
      );
      absoluteOffsetToViewport = offsetToLastState?.offset;
      absoluteOffsetToViewport ??= defaultScrollDistanceOffset;
    }

    return absoluteOffsetToViewport;
  }

  // 获取距离指定项最近的项
  int _getNearestIndexAtIndex(int index) {
    final list = _items.keys;
    // print(list);
    if (list.isEmpty) {
      return 0;
    }
    final sorted = list.toList()
      ..sort((int first, int second) => first.compareTo(second));
    final min = sorted.first;
    final max = sorted.last;
    return (index - min).abs() < (index - max).abs() ? min : max;
  }

  /// 自动滚动
  Future _bringIntoViewportIfNeed(
    int index,
    ScrollToIndexPreferPosition? preferPosition,
    Future Function(double offset) move,
  ) async {
    // 开始位置
    final begin = _directionalOffsetToRevealInViewport(index, 0);
    // 结束位置
    final end = _directionalOffsetToRevealInViewport(index, 1);

    if (preferPosition != null) {
      double targetOffset = _directionalOffsetToRevealInViewport(
          index, _positionToAlignment(preferPosition));

      if (targetOffset < scrollController.position.minScrollExtent) {
        targetOffset = scrollController.position.minScrollExtent;
      } else if (targetOffset > scrollController.position.maxScrollExtent) {
        targetOffset = scrollController.position.maxScrollExtent;
      }

      await move(targetOffset);
    } else {
      final double offset = scrollController.offset;
      final alreadyInViewport = offset < begin && offset > end;
      if (!alreadyInViewport) {
        double value;
        if ((end - offset).abs() < (begin - offset).abs()) {
          value = end;
        } else {
          value = begin;
        }

        await move(value > 0 ? value : 0);
      }
    }
  }

  ///
  double _positionToAlignment(ScrollToIndexPreferPosition position) {
    return position == ScrollToIndexPreferPosition.begin
        ? 0
        : position == ScrollToIndexPreferPosition.end
            ? 1
            : 0.5;
  }

  ///
  ScrollToIndexPreferPosition _alignmentToPosition(double alignment) =>
      alignment == 0
          ? ScrollToIndexPreferPosition.begin
          : alignment == 1
              ? ScrollToIndexPreferPosition.end
              : ScrollToIndexPreferPosition.middle;

  ///
  double _directionalOffsetToRevealInViewport(int index, double alignment) {
    assert(alignment == 0 || alignment == 0.5 || alignment == 1);
    // 1.0 bottom, 0.5 center, 0.0 begin if list is vertically from begin to end
    final tagOffsetInViewport = _getRevealedOffset(index, alignment);

    if (tagOffsetInViewport == null) {
      return -1;
    } else {
      final double absoluteOffsetToViewport = tagOffsetInViewport.offset;
      if (alignment == 0.5) {
        return absoluteOffsetToViewport;
      } else if (alignment == 0) {
        return absoluteOffsetToViewport - beginGetter(viewportBoundaryGetter());
      } else {
        return absoluteOffsetToViewport + endGetter(viewportBoundaryGetter());
      }
    }
  }

  /// 获取指定项在视窗的偏移
  RevealedOffset? _getRevealedOffset(int index, double alignment) {
    final ctx = _items[index]?.context;
    if (ctx == null) {
      return null;
    }
    final renderBox = ctx.findRenderObject()!;
    assert(Scrollable.of(ctx) != null);
    final RenderAbstractViewport viewport =
        RenderAbstractViewport.of(renderBox)!;
    final revealedOffset = viewport.getOffsetToReveal(renderBox, alignment);
    return revealedOffset;
  }
}

///
enum ScrollToIndexPreferPosition {
  ///
  begin,

  ///
  middle,

  ///
  end
}

void _cancelAllHighlights([AutoScrollTagState? state]) {
  for (final tag in _highlights.keys) {
    tag._cancelController(reset: tag != state);
  }

  _highlights.clear();
}

///
class AutoScrollTag extends StatefulWidget {
  ///
  final ScrollToIndexController controller;

  ///
  final int index;

  ///
  final Widget child;

  ///
  final Color? color;

  ///
  final Color? highlightColor;

  ///
  final bool disabled;

  ///
  const AutoScrollTag({
    required Key key,
    required this.controller,
    required this.index,
    required this.child,
    this.color,
    this.highlightColor,
    this.disabled = false,
  }) : super(key: key);

  @override
  AutoScrollTagState createState() {
    return AutoScrollTagState<AutoScrollTag>();
  }
}

Map<AutoScrollTagState, AnimationController?> _highlights =
    <AutoScrollTagState, AnimationController?>{};

///
class AutoScrollTagState<W extends AutoScrollTag> extends State<W>
    with TickerProviderStateMixin {
  AnimationController? _controller;

  @override
  void initState() {
    super.initState();
    if (!widget.disabled) {
      register(widget.index);
    }
  }

  @override
  void dispose() {
    _cancelController();
    if (!widget.disabled) {
      unregister(widget.index);
    }
    _controller = null;
    _highlights.remove(this);
    super.dispose();
  }

  @override
  void didUpdateWidget(W oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.index != widget.index ||
        oldWidget.key != widget.key ||
        oldWidget.disabled != widget.disabled) {
      if (!oldWidget.disabled) unregister(oldWidget.index);

      if (!widget.disabled) register(widget.index);
    }
  }

  ///
  void register(int index) {
    widget.controller._items[index] = this;
  }

  ///
  void unregister(int index) {
    _cancelController();
    _highlights.remove(this);
    if (widget.controller._items[index] == this) {
      widget.controller._items.remove(index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBoxTransition(
        decoration: DecorationTween(
                begin: widget.color != null
                    ? BoxDecoration(color: widget.color)
                    : const BoxDecoration(),
                end: widget.color != null
                    ? BoxDecoration(color: widget.color)
                    : BoxDecoration(color: widget.highlightColor))
            .animate(_controller ?? kAlwaysDismissedAnimation),
        child: widget.child);
  }

  ///
  DateTime? _startKey;

  ///
  Future highlight({
    bool cancelExisting = true,
    Duration highlightDuration = _highlightDuration,
    bool animated = true,
  }) async {
    if (!mounted) return null;

    if (cancelExisting) {
      _cancelAllHighlights(this);
    }

    if (_highlights.containsKey(this)) {
      assert(_controller != null);
      _controller!.stop();
    }

    if (_controller == null) {
      _controller = AnimationController(vsync: this);
      _highlights[this] = _controller;
    }

    final startKey0 = _startKey = DateTime.now();
    const animationShow = 1.0;
    setState(() {});
    if (animated) {
      await _controller!
          .animateTo(animationShow, duration: defaultScrollAnimationDuration);
    } else {
      _controller!.value = animationShow;
    }
    await Future<void>.delayed(highlightDuration);

    if (startKey0 == _startKey) {
      if (mounted) {
        setState(() {});
        const animationHide = 0.0;
        if (animated) {
          await _controller!.animateTo(animationHide,
              duration: defaultScrollAnimationDuration);
        } else {
          _controller!.value = animationHide;
        }
      }

      _controller = null;
      _highlights.remove(this);
    }
    return null;
  }

  void _cancelController({bool reset = true}) {
    if (_controller != null) {
      if (_controller!.isAnimating) _controller!.stop();

      if (reset && _controller!.value != 0.0) _controller!.value = 0.0;
    }
  }
}
