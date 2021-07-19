part of 'list.dart';

/// 列表控制器
class DSListController<ItemType> {
  /// 构造
  DSListController();

  /// 状态
  _DSListState<ItemType>? listState;

  /// 静默刷新
  Future<void> silentRefresh() async {
    return listState?.requestNetwork(1);
  }

  /// 静默加载
  Future<void> silentLoad() async {
    return listState?.requestNetwork(listState!.cacheController.pageCount);
  }

  /// 刷新
  Future<void> refresh() async {
    return listState?.refreshController.callRefresh();
  }

  /// 加载
  Future<void> load() async {
    return listState?.refreshController.callLoad();
  }
}
