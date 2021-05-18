import 'package:flutter/material.dart';

import 'linked_list.dart';

/// 分页，一页的数量
const int extraExtent = 10;

///
enum DSListItemIndexDirection {
  /// 获取旧数据，下标减小
  smaller,

  /// 获取更多数据，下标增长
  bigger,
}

/// 列表子元素挂载器
class DSListItemMount {
  /// 构造
  DSListItemMount({
    bool enable = true,
    required ValueChanged<int> onMount,
  })   : _onMount = onMount,
        _enable = enable;

  /// 列表子元素挂载回调
  final ValueChanged<int> _onMount;

  /// 是否开启
  bool _enable;

  /// 挂载
  void callMount(int index) {
    if (_enable) {
      _onMount(index);
    }
  }

  /// 关闭回调
  void close() {
    _enable = false;
  }
}

/// 列表子元素渲染器
class DSListItemCacheBuilder<T> extends StatefulWidget {
  /// 构造
  const DSListItemCacheBuilder({
    Key? key,
    required this.item,
    required this.builder,
  }) : super(key: key);

  /// 列表子元素缓存
  final DSListItem<T> item;

  /// 渲染列表子元素
  final Widget Function(DSListItem<T> item) builder;

  /// 列表子元素节点
  @override
  StatefulElement createElement() => DSListCacheElement(this);

  /// 列表子元素状态
  @override
  _DSListItemCacheBuilderState<T> createState() =>
      _DSListItemCacheBuilderState<T>();
}

/// 列表子元素节点
class DSListCacheElement extends StatefulElement {
  /// 构造
  DSListCacheElement(DSListItemCacheBuilder widget) : super(widget);

  /// 挂载
  @override
  void mount(Element? parent, dynamic newSlot) {
    super.mount(parent, newSlot);
    (widget as DSListItemCacheBuilder).item.isShow = true;
    (widget as DSListItemCacheBuilder).item.mount();
  }

  /// 卸载
  @override
  void unmount() {
    super.unmount();
    (widget as DSListItemCacheBuilder).item.isShow = false;
    (widget as DSListItemCacheBuilder).item.refresh = null;
  }
}

/// 列表子元素状态
class _DSListItemCacheBuilderState<T> extends State<DSListItemCacheBuilder<T>> {
  /// 初始化状态
  @override
  void initState() {
    super.initState();
    widget.item.isShow = true;
    setupRefresh();
  }

  /// 刷新
  void setupRefresh() {
    widget.item.refresh = (data) {
      setState(() {});
    };
  }

  /// 组件更新
  @override
  void didUpdateWidget(DSListItemCacheBuilder<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    widget.item.isShow = true;
    setupRefresh();
  }

  /// 渲染
  @override
  Widget build(BuildContext context) {
    return widget.builder(
      widget.item,
    );
  }
}

/// 列表子元素模型
class DSListItem<T> extends DSLinkedListEntry<DSListItem<T>> {
  /// 构造
  DSListItem({
    T? data,
    required this.index,
    required DSListItemMount mount,
  })   : _data = data,
        _mount = mount;

  /// 挂载器
  final DSListItemMount _mount;

  /// 源数据
  T? _data;

  /// 下标
  int index;

  /// 获取源数据
  T? get data => _data;

  /// 设置源数据
  set data(T? t) {
    if (_data != t) {
      _data = t;
      if (refresh != null && isShow) {
        refresh!(_data);
      }
    }
  }

  /// 是否正在视图中
  bool isShow = false;

  /// 刷新
  ValueChanged<T?>? refresh;

  /// 挂载
  void mount() {
    _mount.callMount(index);
  }
}
