import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';

import 'package:keframe/frame_separate_widget.dart';
import 'package:keframe/size_cache_widget.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

import 'list/list_library.dart';
import 'list/list_types.dart';
import 'rendering/sliver_waterfall_flow.dart';
import 'widgets/grid_view.dart';
import 'widgets/list_view.dart';
import 'widgets/waterfall_flow_view.dart';

part 'cache/cache.dart';

part 'list_controller.dart';

/// 渲染列表子元素
typedef DSListItemBuilder<ItemType> = Widget Function(
    ItemType item, int index);

/// 挂载、卸载
typedef DSListItemMount<ItemType> = void Function(ItemType item, int index);

/// 序列化
typedef DSListItemDataFromJson<ItemType> = ItemType Function(
    Map<String, dynamic>);

/// 序列化
typedef DSListItemDataToJson<ItemType> = Map<String, dynamic> Function(
    ItemType item);

/// 请求网络数据
typedef DSListRequestNetworkData<ItemType>
= Future<DSListRequestNetworkResult<ItemType>> Function(int pageIndex);

/// 请求返回
class DSListRequestNetworkResult<ItemType> {
  /// 构造
  DSListRequestNetworkResult({
    this.success = true,
    this.noMore = false,
    this.data,
  });

  /// 是否成功
  final bool success;

  /// 是否还有更多
  final bool noMore;

  /// 分页列表
  final List<ItemType>? data;
}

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
class DSList<ItemType> extends StatefulWidget {
  /// 列表控制器
  final DSListController? listController;

  /// 滚动控制器
  final ScrollController? scrollController;

  /// 刷新控制器
  final DSRefresherController? refreshController;

  /// 滚动方向 [ScrollView.scrollDirection]
  final Axis scrollDirection;

  /// 反向 [ScrollView.reverse]
  final bool reverse;

  /// [ScrollView.primary]
  final bool primary;

  /// [ScrollView.contentPadding]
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
  final double cacheExtent;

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
  final DSRefresherHeader? header;

  /// [EasyRefresh.headerIndex]
  final int headerIndex;

  /// 加载尾部
  final DSRefresherFooter? footer;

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

  /// ------

  /// 是否分帧渲染
  final bool frameRendering;

  /// 分帧渲染占位
  final DSListItemBuilder<ItemType>? frameRenderingPlaceholderBuilder;

  /// ------

  ///
  final bool refreshable;

  ///
  final bool loadable;

  ///
  final bool cacheable;

  ///
  final String? cacheKey;

  ///
  final int cacheCount;

  ///
  final int loadCacheExtent;

  ///
  final int loadCachePageCount;

  ///
  final int requestNetworkExtent;

  /// 序列化
  final DSListItemDataFromJson<ItemType>? dataFromJson;

  /// 序列化
  final DSListItemDataToJson<ItemType>? dataToJson;

  /// 请求网络数据
  final DSListRequestNetworkData<ItemType> requestNetworkData;

  /// 渲染子项
  final DSListItemBuilder<ItemType> itemBuilder;

  /// 列表
  const DSList.list({
    Key? key,
    this.listController,
    this.scrollController,
    this.refreshController,
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.primary = false,
    this.padding,
    this.itemExtent,
    this.addAutomaticKeepAlives = true,
    this.addRepaintBoundaries = true,
    this.addSemanticIndexes = true,
    this.cacheExtent = 700,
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
    this.closeToTrailing = false,
    this.lastChildLayoutTypeBuilder,
    this.onExposure,
    this.onRecycle,

    /// ------

    this.frameRendering = true,
    this.frameRenderingPlaceholderBuilder,

    /// ------

    this.refreshable = true,
    this.loadable = true,
    this.cacheable = true,
    this.cacheKey,
    this.cacheCount = 50,
    this.loadCacheExtent = 20,
    this.loadCachePageCount = 50,
    this.requestNetworkExtent = 25,
    this.dataFromJson,
    this.dataToJson,
    required this.requestNetworkData,
    required this.itemBuilder,
  })
      : assert(!frameRendering ||
      (frameRendering && frameRenderingPlaceholderBuilder != null)),
        assert(!cacheable ||
            (cacheable && dataFromJson != null && dataToJson != null)),
        listType = DSListType.listView,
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
    this.listController,
    this.scrollController,
    this.refreshController,
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.primary = false,
    this.padding,
    this.itemExtent,
    this.addAutomaticKeepAlives = true,
    this.addRepaintBoundaries = true,
    this.addSemanticIndexes = true,
    this.cacheExtent = 500,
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
    this.closeToTrailing = false,
    this.lastChildLayoutTypeBuilder,
    this.onExposure,
    this.onRecycle,
    required this.gridCrossAxisCount,
    this.gridMainAxisSpacing = 0.0,
    this.gridCrossAxisSpacing = 0.0,

    /// ------

    this.frameRendering = true,
    this.frameRenderingPlaceholderBuilder,

    /// ------

    this.refreshable = true,
    this.loadable = true,
    this.cacheable = true,
    this.cacheKey,
    this.cacheCount = 50,
    this.loadCacheExtent = 20,
    this.loadCachePageCount = 50,
    this.requestNetworkExtent = 25,
    this.dataFromJson,
    this.dataToJson,
    required this.requestNetworkData,
    required this.itemBuilder,
  })
      : assert(!frameRendering ||
      (frameRendering && frameRenderingPlaceholderBuilder != null)),
        assert(!cacheable ||
            (cacheable && dataFromJson != null && dataToJson != null)),
        listType = DSListType.gridView,
        waterfallFlowCrossAxisCount = 1,
        waterfallFlowMainAxisSpacing = 0,
        waterfallFlowCrossAxisSpacing = 0,
        super(key: key);

  /// 宫格
  const DSList.waterfallFlow({
    Key? key,
    this.listController,
    this.scrollController,
    this.refreshController,
    this.scrollDirection = Axis.vertical,
    this.reverse = false,
    this.primary = false,
    this.padding,
    this.itemExtent,
    this.addAutomaticKeepAlives = true,
    this.addRepaintBoundaries = true,
    this.addSemanticIndexes = true,
    this.cacheExtent = 500,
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
    this.closeToTrailing = false,
    this.lastChildLayoutTypeBuilder,
    this.onExposure,
    this.onRecycle,
    this.waterfallFlowCrossAxisCount = 1,
    this.waterfallFlowMainAxisSpacing = 0,
    this.waterfallFlowCrossAxisSpacing = 0,

    /// ------

    this.frameRendering = true,
    this.frameRenderingPlaceholderBuilder,

    /// ------

    this.refreshable = true,
    this.loadable = true,
    this.cacheable = true,
    this.cacheKey,
    this.cacheCount = 50,
    this.loadCacheExtent = 20,
    this.loadCachePageCount = 50,
    this.requestNetworkExtent = 25,
    this.dataFromJson,
    this.dataToJson,
    required this.requestNetworkData,
    required this.itemBuilder,
  })
      : assert(!frameRendering ||
      (frameRendering && frameRenderingPlaceholderBuilder != null)),
        assert(!cacheable ||
            (cacheable && dataFromJson != null && dataToJson != null)),
        listType = DSListType.waterfallFlowView,
        gridCrossAxisCount = 1,
        gridMainAxisSpacing = 0.0,
        gridCrossAxisSpacing = 0.0,
        super(key: key);

  @override
  _DSListState<ItemType> createState() => _DSListState<ItemType>();
}

/// 列表状态
class _DSListState<ItemType> extends State<DSList<ItemType>> {
  /// 默认滚动控制器
  final _defaultScrollController = ScrollController();

  /// 滚动控制器
  ScrollController get scrollController =>
      widget.scrollController ??
          (widget.primary ? PrimaryScrollController.of(context) : null) ??
          _defaultScrollController;

  /// 默认滚动控制器
  final _defaultRefreshController = DSRefresherController();

  /// 滚动控制器
  DSRefresherController get refreshController =>
      widget.refreshController ?? _defaultRefreshController;

  /// 缓存控制器
  late DSListCacheController<ItemType> cacheController;

  /// 是否还有更多
  bool _noMore = false;

  /// 数据项总数
  int get _itemCount => cacheController.itemCount;

  /// 默认头部
  final _defaultHeader = DSRefresherClassicalHeader(
    refreshText: '下拉刷新',
    refreshReadyText: '释放立即刷新',
    refreshingText: '刷新中...',
    refreshedText: '刷新完成',
    refreshFailedText: '刷新失败',
    noMoreText: '没有更多了',
    infoText: '最近更新 %T',
  );

  /// 默认尾部
  final _defaultFooter = DSRefresherClassicalFooter(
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
    if (widget.listController != null) {
      widget.listController!.listState = this;
    }
    cacheController = DSListCacheController<ItemType>(
      listState: this,
      cacheable: widget.cacheable,
      cacheKey: widget.cacheKey,
      dataFromJson: widget.dataFromJson,
      dataToJson: widget.dataToJson,
    );
    if (widget.firstRefresh && !widget.refreshable) {
      requestNetwork(1);
    }
    super.initState();
  }

  @override
  void didUpdateWidget(DSList<ItemType> oldWidget) {
    if (oldWidget.listController != widget.listController) {
      widget.listController!.listState = this;
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    cacheController.clear();
    super.dispose();
  }

  /// 请求网络数据
  Future<void> requestNetwork(int page) async {
    // 正在加载中
    if (cacheController.isLoadingNetworkData) {
      return;
    }
    // 关闭网络请求
    cacheController.unableNetworkLoading();
    // 下拉刷新清除数据
    if (page == 1) {
      _noMore = false;
      refreshController.resetLoadState();
    }
    // 无更多
    if (_noMore) {
      /// 开启网络请求
      cacheController.enableNetworkLoading();
      return;
    }
    // 请求返回是否还有更多
    final result = await widget.requestNetworkData(page);
    // 是否还有更多
    _noMore = result.noMore;
    // 下拉刷新清除数据
    if (page == 1) {
      cacheController.clear();
    }
    if (result.data != null && result.data!.isNotEmpty) {
      cacheController.addAll(result.data);
    }
    // 完成刷新
    if (page == 1) {
      refreshController.finishRefresh(
        success: result.success,
        noMore: result.noMore,
      );
    }
    // 完成加载
    if (page != 1 || _noMore) {
      refreshController.finishLoad(
        success: result.success,
        noMore: result.noMore,
      );
    }

    // 开启网络请求
    cacheController.enableNetworkLoading();
    // 更新
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final _buildWidget = DSRefresher(
      controller: refreshController,
      // scrollController: scrollController,
      taskIndependence: widget.taskIndependence,
      header: widget.header ?? _defaultHeader,
      headerIndex: widget.headerIndex,
      footer: widget.footer ?? _defaultFooter,
      firstRefresh: widget.firstRefresh && widget.refreshable,
      firstRefreshWidget: widget.firstRefreshWidget,
      emptyWidget: _itemCount > 0 ? null : (widget.emptyWidget ??
          const SizedBox.expand()),
      topBouncing: widget.topBouncing,
      bottomBouncing: widget.bottomBouncing,
      onRefresh: widget.refreshable ? () => requestNetwork(1) : null,
      onLoad: widget.loadable
          ? () => requestNetwork(cacheController.pageCount)
          : null,
      child: _listBuilder(),
    );

    if (widget.frameRendering &&
        (widget.listType != DSListType.listView ||
            (widget.listType == DSListType.listView &&
                widget.itemExtent == null))) {
      return SizeCacheWidget(child: _buildWidget);
    }
    return _buildWidget;
  }

  /// 自定义列表渲染
  Widget _listBuilder() {
    final _listDelegate = DSListDelegate(
      closeToTrailing: widget.closeToTrailing,
      lastChildLayoutTypeBuilder: widget.lastChildLayoutTypeBuilder,
      onExposure: widget.onExposure,
      onRecycle: widget.onRecycle,
    );
    late Widget _listWidget;
    switch (widget.listType) {
      case DSListType.listView:
        _listWidget = DSListView.builder(
          scrollDirection: widget.scrollDirection,
          reverse: widget.reverse,
          // controller: scrollController,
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
          listDelegate: _listDelegate,
          itemCount: _itemCount,
          itemBuilder: _itemBuilder,
        );
        break;
      case DSListType.gridView:
        final gridDelegate = SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: widget.gridCrossAxisCount,
          mainAxisSpacing: widget.gridMainAxisSpacing,
          crossAxisSpacing: widget.gridCrossAxisSpacing,
        );
        _listWidget = DSGridView.builder(
          scrollDirection: widget.scrollDirection,
          reverse: widget.reverse,
          // controller: scrollController,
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
          listDelegate: _listDelegate,
          gridDelegate: gridDelegate,
          itemCount: _itemCount,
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
        _listWidget = DSWaterfallFlow.builder(
          scrollDirection: widget.scrollDirection,
          reverse: widget.reverse,
          // controller: scrollController,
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
          itemCount: _itemCount,
          itemBuilder: _itemBuilder,
        );
        break;
    }
    return _listWidget;
  }

  Widget _itemBuilder(BuildContext context, int index) {
    const _emptyWidget = const SizedBox.shrink();
    if (index > _itemCount) {
      return _emptyWidget;
    }
    final item = cacheController.dataAt(index);
    if (item == null) {
      return const SizedBox.shrink();
    }
    late Widget _itemWidget;
    if (widget.cacheable) {
      _itemWidget = DSListItemCacheBuilder<ItemType>(
        index: index,
        item: item,
        onMount: cacheController.callMount,
        onUnMount: cacheController.callUnMount,
        builder: (cachedItem, index) {
          _itemWidget = widget.itemBuilder(cachedItem, index);
          if (widget.frameRendering &&
              widget.frameRenderingPlaceholderBuilder != null) {
            return FrameSeparateWidget(
              index: index,
              placeHolder:
              widget.frameRenderingPlaceholderBuilder!(item, index),
              child: _itemWidget,
            );
          }
          return _itemWidget;
        },
      );
    } else {
      _itemWidget = widget.itemBuilder(item, index);
      if (widget.frameRendering &&
          widget.frameRenderingPlaceholderBuilder != null) {
        return FrameSeparateWidget(
          index: index,
          placeHolder: widget.frameRenderingPlaceholderBuilder!(item, index),
          child: _itemWidget,
        );
      }
    }
    return _itemWidget;
  }
}
