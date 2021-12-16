import 'dart:convert';
import 'dart:math';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:keframe/frame_separate_widget.dart';
import 'package:keframe/size_cache_widget.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/widgets/sliver_list.dart';
import 'package:weclubbing_design/widgets/list/widgets/sliver_waterfall_flow.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

import 'list/list_library.dart';
import 'list/list_types.dart';
import 'rendering/sliver_waterfall_flow.dart';
import 'widgets/grid_view.dart';
import 'widgets/list_view.dart';
import 'widgets/waterfall_flow_view.dart';

part 'cache/cache.dart';

part 'list_controller.dart';

/// 渲染分片列表元素函数类型(slivers)
///
/// 参数：
///
/// * context - 类型 [BuildContext] - 上下文
///
/// 返回：
///
/// [List] [Widget] 分片列表
///
typedef DSListSliversBuilder = List<Widget> Function(
    BuildContext context, Widget sliverList);

/// 渲染列表子元素函数类型
///
/// 参数：
///
/// * item - 类型 [ItemType] 为泛型 - 列表项数据模型
/// * index - 类型 [int] - 列表项下标
///
/// 返回：
///
/// 无
///
typedef DSListItemBuilder<ItemType> = Widget Function(ItemType item, int index);

/// 列表项挂载、卸载函数类型
///
/// 参数：
///
/// * item - 类型 [ItemType] 为泛型 - 列表项数据模型
/// * index - 类型 [int] - 列表项下标
///
/// 返回：
///
/// 无
///
typedef DSListItemMount<ItemType> = void Function(ItemType item, int index);

/// 列表项数据序列化为 [ItemType] 函数类型
///
/// 参数：
///
/// * json - 类型 [Map] - 列表项json数据
///
/// 返回：
///
/// * item - 类型 [ItemType] 为泛型 - 列表项数据模型
///
typedef DSListItemDataFromJson<ItemType> = ItemType Function(
    Map<String, dynamic> json);

/// 列表项数据序列化为 [Map] 函数类型
///
/// 参数：
///
/// * item - 类型 [ItemType] 为泛型 - 列表项数据模型
///
/// 返回：
///
/// * json - 类型 [Map] - 列表项json数据
///
typedef DSListItemDataToJson<ItemType> = Map<String, dynamic> Function(
    ItemType item);

/// 列表请求网络数据函数类型
///
/// 参数：
///
/// * pageIndex - 类型 [int] - 分页加载第几页，从1开始
///
/// 返回：
///
/// [DSListRequestNetworkResult] - [ItemType] 泛型
///
typedef DSListRequestNetworkData<ItemType>
    = Future<DSListRequestNetworkResult<ItemType>> Function(int pageIndex);

/// 列表请求返回函数类型
///
/// 参数：
///
/// * success - 类型 [bool] - 是否成功
/// 对于第一页若不成功，则头部出现相应提示
/// 对于非第一页若不成功，则底部出现相应提示
/// * noMore - 类型 [bool] - 是否还有更多
/// 分页加载时，若没有更多，底部出现相应提示
/// * data - 类型 [List] - [ItemType] 泛型 - 列表分页第几页的数据数组
///
/// 返回：
///
/// [DSListRequestNetworkResult] - [ItemType] 泛型
///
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

/// 列表
class DSList<ItemType> extends StatefulWidget {
  /// 列表控制器 [DSListController]
  final DSListController<ItemType>? listController;

  /// 刷新控制器 [DSRefresherController] 可不传，直接使用 [listController]
  final DSRefresherController? refreshController;

  /// 滚动控制器 [ScrollController] 可不传，直接使用 [listController]
  final ScrollController? scrollController;

  /// 滚动动作 [ScrollPhysics]
  final ScrollPhysics? physics;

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

  /// [DSRefresher.taskIndependence]
  final bool taskIndependence;

  /// 刷新头部
  final DSRefresherHeader? refresherHeader;

  /// [DSRefresher.headerIndex]
  final int headerIndex;

  /// 加载尾部
  final DSRefresherFooter? refresherFooter;

  /// 首次进入刷新 [DSRefresher.firstRefresh]
  final bool firstRefresh;

  // /// [DSRefresher.firstRefreshWidget]
  // final Widget? firstRefreshWidget;
  //
  // /// [DSRefresher.emptyWidget]
  // final Widget? emptyWidget;

  /// [DSRefresher.topBouncing]
  final bool topBouncing;

  /// [DSRefresher.bottomBouncing]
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

  /// 宫格主轴间隔 [SliverGridDelegateWithFixedCrossAxisCount.mainAxisSpacing]
  final double gridMainAxisSpacing;

  /// 宫格副轴间隔 [SliverGridDelegateWithFixedCrossAxisCount.crossAxisSpacing]
  final double gridCrossAxisSpacing;

  ///
  final double gridChildAspectRatio;

  ///
  final double gridMainAxisExtent;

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
  final DSListItemBuilder<ItemType>? itemBuilder;

  /// 头部
  final Widget? header;

  /// 尾部
  final Widget? footer;

  /// 未加载数量不足时，预加载更多，取值大于等于0，若为0则不加载
  final int triggerLoadNumber;

  /// 是否检查网络
  final bool enableCheckConnect;

  /// 网络恢复时，自动请求 [DSLoader.autoRequestWhenReconnect]
  final bool autoRequestWhenReconnect;

  /// 加载组件 [DSLoader.loadingWidget]
  final Widget? loadingWidget;

  /// 离线组件 [DSLoader.offlineWidget]
  final Widget? offlineWidget;

  /// 错误组件 [DSLoader.errorWidget]
  final Widget? errorWidget;

  /// 空组件 [DSLoader.emptyWidget]
  final Widget? emptyWidget;

  /// 是否分片列表
  final bool isSliver;

  /// 分片列表
  final DSListSliversBuilder? sliversBuilder;

  /// 列表
  ///
  /// 最小化使用方式
  /// ```dart
  /// DSList<ListItemInfoModel>.list(
  ///    requestNetworkData: _getData,
  ///    itemBuilder: _itemBuilder,
  ///    header: _header,
  ///    footer: _footer,
  /// );
  /// ```
  ///
  const DSList.list({
    Key? key,
    this.listController,
    this.refreshController,
    this.scrollController,
    this.physics,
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
    this.taskIndependence = false,
    this.refresherHeader,
    this.headerIndex = 0,
    this.refresherFooter,
    this.firstRefresh = true,
    this.topBouncing = true,
    this.bottomBouncing = true,
    this.closeToTrailing = false,
    this.lastChildLayoutTypeBuilder,
    this.onExposure,
    this.onRecycle,

    /// ------

    this.frameRendering = false,
    this.frameRenderingPlaceholderBuilder,

    /// ------

    this.refreshable = true,
    this.loadable = true,
    this.cacheable = false,
    this.cacheKey,
    this.cacheCount = 50,
    this.loadCacheExtent = 20,
    this.loadCachePageCount = 50,
    this.requestNetworkExtent = 25,
    this.dataFromJson,
    this.dataToJson,
    required this.requestNetworkData,
    required this.itemBuilder,
    this.header,
    this.footer,
    this.triggerLoadNumber = 10,
    this.enableCheckConnect = true,
    this.autoRequestWhenReconnect = true,
    this.loadingWidget,
    this.offlineWidget,
    this.errorWidget,
    this.emptyWidget,
  })  : assert(!frameRendering ||
            (frameRendering && frameRenderingPlaceholderBuilder != null)),
        assert(!cacheable ||
            (cacheable && dataFromJson != null && dataToJson != null)),
        assert(triggerLoadNumber >= 0),
        listType = DSListType.listView,
        gridCrossAxisCount = 1,
        gridMainAxisSpacing = 0.0,
        gridCrossAxisSpacing = 0.0,
        gridChildAspectRatio = 1.0,
        gridMainAxisExtent = 0,
        waterfallFlowCrossAxisCount = 1,
        waterfallFlowMainAxisSpacing = 0,
        waterfallFlowCrossAxisSpacing = 0,
        isSliver = false,
        sliversBuilder = null,
        super(key: key);

  /// 宫格
  ///
  /// 最小化使用方式
  /// ```dart
  /// DSList<ListItemInfoModel>.grid(
  ///    requestNetworkData: _getData,
  ///    itemBuilder: _itemBuilder,
  ///    gridCrossAxisCount: 2,
  ///    header: _header,
  ///    footer: _footer,
  /// );
  /// ```
  ///
  const DSList.grid({
    Key? key,
    this.listController,
    this.refreshController,
    this.scrollController,
    this.physics,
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
    this.taskIndependence = false,
    this.refresherHeader,
    this.headerIndex = 0,
    this.refresherFooter,
    this.firstRefresh = true,
    this.topBouncing = true,
    this.bottomBouncing = true,
    this.closeToTrailing = false,
    this.lastChildLayoutTypeBuilder,
    this.onExposure,
    this.onRecycle,
    required this.gridCrossAxisCount,
    this.gridMainAxisSpacing = 0.0,
    this.gridCrossAxisSpacing = 0.0,
    this.gridChildAspectRatio = 1.0,
    this.gridMainAxisExtent = 0,

    /// ------

    this.frameRendering = false,
    this.frameRenderingPlaceholderBuilder,

    /// ------

    this.refreshable = true,
    this.loadable = true,
    this.cacheable = false,
    this.cacheKey,
    this.cacheCount = 50,
    this.loadCacheExtent = 20,
    this.loadCachePageCount = 50,
    this.requestNetworkExtent = 25,
    this.dataFromJson,
    this.dataToJson,
    required this.requestNetworkData,
    required this.itemBuilder,
    this.header,
    this.footer,
    this.triggerLoadNumber = 10,
    this.enableCheckConnect = true,
    this.autoRequestWhenReconnect = true,
    this.loadingWidget,
    this.offlineWidget,
    this.errorWidget,
    this.emptyWidget,
  })  : assert(!frameRendering ||
            (frameRendering && frameRenderingPlaceholderBuilder != null)),
        assert(!cacheable ||
            (cacheable && dataFromJson != null && dataToJson != null)),
        assert(triggerLoadNumber >= 0),
        listType = DSListType.gridView,
        waterfallFlowCrossAxisCount = 1,
        waterfallFlowMainAxisSpacing = 0,
        waterfallFlowCrossAxisSpacing = 0,
        isSliver = false,
        sliversBuilder = null,
        super(key: key);

  /// 瀑布流
  ///
  /// 最小化使用方式
  /// ```dart
  /// DSList<ListItemInfoModel>.waterfallFlow(
  ///    requestNetworkData: _getData,
  ///    itemBuilder: _itemBuilder,
  ///    waterfallFlowCrossAxisCount: 2,
  ///    header: _header,
  ///    footer: _footer,
  /// );
  /// ```
  ///
  const DSList.waterfallFlow({
    Key? key,
    this.listController,
    this.refreshController,
    this.scrollController,
    this.physics,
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
    this.taskIndependence = false,
    this.refresherHeader,
    this.headerIndex = 0,
    this.refresherFooter,
    this.firstRefresh = true,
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

    this.frameRendering = false,
    this.frameRenderingPlaceholderBuilder,

    /// ------

    this.refreshable = true,
    this.loadable = true,
    this.cacheable = false,
    this.cacheKey,
    this.cacheCount = 50,
    this.loadCacheExtent = 20,
    this.loadCachePageCount = 50,
    this.requestNetworkExtent = 25,
    this.dataFromJson,
    this.dataToJson,
    required this.requestNetworkData,
    required this.itemBuilder,
    this.header,
    this.footer,
    this.triggerLoadNumber = 10,
    this.enableCheckConnect = true,
    this.autoRequestWhenReconnect = true,
    this.loadingWidget,
    this.offlineWidget,
    this.errorWidget,
    this.emptyWidget,
  })  : assert(!frameRendering ||
            (frameRendering && frameRenderingPlaceholderBuilder != null)),
        assert(!cacheable ||
            (cacheable && dataFromJson != null && dataToJson != null)),
        assert(triggerLoadNumber >= 0),
        listType = DSListType.waterfallFlowView,
        gridCrossAxisCount = 1,
        gridMainAxisSpacing = 0.0,
        gridCrossAxisSpacing = 0.0,
        gridChildAspectRatio = 1.0,
        gridMainAxisExtent = 0,
        isSliver = false,
        sliversBuilder = null,
        super(key: key);

  /// 分片列表
  ///
  /// 最小化使用方式
  /// ```dart
  /// DSList<ListItemInfoModel>.sliver(
  ///    requestNetworkData: _getData,
  ///    sliversBuilder: _sliversBuilder,
  ///    header: _header,
  ///    footer: _footer,
  /// );
  /// ```
  ///
  const DSList.sliver({
    Key? key,
    this.listController,
    this.refreshController,
    this.scrollController,
    this.physics,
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
    this.taskIndependence = false,
    this.refresherHeader,
    this.headerIndex = 0,
    this.refresherFooter,
    this.firstRefresh = true,
    this.topBouncing = true,
    this.bottomBouncing = true,
    this.listType = DSListType.listView,
    this.closeToTrailing = false,
    this.lastChildLayoutTypeBuilder,
    this.onExposure,
    this.onRecycle,
    this.gridCrossAxisCount = 1,
    this.gridMainAxisSpacing = 0.0,
    this.gridCrossAxisSpacing = 0.0,
    this.gridChildAspectRatio = 1.0,
    this.gridMainAxisExtent = 0,
    this.waterfallFlowCrossAxisCount = 1,
    this.waterfallFlowMainAxisSpacing = 0,
    this.waterfallFlowCrossAxisSpacing = 0,

    /// ------

    this.frameRendering = false,
    this.frameRenderingPlaceholderBuilder,

    /// ------

    this.refreshable = true,
    this.loadable = true,
    this.cacheable = false,
    this.cacheKey,
    this.cacheCount = 50,
    this.loadCacheExtent = 20,
    this.loadCachePageCount = 50,
    this.requestNetworkExtent = 25,
    this.dataFromJson,
    this.dataToJson,
    required this.requestNetworkData,
    required this.itemBuilder,
    this.header,
    this.footer,
    this.triggerLoadNumber = 10,
    this.enableCheckConnect = true,
    this.autoRequestWhenReconnect = true,
    this.loadingWidget,
    this.offlineWidget,
    this.errorWidget,
    this.emptyWidget,
    this.sliversBuilder,
  })  : assert(!frameRendering ||
            (frameRendering && frameRenderingPlaceholderBuilder != null)),
        assert(!cacheable ||
            (cacheable && dataFromJson != null && dataToJson != null)),
        assert(triggerLoadNumber >= 0),
        isSliver = true,
        super(key: key);

  @override
  _DSListState<ItemType> createState() => _DSListState<ItemType>();
}

/// 列表状态
class _DSListState<ItemType> extends State<DSList<ItemType>> {
  /// 默认列表控制器
  final _defaultListController = DSListController<ItemType>();

  /// 列表控制器
  DSListController<ItemType> get _listController =>
      widget.listController ?? _defaultListController;

  /// 默认滚动控制器
  final _defaultScrollController = ScrollController();

  /// 滚动控制器
  ScrollController? get scrollController => widget.primary
      ? null
      : (widget.scrollController ?? _defaultScrollController);

  /// 是否还有更多
  bool _firstRefreshed = false;

  /// 是否还有更多
  bool _noMore = false;

  /// 是否含有头部
  bool get hasHeader => widget.header != null;

  /// 是否含有空视图
  /// 若非普通列表且[isSliver]且有头部或尾部，无空视图
  bool get hasEmpty =>
      _listController.itemCount == 0 &&
      (!widget.isSliver ||
          (widget.isSliver &&
              widget.listType != DSListType.listView &&
              !hasHeader &&
              !hasFooter));

  /// 是否含有尾部
  bool get hasFooter => widget.footer != null;

  /// 数据项总数
  int _getItemCount() {
    int _count = _listController.itemCount;
    if (hasHeader) _count += 1;
    if (hasEmpty) _count += 1;
    if (hasFooter) _count += 1;
    return _count;
  }

  @override
  void initState() {
    _firstRefreshed = !widget.firstRefresh;
    if (widget.listController != null) {
      widget.listController!.listState = this;
    } else {
      _listController.cacheable = widget.cacheable;
      _listController.cacheKey = widget.cacheKey;
      _listController.dataFromJson = widget.dataFromJson;
      _listController.dataToJson = widget.dataToJson;
    }
    _listController.loaderController = DSLoaderController();
    _listController.addListener(_setState);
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
    _defaultScrollController.dispose();
    _listController.removeListener(_setState);
    if (widget.listController == null) {
      _listController.dispose();
    }
    super.dispose();
  }

  void _setState() {
    setState(() {});
    // final _scrollController =
    //     scrollController ?? PrimaryScrollController.of(context)!;
    // // ignore: invalid_use_of_visible_for_testing_member, invalid_use_of_protected_member
    // _scrollController.notifyListeners();
  }

  /// 请求网络数据
  Future<void> requestNetwork(int page) async {
    // 正在加载中
    if (_listController.isLoadingNetworkData) {
      return;
    }
    // 关闭网络请求
    _listController.unableNetworkLoading();
    // 下拉刷新清除数据
    if (page == 1) {
      _noMore = false;
      _listController.resetLoadState();
    }
    // 无更多
    if (_noMore) {
      // 开启网络请求
      _listController.enableNetworkLoading();
      return;
    }
    try {
      // 请求返回是否还有更多
      final result = await widget.requestNetworkData(page);
      // 是否还有更多
      _noMore = result.noMore;
      // 下拉刷新清除数据
      if (page == 1) {
        _listController.clear();
      }
      if (result.data != null && result.data!.isNotEmpty) {
        _listController.addAll(result.data);
      }
      // 完成刷新
      if (page == 1 && _firstRefreshed) {
        _listController.finishRefresh(
          success: result.success,
          noMore: false, // result.noMore,
        );
      }
      // 完成加载
      if ((page != 1 || _noMore) && _firstRefreshed) {
        _listController.finishLoad(
          success: result.success,
          noMore: result.noMore,
        );
      }
    } catch (error, stackTrace) {
      debugPrint('DSList requestNetwork error: $error');
      debugPrint('DSList requestNetwork error stack trace: $stackTrace');
    }

    // 开启网络请求
    _listController.enableNetworkLoading();
    // 更新
    setState(() {
      _firstRefreshed = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final _buildWidget = DSLoader.withRefresher(
      controller: _listController.loaderController,
      request: _request,
      enableCheckConnect: widget.enableCheckConnect,
      autoRequestWhenReconnect: widget.autoRequestWhenReconnect,
      loadingWidget: widget.loadingWidget,
      offlineWidget: widget.offlineWidget,
      errorWidget: widget.errorWidget,
      emptyWidget: widget.emptyWidget,
      refreshController: _listController,
      scrollController: scrollController,
      physics: widget.physics,
      taskIndependence: widget.taskIndependence,
      refresherHeader: widget.refresherHeader,
      headerIndex: widget.headerIndex,
      refresherFooter: widget.refresherFooter,
      firstRefresh: widget.firstRefresh,
      topBouncing: widget.topBouncing,
      bottomBouncing: widget.bottomBouncing,
      onRefresh: widget.refreshable ? _refresh : null,
      // () async {},
      onLoad: widget.loadable ? _load : null,
      // () async {},
      builder: _dynamicListbuilder,
    );
    if (widget.frameRendering &&
        (widget.listType != DSListType.listView ||
            (widget.listType == DSListType.listView &&
                widget.itemExtent == null))) {
      return SizeCacheWidget(child: _buildWidget);
    }
    return _buildWidget;
  }

  ///
  Widget _dynamicListbuilder(BuildContext context) {
    if (!_firstRefreshed) {
      return const SizedBox.shrink();
    }

    // 空列表
    if (hasEmpty) {
      return _emptyListBuilder(context);
    }

    return widget.isSliver
        ? _sliverListBuilder(context)
        : _listBuilder(context);
  }

  /// 空列表渲染
  Widget _emptyListBuilder(BuildContext context) {
    final _itemCount = _getItemCount();
    final _slivers = List<Widget>.generate(
      _itemCount,
      (index) {
        if (!hasHeader && !hasFooter) {
          return DSLoaderSliverFillRemaining(
            child: _itemBuilder(context, index),
          );
        }
        return SliverToBoxAdapter(child: _itemBuilder(context, index));
      },
    );
    if (widget.isSliver && widget.sliversBuilder != null) {
      _slivers.insertAll(
        0,
        widget.sliversBuilder!(
          context,
          const SliverToBoxAdapter(
            child: SizedBox.shrink(),
          ),
        ),
      );
    }
    return CustomScrollView(slivers: _slivers);
  }

  /// 列表渲染
  Widget _listBuilder(BuildContext context) {
    final _itemCount = _getItemCount();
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
          controller: scrollController,
          primary: widget.primary,
          physics: widget.physics,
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
        final _gridDelegate = SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: widget.gridCrossAxisCount,
          mainAxisSpacing: widget.gridMainAxisSpacing,
          crossAxisSpacing: widget.gridCrossAxisSpacing,
          childAspectRatio: widget.gridChildAspectRatio,
          mainAxisExtent: widget.gridMainAxisExtent,
        );
        _listWidget = DSGridView.builder(
          scrollDirection: widget.scrollDirection,
          reverse: widget.reverse,
          controller: scrollController,
          primary: widget.primary,
          physics: widget.physics,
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
          gridDelegate: _gridDelegate,
          itemCount: _itemCount,
          itemBuilder: _itemBuilder,
        );
        break;
      case DSListType.waterfallFlowView:
        final _gridDelegate =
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
          controller: scrollController,
          primary: widget.primary,
          physics: widget.physics,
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
          gridDelegate: _gridDelegate,
          itemCount: _itemCount,
          itemBuilder: _itemBuilder,
        );
        break;
    }
    return _listWidget;
  }

  /// 分片列表渲染
  Widget _sliverListBuilder(BuildContext context) {
    final _itemCount = _getItemCount();
    final _listDelegate = DSListDelegate(
      closeToTrailing: widget.closeToTrailing,
      lastChildLayoutTypeBuilder: widget.lastChildLayoutTypeBuilder,
      onExposure: widget.onExposure,
      onRecycle: widget.onRecycle,
    );
    final _delegate = SliverChildBuilderDelegate(
      _itemBuilder,
      // findChildIndexCallback: widget.findChildIndexCallback,
      childCount: _itemCount,
      addAutomaticKeepAlives: widget.addAutomaticKeepAlives,
      addRepaintBoundaries: widget.addRepaintBoundaries,
      addSemanticIndexes: widget.addSemanticIndexes,
      // semanticIndexCallback: widget.semanticIndexCallback,
      // semanticIndexOffset: widget.semanticIndexOffset,
    );
    late Widget _listWidget;
    switch (widget.listType) {
      case DSListType.listView:
        _listWidget = DSSliverList(
          delegate: _delegate,
          listDelegate: _listDelegate,
        );
        break;
      case DSListType.gridView:
        final _gridDelegate = SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: widget.gridCrossAxisCount,
          mainAxisSpacing: widget.gridMainAxisSpacing,
          crossAxisSpacing: widget.gridCrossAxisSpacing,
          childAspectRatio: widget.gridChildAspectRatio,
          mainAxisExtent: widget.gridMainAxisExtent,
        );
        _listWidget = DSSliverGrid(
          delegate: _delegate,
          gridDelegate: _gridDelegate,
          listDelegate: _listDelegate,
        );
        break;
      case DSListType.waterfallFlowView:
        final _gridDelegate =
            DSSliverWaterfallFlowDelegateWithFixedCrossAxisCount(
          crossAxisCount: widget.waterfallFlowCrossAxisCount,
          mainAxisSpacing: widget.waterfallFlowMainAxisSpacing,
          crossAxisSpacing: widget.waterfallFlowCrossAxisSpacing,
          closeToTrailing: widget.closeToTrailing,
          lastChildLayoutTypeBuilder: widget.lastChildLayoutTypeBuilder,
          onRecycle: widget.onRecycle,
          onExposure: widget.onExposure,
        );
        _listWidget = DSSliverWaterfallFlow(
          delegate: _delegate,
          gridDelegate: _gridDelegate,
        );
        break;
    }
    return CustomScrollView(
      slivers: widget.sliversBuilder != null
          ? widget.sliversBuilder!(context, _listWidget)
          : [_listWidget],
      scrollDirection: widget.scrollDirection,
      reverse: widget.reverse,
      controller: scrollController,
      primary: widget.primary,
      physics: widget.physics,
      // scrollBehavior: widget.scrollBehavior,
      // shrinkWrap: widget.shrinkWrap,
      // anchor: widget.anchor,
      cacheExtent: widget.cacheExtent,
      semanticChildCount: widget.semanticChildCount,
      dragStartBehavior: widget.dragStartBehavior,
      keyboardDismissBehavior: widget.keyboardDismissBehavior,
      restorationId: widget.restorationId,
      clipBehavior: widget.clipBehavior,
    );
  }

  Widget _itemBuilder(BuildContext context, int listIndex) {
    final _itemCount = _getItemCount();
    int index = listIndex;
    // 头部
    if (hasHeader) {
      if (index == 0) {
        return widget.header!;
      }
      index -= 1;
    }
    // 空视图
    if (hasEmpty) {
      if (index == 0) {
        return widget.emptyWidget ??
            DSLoaderWidget.empty(
              onReload: () {
                _listController.callRefresh();
              },
            );
      }
      index -= 1;
    }
    // 尾部
    if (hasFooter && _itemCount == listIndex + 1) {
      return widget.footer!;
    }

    // 预加载更多
    if (widget.triggerLoadNumber > 0 &&
        _listController.pageCount > 0 &&
        (_listController.itemCount - index) < widget.triggerLoadNumber &&
        !_noMore &&
        !_listController.isLoadingNetworkData) {
      _load();
    }

    const _empty = SizedBox.shrink();
    if (index > _itemCount) {
      return _empty;
    }
    final item = _listController.dataAt(index);
    if (item == null) {
      return const SizedBox.shrink();
    }
    late Widget _itemWidget;
    if (widget.cacheable) {
      _itemWidget = DSListItemCacheBuilder<ItemType>(
        index: index,
        item: item,
        onMount: _listController.callMount,
        onUnMount: _listController.callUnMount,
        builder: (cachedItem, index) {
          _itemWidget = widget.itemBuilder!(cachedItem, index);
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
      _itemWidget = widget.itemBuilder!(item, index);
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

  Future<DSLoaderEvent> _request() async {
    await _refresh();
    if (_getItemCount() > 0) {
      return const DSLoaderEvent.done();
    } else {
      return const DSLoaderEvent.empty();
    }
  }

  Future<void> _refresh() async {
    await requestNetwork(1);
  }

  Future<void> _load() async {
    await requestNetwork(_listController.pageCount);
  }
}
