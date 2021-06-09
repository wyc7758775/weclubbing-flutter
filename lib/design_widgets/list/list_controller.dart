import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:weclubbing/design_widgets/list/frame_rendering/frame_rendering_controller.dart';
import 'package:weclubbing/design_widgets/list/frame_rendering/frame_rendering_widget.dart';

import 'cache/cache.dart';
import 'cache/cache_controller.dart';
import 'cache/database/database.dart';

/// 渲染列表子元素
typedef DSListItemBuilder<T> = Widget Function(T? value, int index);

/// 请求返回
class RequestNetworkResult<T> {
  /// 构造
  RequestNetworkResult({
    this.success = true,
    this.noMore = false,
    this.data,
  });

  /// 是否成功
  final bool success;

  /// 是否还有更多
  final bool noMore;

  /// 分页列表
  final List<T>? data;
}

/// 列表控制器
class DSListController<T> extends DSListCacheController<T> {
  /// 构造
  DSListController({
    this.scrollController,
    EasyRefreshController? refreshController,
    DSFrameRenderingController? frameRenderingController,
    bool cacheable = true,
    String? cacheKey,
    this.requestNetworkData,
    int requestNetworkExtent = 25,
    Future<List<T>?> Function(int page, int endIndex)? loadCachedData,
    int cacheCount = 50,
    int loadCacheExtent = 20,
    int loadCachePageCount = 50,
    this.dataFromJson,
    this.dataToJson,
    this.frameRendering = false,
    this.frameRenderingPlaceholderBuilder,
    required this.itemBuilder,
  })  : assert(!cacheable || (cacheable && cacheKey != null)),
        super(
          cacheable: cacheable,
          cacheKey: cacheKey,
          requestNetworkExtent: requestNetworkExtent,
          cacheCount: cacheCount,
          loadCacheExtent: loadCacheExtent,
          loadCachePageCount: loadCachePageCount,
        ) {
    _refreshController = refreshController ?? EasyRefreshController();
    _frameRenderingController =
        frameRenderingController ?? DSFrameRenderingController();
    loadCached = loadCachedData ?? _loadCachedData;
    requestNetwork = fetchData;
  }

  /// 滚动控制器
  final ScrollController? scrollController;

  /// 刷新控制器
  late EasyRefreshController _refreshController;

  /// 刷新控制器
  EasyRefreshController get refreshController => _refreshController;

  /// 分帧渲染控制器
  late final DSFrameRenderingController _frameRenderingController;

  /// 分帧渲染控制器
  DSFrameRenderingController get frameRenderingController =>
      _frameRenderingController;

  /// 请求网络数据
  final Future<RequestNetworkResult<T>> Function(int index)? requestNetworkData;

  /// 序列化
  final T Function(Map<String, dynamic>)? dataFromJson;

  /// 序列化
  final Map<String, dynamic> Function(T model)? dataToJson;

  /// 是否分帧渲染
  final bool frameRendering;

  /// 分帧渲染占位
  final DSListItemBuilder<T>? frameRenderingPlaceholderBuilder;

  /// 渲染子项
  final DSListItemBuilder<T> itemBuilder;

  /// 是否还有更多
  bool noMore = false;

  /// 缓存数据
  @override
  void addAll(List<T> list) {
    if (cacheable) {
      assert(dataToJson != null);
      int _itemCount = itemCount;
      final List<DSListCacheTableData> tmpList = list
          .map(
            (e) => DSListCacheTableData(
              content: jsonEncode(dataToJson!(e)),
              type: type,
              index: _itemCount++,
            ),
          )
          .toList();
      DSListDatabase().dSListItemModel.insertList(
            tmpList,
          );
    }
    super.addAll(list);
  }

  /// 清理数据
  @override
  void clear() {
    DSListDatabase().dSListItemModel.deleteAllForType();
    super.clear();
  }

  /// 销毁
  @override
  void dispose() {
    scrollController?.dispose();
    _refreshController.dispose();
    super.dispose();
  }

  /// 缓存渲染
  Widget cacheItemBuilder(int index) {
    assert(!frameRendering || frameRenderingPlaceholderBuilder != null);

    const _emptyWidget = SizedBox();
    if (index >= itemCount) {
      return _emptyWidget;
    }
    final DSListItem<T>? item = dataAtIndex(index);
    if (item == null) {
      return frameRendering
          ? frameRenderingPlaceholderBuilder!(item?.data, index)
          : _emptyWidget;
    }
    final itemWidget = DSListItemCacheBuilder<T>(
      builder: (cacheItem) => itemBuilder(cacheItem.data, cacheItem.index),
      item: item,
    );
    if (frameRendering) {
      return DSFrameRenderingWidget(
        frameRenderingController: _frameRenderingController,
        builder: (_) => itemWidget,
        isScrollable: true,
        placeholder: frameRenderingPlaceholderBuilder!(item.data, index),
      );
    }
    return itemWidget;
  }

  /// 请求网络数据
  Future<void> fetchData(int page) async {
    // 无网络请求
    if (requestNetworkData == null) {
      noMore = true;
      refreshController.resetLoadState();
      refreshController.finishLoad(noMore: true);
      return;
    }
    // 正在加载中
    if (isLoadingNetworkData) {
      return;
    }
    // 关闭网络请求
    unableNetworkLoading();
    // 下拉刷新清除数据
    if (page == 1) {
      noMore = false;
      refreshController.resetLoadState();
    }
    // 无更多
    if (noMore) {
      return;
    }
    // 请求返回是否还有更多
    final result = await requestNetworkData!(page);
    // 是否还有更多
    noMore = result.noMore;
    // 下拉刷新清除数据
    if (page == 1) {
      clear();
    }
    if (result.data != null && result.data!.isNotEmpty) {
      addAll(result.data!);
    }
    // 完成刷新
    if (page == 1) {
      refreshController.finishRefresh();
    }
    // 完成加载
    if (page != 1 || noMore) {
      refreshController.finishLoad(
        success: result.success,
        noMore: result.noMore,
      );
    }

    /// 开启网络请求
    enableNetworkLoading();
  }

  /// 加载缓存数据
  Future<List<T>?> _loadCachedData(int page, int endIndex) async {
    if (!cacheable) {
      return null;
    }
    assert(dataFromJson != null);
    return DSListDatabase()
        .dSListItemModel
        .selectDataFromIndexInOrder(
          startIndex: page,
          count: endIndex - page + 1,
          type: type,
        )
        .then((value) {
      return value
          .map(
            (e) => dataFromJson!(
              jsonDecode(e.content) as Map<String, dynamic>,
            ),
          )
          .toList();
    });
  }
}
