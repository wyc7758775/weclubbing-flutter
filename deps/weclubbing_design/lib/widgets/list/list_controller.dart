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

  /// 添加数据
  void add(ItemType item) {
    listState?.cacheController.add(item);
  }

  /// 插入数据
  void insert(int index, ItemType item) {
    listState?.cacheController.insert(index, item);
  }

  /// 插入数据
  void insertAll(int index, List<ItemType>? list) {
    listState?.cacheController.insertAll(index, list);
  }

  /// 插入头部
  void insertAllHead(List<ItemType>? list) {
    listState?.cacheController.insertAllHead(list);
  }

  /// 插入尾部
  void insertAllTail(List<ItemType>? list) {
    listState?.cacheController.insertAllTail(list);
  }

  /// 删除数据
  void removeAt(int index, ItemType item) {
    listState?.cacheController.removeAt(index, item);
  }

  /// 更新数据
  void upadteAt(int index, ItemType item) {
    listState?.cacheController.upadteAt(index, item);
  }

  /// 获取数据
  ItemType? dataAt(int index) {
    listState?.cacheController.dataAt(index);
  }
}
