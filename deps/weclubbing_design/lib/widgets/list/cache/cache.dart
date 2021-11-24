part of '../list.dart';

/// 列表缓存器
class DSListCacheController<ItemType> extends ValueNotifier<int> {
  /// 构造
  DSListCacheController({
    this.cacheable = false,
    this.cacheKey,
    this.loadCacheExtent = 50,
    this.dataFromJson,
    this.dataToJson,
  })  : assert(!cacheable ||
            (cacheable && dataFromJson != null && dataToJson != null)),
        _dataEndIndex = loadCacheExtent,
        super(0);

  /// 是否缓存
  bool cacheable;

  /// 缓存字段
  String? cacheKey;

  /// 缓存加载阈值
  int loadCacheExtent;

  /// 序列化
  DSListItemDataFromJson<ItemType>? dataFromJson;

  /// 序列化
  DSListItemDataToJson<ItemType>? dataToJson;

  /// 本地缓存实例
  final _storage = MMKVStorage();

  /// 禁止缓存时存储的数组
  List<ItemType> get list => _list;
  final _list = <ItemType>[];

  /// 开启缓存时存储的集合
  final _map = <int, ItemType?>{};

  /// 上一个加载的item下标
  int _callMountPrevIndex = 0;

  /// 上一个清除的item下标
  int _callUnMountPrevIndex = 0;

  int _dataStartIndex = 0;

  int _dataEndIndex = 0;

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

  /// 缓存字段前缀
  String get cacheKeyPattern => cacheKey ?? hashCode.toString();

  /// 缓存字段
  String getCacheKeyAtIndex(int index) => '${cacheKeyPattern}_$index';

  /// 刷新列表状态
  void refreshListState() {
    value += 1;
  }

  /// 组件挂载
  void callMount(ItemType? item, int index) {
    if (!cacheable) {
      return;
    }
    final _ti = _callMountPrevIndex;
    _callMountPrevIndex = index;
    if (index > _ti) {
      // 滑动向上
      // 期望的下一页，当前页加1
      final _preferDataPage = (index / loadCacheExtent).floor() + 1;
      // 期望的下一页结束下标
      final _preferDataEndIndex =
          min(itemCount, _preferDataPage * loadCacheExtent);
      // 期望的下一页结束下标大于当前数据结束下标，加载本地缓存
      if (_preferDataEndIndex > _dataEndIndex) {
        final _temp = _dataEndIndex;
        _dataEndIndex = _preferDataEndIndex;
        loadCacheRange(_temp, _dataEndIndex);
      }
    } else {
      // 滑动向下
      // 期望的上一页，当前页减2
      final _preferDataPage = (index / loadCacheExtent).floor() - 1;
      // 期望的上一页开始下标
      final _preferDataStartIndex = max(0, _preferDataPage * loadCacheExtent);
      // 期望的上一页开始下标小于当前数据开始下标，加载本地缓存
      if (_preferDataStartIndex < _dataStartIndex) {
        final _temp = _dataStartIndex;
        _dataStartIndex = _preferDataStartIndex;
        loadCacheRange(_dataStartIndex, _temp);
      }
    }
  }

  /// 组件卸载
  void callUnMount(ItemType? item, int index) {
    if (!cacheable) {
      return;
    }
    final _ti = _callUnMountPrevIndex;
    _callUnMountPrevIndex = index;
    if (index < _ti) {
      // 滑动向上
      // 期望清除的上一页，当前页减2
      final _preferClearPage = (index / loadCacheExtent).floor() - 2;
      // 期望清除的上一页开始下标
      final _preferClearStartIndex = max(0, _preferClearPage * loadCacheExtent);
      // 期望清除的上一页开始下标大于当前数据开始下标，清除内存缓存
      if (_preferClearStartIndex > _dataStartIndex) {
        final _temp = _dataStartIndex;
        _dataStartIndex = _preferClearStartIndex;
        clearMemoryRange(_temp, _dataStartIndex);
      }
    } else {
      // 滑动向下
      // 期望清除的下一页，当前页加2
      final _preferClearPage = (index / loadCacheExtent).floor() + 2;
      // 期望清除的下一页结束下标
      final _preferClearEndIndex =
          min(itemCount, _preferClearPage * loadCacheExtent);
      // 期望清除的下一页结束下标 当前数据结束下标，清除内存缓存
      if (_preferClearEndIndex < _dataEndIndex) {
        final _temp = _dataEndIndex;
        _dataEndIndex = _preferClearEndIndex;
        clearMemoryRange(_dataEndIndex, _temp);
      }
    }
  }

  /// 加载本地缓存
  void clearMemoryRange(int startIndex, int endIndex) {
    if (startIndex < 0 ||
        endIndex < 0 ||
        startIndex >= itemCount ||
        endIndex >= itemCount ||
        startIndex >= endIndex) {
      return;
    }
    debugPrint('clearMemoryRange: $startIndex -> $endIndex');
    final len = endIndex - startIndex;
    for (var i = 0; i < len; i++) {
      final index = startIndex + i;
      if (_map[index] == null) {
        continue;
      }
      _map[index] = null;
    }
  }

  /// 加载本地缓存
  void loadCacheRange(int startIndex, int endIndex) {
    if (startIndex < 0 ||
        endIndex < 0 ||
        startIndex >= itemCount ||
        endIndex >= itemCount ||
        startIndex >= endIndex) {
      return;
    }
    debugPrint('loadCacheRange: $startIndex -> $endIndex');
    final len = endIndex - startIndex;
    for (var i = 0; i < len; i++) {
      final index = startIndex + i;
      if (_map[index] != null) {
        continue;
      }
      final data = _storage.getString(getCacheKeyAtIndex(index));
      _map[index] = data != null
          ? dataFromJson!(jsonDecode(data) as Map<String, dynamic>)
          : null;
    }
  }

  /// 添加数据
  void add(ItemType item) {
    final _count = itemCount;
    _itemCount += 1;
    _dataEndIndex = _itemCount;
    if (!cacheable) {
      _list.add(item);
    } else {
      _map[_count] = item;
      _storage.setString(
        getCacheKeyAtIndex(_count),
        jsonEncode(dataToJson!(item)),
      );
    }
    refreshListState();
  }

  /// 添加数据
  void addAll(List<ItemType>? list) {
    if (list == null || list.isEmpty) {
      return;
    }
    int _count = itemCount;
    _itemCount += list.length;
    pageCount += 1;
    _dataEndIndex = _itemCount;

    /// TODO
    _list.addAll(list);
    if (!cacheable) {
      // _list.addAll(list);
    } else {
      ItemType item;
      final len = list.length;
      for (var i = 0; i < len; i++) {
        item = list[i];
        _map[_count] = item;
        _storage.setString(
          getCacheKeyAtIndex(_count),
          jsonEncode(dataToJson!(item)),
        );
        _count += 1;
      }
    }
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
    final _count = itemCount;
    _itemCount += list.length;
    _dataEndIndex = _itemCount;
    if (!cacheable) {
      _list.insertAll(index, list);
    } else {
      ItemType item;
      final len = list.length;
      // 后移
      for (var i = _count - 1; i >= index; i--) {
        final ni = i + len;
        final data = _storage.getString(getCacheKeyAtIndex(i)) ?? '';
        _storage.setString(getCacheKeyAtIndex(ni), data);
        _map[ni] = _map[i];
      }
      // 插入
      for (var i = 0; i < len; i++) {
        item = list[i];
        _map[index + i] = item;
        _storage.setString(
          getCacheKeyAtIndex(index + i),
          jsonEncode(dataToJson!(item)),
        );
      }
    }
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
  void removeAt(int index, ItemType item) {
    assert(index >= 0 && index < _list.length);
    if (cacheable) {
      _storage.removeValue(getCacheKeyAtIndex(index));
    }
    _map[index] = null;
    refreshListState();
  }

  /// 更新数据
  void upadteAt(int index, ItemType item) {
    assert(index >= 0 && index < _list.length);
    if (cacheable && dataToJson != null) {
      _storage.setString(
        getCacheKeyAtIndex(index),
        jsonEncode(dataToJson!(item)),
      );
    }
    _map[index] = item;
    refreshListState();
  }

  /// 获取数据
  ItemType? dataAt(int index) {
    if (index > (itemCount - 1) || index < 0) {
      return null;
    }
    if (!cacheable) {
      return _list[index];
    } else {
      final item = _map[index];
      if (item == null) {
        final data = _storage.getString(getCacheKeyAtIndex(index));
        return data != null
            ? dataFromJson!(jsonDecode(data) as Map<String, dynamic>)
            : null;
      }
      return item;
    }
  }

  /// 清空数据
  void clear() {
    pageCount = 1;
    _itemCount = 0;
    _dataStartIndex = 0;
    _dataEndIndex = 0;

    /// TODO
    _list.clear();
    if (!cacheable) {
      // _list.clear();
    } else {
      _map.clear();
      final _keyList = <String>[];
      final _allKeys = _storage.getAllKeys();
      for (final key in _allKeys) {
        if (key.contains(cacheKeyPattern)) {
          _keyList.add(key);
        }
      }
      _storage.removeValues(_keyList);
      debugPrint('clear ${_keyList.length}');
    }
  }
}

/// 列表子元素渲染器
class DSListItemCacheBuilder<ItemType> extends StatefulWidget {
  /// 构造
  const DSListItemCacheBuilder({
    Key? key,
    required this.index,
    required this.item,
    required this.onMount,
    required this.onUnMount,
    required this.builder,
  }) : super(key: key);

  /// 列表子元素下标
  final int index;

  /// 列表子元素
  final ItemType item;

  /// 挂载回调
  final DSListItemMount<ItemType> onMount;

  /// 卸载回调
  final DSListItemMount<ItemType> onUnMount;

  /// 渲染列表子元素
  final DSListItemBuilder<ItemType> builder;

  /// 列表子元素节点
  @override
  StatefulElement createElement() => _DSListCacheElement<ItemType>(
        index: index,
        item: item,
        onMount: onMount,
        onUnMount: onUnMount,
        child: this,
      );

  /// 列表子元素状态
  @override
  _DSListItemCacheBuilderState<ItemType> createState() =>
      _DSListItemCacheBuilderState<ItemType>();
}

class _DSListCacheElement<ItemType> extends StatefulElement {
  /// 构造
  _DSListCacheElement({
    required this.index,
    required this.item,
    required this.onMount,
    required this.onUnMount,
    required DSListItemCacheBuilder child,
  }) : super(child);

  /// 列表子元素下标
  final int index;

  /// 列表子元素
  final ItemType item;

  /// 挂载回调
  final DSListItemMount<ItemType> onMount;

  /// 卸载回调
  final DSListItemMount<ItemType> onUnMount;

  /// 挂载
  @override
  void mount(Element? parent, Object? newSlot) {
    onMount(item, index);
    super.mount(parent, newSlot);
  }

  /// 卸载
  @override
  void unmount() {
    onUnMount(item, index);
    super.unmount();
  }
}

class _DSListItemCacheBuilderState<ItemType>
    extends State<DSListItemCacheBuilder<ItemType>> {
  @override
  Widget build(BuildContext context) {
    return widget.builder(widget.item, widget.index);
  }
}
