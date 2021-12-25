part of '../list.dart';

/// 列表缓存器
class DSListCacheController<ItemType> extends ValueNotifier<int> {
  /// 构造
  DSListCacheController() : super(0);

  /// 禁止缓存时存储的数组
  List<ItemType> get list => _list;
  final _list = <ItemType>[];

  /// 页数
  int pageCount = 1;

  /// 当前缓存，内存或者数据库存在的数据总数，相当于 list.length
  int _itemCount = 0;

  /// 当前缓存，内存或者数据库存在的数据总数，相当于 list.length
  int get itemCount => _itemCount;

  /// 是否正在加载网络数据
  bool _isLoadingMoreNetworkData = false;

  /// 是否正在加载网络数据
  bool get isLoadingNetworkData => _isLoadingMoreNetworkData;

  /// 开启网络加载
  void enableNetworkLoading() {
    _isLoadingMoreNetworkData = false;
  }

  /// 关闭网络加载
  void unableNetworkLoading() {
    _isLoadingMoreNetworkData = true;
  }

  /// 刷新列表状态
  void refreshListState() {
    value += 1;
  }

  /// 添加数据
  void add(ItemType item) {
    _itemCount += 1;
    _list.add(item);
    refreshListState();
  }

  /// 添加数据
  void addAll(List<ItemType>? list) {
    if (list == null || list.isEmpty) {
      return;
    }
    _itemCount += list.length;
    pageCount += 1;
    _list.addAll(list);
    refreshListState();
  }

  /// 插入数据
  void insert(int index, ItemType item) {
    insertAll(index, [item]);
  }

  /// 插入数据
  void insertAll(int index, List<ItemType>? list) {
    assert(index >= 0 && index <= _list.length);
    if (list == null || list.isEmpty) {
      return;
    }
    _itemCount += list.length;
    _list.insertAll(index, list);
    refreshListState();
  }

  /// 插入头部
  void insertAllHead(List<ItemType>? list) {
    insertAll(0, list);
  }

  /// 插入尾部
  void insertAllTail(List<ItemType>? list) {
    insertAll(itemCount, list);
  }

  /// 删除数据
  void removeAt(int index) {
    assert(index >= 0 && index < _list.length);
    _list.removeAt(index);
    refreshListState();
  }

  /// 更新数据
  void updateAt(int index, ItemType item) {
    assert(index >= 0 && index < _list.length);
    _list[index] = item;
    refreshListState();
  }

  /// 获取数据
  ItemType? dataAt(int index) {
    if (index > (itemCount - 1) || index < 0) {
      return null;
    }
    return _list[index];
  }

  /// 清空数据
  void clear() {
    pageCount = 1;
    _itemCount = 0;
    _list.clear();
  }
}
