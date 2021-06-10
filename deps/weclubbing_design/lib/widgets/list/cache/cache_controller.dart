import 'dart:async';

import 'package:collection/collection.dart';

import 'cache.dart';
import 'linked_list.dart';

/// 列表缓存器
class DSListCacheController<T> {
  /// 构造
  DSListCacheController({
    this.cacheable = true,
    this.cacheKey,
    this.requestNetwork,
    this.requestNetworkExtent = 25,
    this.loadCached,
    this.cacheCount = 50,
    this.loadCacheExtent = 25,
    this.loadCachePageCount = 50,
  })  : assert(loadCacheExtent > 0 &&
            requestNetworkExtent > 0 &&
            loadCachePageCount > 0),
        assert(cacheCount > loadCacheExtent) {
    mount = DSListItemMount(onMount: _checkDataAtIndex);
  }

  /// 是否缓存
  final bool cacheable;

  /// 缓存关键字
  final String? cacheKey;

  /// 加载网络数据
  Future<void> Function(int page)? requestNetwork;

  /// 还差几条数据滚到 [_cacheList] 尽头的时候进行网络请求获取更多数据
  final int requestNetworkExtent;

  /// 加载本地缓存数据
  Future<List<T>?> Function(int startIndex, int endIndex)? loadCached;

  /// 设置缓存数量，实际缓存数量不一定是该数值
  /// 建议设置为大于 [loadCachePageCount] + 当前页面显示条数
  final int cacheCount;

  /// 还差几条数据滚到 [_cacheList] 尽头的时候进行数据库查询更多数据
  final int loadCacheExtent;

  /// 数据库查找数据，每次查询多少条出来
  final int loadCachePageCount;

  /// 内存中存储的数据
  final DSLinkedList<DSListItem<T>> _cacheList = DSLinkedList<DSListItem<T>>();

  /// 内存中存储的数据第一项
  DSListItem<T>? get firstCacheItem =>
      _cacheList.isEmpty ? null : _cacheList.first;

  /// 内存中存储的数据最后一项
  DSListItem<T>? get lastCacheItem =>
      _cacheList.isEmpty ? null : _cacheList.last;

  /// 上一个返回的item
  DSListItem<T>? _lastItem;

  /// 页数
  int _pageCount = 1;

  /// 页数
  int get pageCount => _pageCount;

  /// 当前缓存，内存或者数据库存在的数据总数
  int _itemCount = 0;

  /// 当前缓存，内存或者数据库存在的数据总数
  int get itemCount => _itemCount;

  /// 元素挂载
  late DSListItemMount mount;

  /// 用于区分数据库中数据
  String get type => cacheKey ?? '${hashCode.toString()}_$T';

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

  /// 清空数据，包括数据库中数据
  void clear() {
    _cacheList.clear();
    _pageCount = 1;
    _itemCount = 0;
  }

  /// 添加数据
  void addAll(List<T> list) {
    _pageCount++;
    for (final item in list) {
      _cacheList.add(DSListItem<T>(
        index: itemCount,
        data: item,
        mount: mount,
      ));
      _itemCount++;
    }
    _clearHiddenItems(DSListItemIndexDirection.smaller);
  }

  /// 根据下标获取数据
  DSListItem<T>? dataAtIndex(int index) {
    assert(index < itemCount && index >= 0);
    if (index >= itemCount || index < 0) {
      return null;
    }
    _checkDataAtIndex(index);
    return _lastItem = _findDataAtIndex(index);
  }

  /// 根据下标检测数据，来判断加载数据库数据或者请求网络数据
  void _checkDataAtIndex(int index) {
    if (_cacheList.isNotEmpty) {
      // 加载数据库数据（向后）
      if (index + loadCacheExtent >= _cacheList.last.index &&
          _cacheList.last.index + 1 < itemCount) {
        final DSListItem<T> lastItem = _cacheList.last;
        _addEmptyDataToCacheList(DSListItemIndexDirection.bigger, index);
        if (_cacheList.last != lastItem && lastItem.next != null) {
          Timer.run(() {
            _loadCachedData(
              startItem: lastItem.next!,
              endItem: _cacheList.last,
              direction: DSListItemIndexDirection.bigger,
            );
          });
        }
      }
      // 加载数据库数据（向前）
      if (index < _cacheList.first.index + loadCacheExtent &&
          _cacheList.first.index > 0) {
        final DSListItem<T> firstItem = _cacheList.first;
        _addEmptyDataToCacheList(DSListItemIndexDirection.smaller, index);
        if (_cacheList.first != firstItem && firstItem.previous != null) {
          Timer.run(() {
            _loadCachedData(
              startItem: _cacheList.first,
              endItem: firstItem.previous!,
              direction: DSListItemIndexDirection.smaller,
            );
          });
        }
      }
    }
    // 请求网络数据
    // if (!_isLoadingMoreNetworkData &&
    //     index + requestNetworkExtent >= itemCount &&
    //     requestNetwork != null) {
    //   Timer.run(() {
    //     requestNetwork!(pageCount);
    //   });
    // }
  }

  /// 列表添加空数据
  void _addEmptyDataToCacheList(
    DSListItemIndexDirection direction,
    int currentIndex,
  ) {
    // 向前
    if (direction == DSListItemIndexDirection.smaller) {
      for (int index = 0;
          !(_cacheList.first.index + loadCacheExtent < currentIndex &&
                  index >= loadCachePageCount) &&
              _cacheList.first.index > 0;
          index++) {
        _cacheList.addFirst(
          DSListItem<T>(
            index: _cacheList.first.index - 1,
            mount: mount,
          ),
        );
      }
    } else
    // 向后
    {
      for (int index = 0;
          !(_cacheList.last.index > currentIndex + loadCacheExtent &&
                  index >= loadCachePageCount) &&
              _cacheList.last.index + 1 < itemCount;
          index++) {
        _cacheList.add(
          DSListItem<T>(
            index: _cacheList.last.index + 1,
            mount: mount,
          ),
        );
      }
    }
  }

  /// 根据下标查找列表数据
  DSListItem<T>? _findDataAtIndex(int index) {
    assert(index >= 0);
    DSListItem<T>? tmpItem = _lastItem;
    // 判断是否为最后一项临近的数据
    if (_lastItem != null && _lastItem!.list != null) {
      if (_lastItem!.index >= index) {
        while (tmpItem != null) {
          if (tmpItem.index == index) {
            break;
          }
          tmpItem = tmpItem.previous;
        }
      } else {
        tmpItem = _lastItem!.next;
        while (tmpItem != null) {
          if (tmpItem.index == index) {
            break;
          }
          tmpItem = tmpItem.next;
        }
      }
      return tmpItem?.index == index ? tmpItem : null;
    }
    // 下标是否处于列表内
    else if (index >= _cacheList.first.index &&
        index <= _cacheList.last.index) {
      if (index * 2 > (_cacheList.first.index + _cacheList.last.index)) {
        // 从尾部向前查询
        tmpItem = _cacheList.last;
        while (tmpItem != null) {
          if (tmpItem.index == index) {
            break;
          }
          tmpItem = tmpItem.previous;
        }
        return tmpItem?.index == index ? tmpItem : null;
      } else {
        // 从头部先后查询
        return _cacheList.singleWhereOrNull(
          (test) => test.index == index,
        );
      }
    }
    return DSListItem(
      index: index,
      mount: mount,
      data: null,
    );
  }

  /// 加载缓存数据
  void _loadCachedData({
    required DSListItem<T> startItem,
    required DSListItem<T> endItem,
    required DSListItemIndexDirection direction,
  }) {
    if (!cacheable) {
      return;
    }
    if (loadCached != null) {
      loadCached!(startItem.index, endItem.index).then((tmpList) {
        if (tmpList == null) {
          return;
        }
        bool isReversed = false;
        DSListItem<T>? item;
        Iterable<T>? iterable;
        if (startItem.list != null) {
          // startItem还在_cacheList中
          item = startItem;
          iterable = tmpList;
        } else if (endItem.list != null) {
          // startItem不在_cacheList中，endItem还在_cacheList中
          item = endItem;
          iterable = tmpList.reversed;
          isReversed = true;
        }
        if (item != null && iterable != null) {
          iterable.firstWhereOrNull(
            (f) {
              if (f != null) {
                item!.data = f;
              }
              if (isReversed) {
                item = item!.previous;
                // 到头了或者item已经不在_cacheList中
                if (item == null || item!.list == null) {
                  return true;
                }
              } else {
                item = item!.next;
                // 到头了或者item已经不在_cacheList中
                if (item == null || item!.list == null) {
                  return true;
                }
              }
              return false;
            },
          );
        }
        // 清除方向的数据
        _clearHiddenItems(
          direction == DSListItemIndexDirection.bigger
              ? DSListItemIndexDirection.smaller
              : DSListItemIndexDirection.bigger,
        );
      });
    }
  }

  /// 清除隐藏视图的数据
  void _clearHiddenItems(DSListItemIndexDirection direction) {
    if (!cacheable) {
      return;
    }
    if (_cacheList.isNotEmpty) {
      DSListItem<T> _startItem;
      DSListItem<T>? _endItem;
      // 从前往后
      if (direction == DSListItemIndexDirection.smaller) {
        _startItem = _cacheList.first;
        _endItem = _cacheList.first;
        while (_startItem.isShow != true &&
            _cacheList.last.index - _startItem.index >= cacheCount) {
          if (_startItem.index - _cacheList.first.index >=
              loadCacheExtent + extraExtent) {
            _endItem = _endItem!.next;
          }
          if (_startItem.next != null) {
            _startItem = _startItem.next!;
          } else {
            break;
          }
        }
        if (_endItem != null && _endItem != _cacheList.first) {
          _cacheList.setFirst(_endItem);
        }
      }
      // 从后往前
      else if (direction == DSListItemIndexDirection.bigger) {
        _startItem = _cacheList.last;
        _endItem = _cacheList.last;
        while (_startItem.isShow != true &&
            _startItem.index - _cacheList.first.index >= cacheCount) {
          if (_cacheList.last.index - _startItem.index >=
              loadCacheExtent + extraExtent) {
            _endItem = _endItem!.previous;
          }
          if (_startItem.previous != null) {
            _startItem = _startItem.previous!;
          } else {
            break;
          }
        }
        if (_endItem != null && _endItem != _cacheList.first) {
          _cacheList.setLast(_endItem);
        }
      }
    }
  }

  /// 销毁
  void dispose() {
    clear();
  }
}
