import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:weclubbing/design_widgets/list/widgets/waterfall_flow_view.dart';

import 'list/list_library.dart';
import 'list/list_types.dart';
import 'list_controller.dart';
import 'rendering/sliver_waterfall_flow.dart';
import 'widgets/grid_view.dart';
import 'widgets/list_view.dart';

/// 列表类型
enum DSListType {
  /// 列表
  listView,

  /// 宫格
  gridView,

  /// 瀑布流
  waterfallFlowView,
}

///
class DSList extends StatefulWidget {
  /// 滚动方向 [ScrollView.scrollDirection]
  final Axis scrollDirection;

  /// 反向 [ScrollView.reverse]
  final bool reverse;

  /// [ScrollView.primary]
  final bool primary;

  /// [ScrollView.padding]
  final EdgeInsetsGeometry? padding;

  /// 列表项固定高度
  final double? itemExtent;

  /// 列表项视图缓存 [SliverChildBuilderDelegate.addAutomaticKeepAlives]
  final bool addAutomaticKeepAlives;

  /// [SliverChildBuilderDelegate.addRepaintBoundaries]
  final bool addRepaintBoundaries;

  /// [SliverChildBuilderDelegate.addSemanticIndexes]
  final bool addSemanticIndexes;

  /// 滚动缓冲区 [ScrollView.cacheExtent]
  final double? cacheExtent;

  /// [ScrollView.semanticChildCount]
  final int? semanticChildCount;

  /// [ScrollView.dragStartBehavior]
  final DragStartBehavior dragStartBehavior;

  /// [ScrollView.keyboardDismissBehavior]
  final ScrollViewKeyboardDismissBehavior keyboardDismissBehavior;

  /// [ScrollView.restorationId]
  final String? restorationId;

  /// [ScrollView.clipBehavior]
  final Clip clipBehavior;

  /// [EasyRefresh.taskIndependence]
  final bool taskIndependence;

  /// 刷新头部
  final Header? header;

  /// [EasyRefresh.headerIndex]
  final int headerIndex;

  /// 加载尾部
  final Footer? footer;

  /// 首次进入刷新 [EasyRefresh.firstRefresh]
  final bool firstRefresh;

  /// [EasyRefresh.firstRefreshWidget]
  final Widget? firstRefreshWidget;

  /// [EasyRefresh.emptyWidget]
  final Widget? emptyWidget;

  /// [EasyRefresh.topBouncing]
  final bool topBouncing;

  /// [EasyRefresh.bottomBouncing]
  final bool bottomBouncing;

  /// 列表控制器
  final DSListController controller;

  /// 列表类型
  final DSListType listType;

  /// [DSListDelegate.closeToTrailing]
  final bool closeToTrailing;

  /// [DSListDelegate.lastChildLayoutTypeBuilder]
  final DSListLastChildLayoutTypeBuilder? lastChildLayoutTypeBuilder;

  /// [DSListDelegate.onExposure]
  final DSListOnExposure? onExposure;

  /// [DSListDelegate.onRecycle]
  final DSListOnRecycle? onRecycle;

  /// 宫格列数 [SliverGridDelegateWithFixedCrossAxisCount.crossAxisCount]
  final int gridCrossAxisCount;

  /// 宫格主轴间隔 [DSSliverWaterfallFlowDelegateWithFixedCrossAxisCount.mainAxisSpacing]
  final double gridMainAxisSpacing;

  /// 宫格副轴间隔 [DSSliverWaterfallFlowDelegateWithFixedCrossAxisCount.crossAxisSpacing]
  final double gridCrossAxisSpacing;

  /// 瀑布流列数 [DSSliverWaterfallFlowDelegateWithFixedCrossAxisCount.crossAxisCount]
  final int waterfallFlowCrossAxisCount;

  /// 瀑布流主轴间隔 [DSSliverWaterfallFlowDelegateWithFixedCrossAxisCount.mainAxisSpacing]
  final double waterfallFlowMainAxisSpacing;

  /// 瀑布流副轴间隔 [DSSliverWaterfallFlowDelegateWithFixedCrossAxisCount.crossAxisSpacing]
  final double waterfallFlowCrossAxisSpacing;

  /// 列表
  const DSList.list({
    Key? key,
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.primary = false,
    this.padding,
    this.itemExtent,
    this.addAutomaticKeepAlives = true,
    this.addRepaintBoundaries = true,
    this.addSemanticIndexes = true,
    this.cacheExtent,
    this.semanticChildCount,
    this.dragStartBehavior = DragStartBehavior.start,
    this.keyboardDismissBehavior = ScrollViewKeyboardDismissBehavior.manual,
    this.restorationId,
    this.clipBehavior = Clip.hardEdge,
    this.taskIndependence = true,
    this.header,
    this.headerIndex = 0,
    this.footer,
    this.firstRefresh = true,
    this.firstRefreshWidget,
    this.emptyWidget,
    this.topBouncing = true,
    this.bottomBouncing = true,
    required this.controller,
    this.closeToTrailing = false,
    this.lastChildLayoutTypeBuilder,
    this.onExposure,
    this.onRecycle,
  })  : listType = DSListType.listView,
        gridCrossAxisCount = 1,
        gridMainAxisSpacing = 0.0,
        gridCrossAxisSpacing = 0.0,
        waterfallFlowCrossAxisCount = 1,
        waterfallFlowMainAxisSpacing = 0,
        waterfallFlowCrossAxisSpacing = 0,
        super(key: key);

  /// 宫格
  const DSList.grid({
    Key? key,
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.primary = false,
    this.padding,
    this.itemExtent,
    this.addAutomaticKeepAlives = true,
    this.addRepaintBoundaries = true,
    this.addSemanticIndexes = true,
    this.cacheExtent,
    this.semanticChildCount,
    this.dragStartBehavior = DragStartBehavior.start,
    this.keyboardDismissBehavior = ScrollViewKeyboardDismissBehavior.manual,
    this.restorationId,
    this.clipBehavior = Clip.hardEdge,
    this.taskIndependence = true,
    this.header,
    this.headerIndex = 0,
    this.footer,
    this.firstRefresh = true,
    this.firstRefreshWidget,
    this.emptyWidget,
    this.topBouncing = true,
    this.bottomBouncing = true,
    required this.controller,
    this.closeToTrailing = false,
    this.lastChildLayoutTypeBuilder,
    this.onExposure,
    this.onRecycle,
    required this.gridCrossAxisCount,
    this.gridMainAxisSpacing = 0.0,
    this.gridCrossAxisSpacing = 0.0,
  })  : listType = DSListType.gridView,
        waterfallFlowCrossAxisCount = 1,
        waterfallFlowMainAxisSpacing = 0,
        waterfallFlowCrossAxisSpacing = 0,
        super(key: key);

  /// 宫格
  const DSList.waterfallFlow({
    Key? key,
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.primary = false,
    this.padding,
    this.itemExtent,
    this.addAutomaticKeepAlives = true,
    this.addRepaintBoundaries = true,
    this.addSemanticIndexes = true,
    this.cacheExtent,
    this.semanticChildCount,
    this.dragStartBehavior = DragStartBehavior.start,
    this.keyboardDismissBehavior = ScrollViewKeyboardDismissBehavior.manual,
    this.restorationId,
    this.clipBehavior = Clip.hardEdge,
    this.taskIndependence = true,
    this.header,
    this.headerIndex = 0,
    this.footer,
    this.firstRefresh = true,
    this.firstRefreshWidget,
    this.emptyWidget,
    this.topBouncing = true,
    this.bottomBouncing = true,
    required this.controller,
    this.closeToTrailing = false,
    this.lastChildLayoutTypeBuilder,
    this.onExposure,
    this.onRecycle,
    this.waterfallFlowCrossAxisCount = 1,
    this.waterfallFlowMainAxisSpacing = 0,
    this.waterfallFlowCrossAxisSpacing = 0,
  })  : listType = DSListType.waterfallFlowView,
        gridCrossAxisCount = 1,
        gridMainAxisSpacing = 0.0,
        gridCrossAxisSpacing = 0.0,
        super(key: key);

  @override
  _DSListState createState() => _DSListState();
}

/// 列表状态
class _DSListState extends State<DSList> {
  /// 滚动控制器
  ScrollController? get scrollController =>
      widget.controller.scrollController ??
      (widget.primary ? PrimaryScrollController.of(context) : null);

  ///
  int get _itemCount => widget.controller.itemCount;

  ///
  Header get _defaultHeader => ClassicalHeader(
        refreshText: '下拉刷新',
        refreshReadyText: '释放立即刷新',
        refreshingText: '刷新中...',
        refreshedText: '刷新完成',
        refreshFailedText: '刷新失败',
        noMoreText: '没有更多了',
        infoText: '最近更新 %T',
      );

  ///
  Footer get _defaultFooter => ClassicalFooter(
        loadText: '下拉加载',
        loadReadyText: '释放立即加载',
        loadingText: '加载中...',
        loadedText: '加载完成',
        loadFailedText: '加载失败',
        noMoreText: '没有更多了',
        infoText: '最近更新 %T',
      );

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    widget.controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final itemCount = _itemCount;
    // 添加刷新
    return EasyRefresh(
      controller: widget.controller.refreshController,
      scrollController: scrollController,
      taskIndependence: widget.taskIndependence,
      header: widget.header ?? _defaultHeader,
      headerIndex: widget.headerIndex,
      footer: widget.footer ?? _defaultFooter,
      firstRefresh: widget.firstRefresh,
      firstRefreshWidget: widget.firstRefreshWidget,
      emptyWidget: itemCount > 0 ? null : widget.emptyWidget,
      topBouncing: widget.topBouncing,
      bottomBouncing: widget.bottomBouncing,
      onRefresh: () async {
        await widget.controller.fetchData(1);
        setState(() {});
      },
      onLoad: () async {
        await widget.controller.fetchData(widget.controller.pageCount);
        setState(() {});
      },
      child: _listBuilder(),
      // builder: _listBuilder,
    );
  }

  /// 自定义列表渲染
  Widget _listBuilder() {
    final itemCount = _itemCount;
    final listDelegate = DSListDelegate(
      closeToTrailing: widget.closeToTrailing,
      lastChildLayoutTypeBuilder: widget.lastChildLayoutTypeBuilder,
      onExposure: widget.onExposure,
      onRecycle: widget.onRecycle,
    );
    late Widget listWidget;
    switch (widget.listType) {
      case DSListType.listView:
        listWidget = DSListView.builder(
          scrollDirection: widget.scrollDirection,
          reverse: widget.reverse,
          controller: scrollController,
          primary: widget.primary,
          padding: widget.padding,
          itemExtent: widget.itemExtent,
          addAutomaticKeepAlives: widget.addAutomaticKeepAlives,
          addRepaintBoundaries: widget.addRepaintBoundaries,
          addSemanticIndexes: widget.addSemanticIndexes,
          cacheExtent: widget.cacheExtent,
          semanticChildCount: widget.semanticChildCount,
          dragStartBehavior: widget.dragStartBehavior,
          keyboardDismissBehavior: widget.keyboardDismissBehavior,
          restorationId: widget.restorationId,
          clipBehavior: widget.clipBehavior,
          listDelegate: listDelegate,
          itemCount: itemCount,
          itemBuilder: _itemBuilder,
        );
        break;
      case DSListType.gridView:
        final gridDelegate = SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: widget.gridCrossAxisCount,
          mainAxisSpacing: widget.gridMainAxisSpacing,
          crossAxisSpacing: widget.gridCrossAxisSpacing,
        );
        listWidget = DSGridView.builder(
          scrollDirection: widget.scrollDirection,
          reverse: widget.reverse,
          controller: scrollController,
          primary: widget.primary,
          padding: widget.padding,
          addAutomaticKeepAlives: widget.addAutomaticKeepAlives,
          addRepaintBoundaries: widget.addRepaintBoundaries,
          addSemanticIndexes: widget.addSemanticIndexes,
          cacheExtent: widget.cacheExtent,
          semanticChildCount: widget.semanticChildCount,
          dragStartBehavior: widget.dragStartBehavior,
          keyboardDismissBehavior: widget.keyboardDismissBehavior,
          restorationId: widget.restorationId,
          clipBehavior: widget.clipBehavior,
          listDelegate: listDelegate,
          gridDelegate: gridDelegate,
          itemCount: itemCount,
          itemBuilder: _itemBuilder,
        );
        break;
      case DSListType.waterfallFlowView:
        final gridDelegate =
            DSSliverWaterfallFlowDelegateWithFixedCrossAxisCount(
          crossAxisCount: widget.waterfallFlowCrossAxisCount,
          mainAxisSpacing: widget.waterfallFlowMainAxisSpacing,
          crossAxisSpacing: widget.waterfallFlowCrossAxisSpacing,
          closeToTrailing: widget.closeToTrailing,
          lastChildLayoutTypeBuilder: widget.lastChildLayoutTypeBuilder,
          onRecycle: widget.onRecycle,
          onExposure: widget.onExposure,
        );
        listWidget = DSWaterfallFlow.builder(
          scrollDirection: widget.scrollDirection,
          reverse: widget.reverse,
          controller: scrollController,
          primary: widget.primary,
          padding: widget.padding,
          addAutomaticKeepAlives: widget.addAutomaticKeepAlives,
          addRepaintBoundaries: widget.addRepaintBoundaries,
          addSemanticIndexes: widget.addSemanticIndexes,
          cacheExtent: widget.cacheExtent,
          semanticChildCount: widget.semanticChildCount,
          dragStartBehavior: widget.dragStartBehavior,
          keyboardDismissBehavior: widget.keyboardDismissBehavior,
          restorationId: widget.restorationId,
          clipBehavior: widget.clipBehavior,
          gridDelegate: gridDelegate,
          itemCount: itemCount,
          itemBuilder: _itemBuilder,
        );
        break;
    }
    return listWidget;
  }

  Widget _itemBuilder(BuildContext context, int index) {
    return widget.controller.cacheItemBuilder(
      index,
    );
  }
}
