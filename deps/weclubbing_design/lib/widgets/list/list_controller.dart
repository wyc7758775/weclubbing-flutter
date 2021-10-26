part of 'list.dart';

/// 列表控制器
class DSListController<ItemType> extends DSListCacheController<ItemType>
    with DSRefresherController {
  /// 构造
  DSListController({
    bool cacheable = false,
    String? cacheKey,
    int loadCacheExtent = 50,
    DSListItemDataFromJson<ItemType>? dataFromJson,
    DSListItemDataToJson<ItemType>? dataToJson,
  }) : super(
          cacheable: cacheable,
          cacheKey: cacheKey,
          loadCacheExtent: loadCacheExtent,
          dataFromJson: dataFromJson,
          dataToJson: dataToJson,
        );

  /// 状态
  _DSListState<ItemType>? listState;

  /// 静默刷新
  Future<void> silentRefresh() async {
    return listState?.requestNetwork(1);
  }

  /// 静默加载
  Future<void> silentLoad() async {
    return listState?.requestNetwork(pageCount);
  }

  /// 刷新
  Future<void> refresh() async {
    return callRefresh();
  }

  /// 加载
  Future<void> load() async {
    return callLoad();
  }

  /// 绑定状态
  @override
  void dispose() {
    super.dispose();
    // super.clear();
    super.destroy();
  }
}
