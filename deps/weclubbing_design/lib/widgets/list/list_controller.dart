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

  /// 数据加载控制器
  DSLoaderController? loaderController; // = DSLoaderController();

  /// 状态
  _DSListState<ItemType>? listState;

  /// 触发刷新
  @override
  void callRefresh({Duration duration = const Duration(milliseconds: 300)}) {
    if (loaderController != null && !loaderController!.isDone) {
      loaderController!.loading();
      return;
    }
    super.callRefresh(duration: duration);
  }

  /// 触发加载
  @override
  void callLoad({Duration duration = const Duration(milliseconds: 300)}) {
    if (loaderController != null && !loaderController!.isDone) {
      loaderController!.loading();
      return;
    }
    super.callLoad(duration: duration);
  }

  /// 静默刷新
  Future<void> silentRefresh() async {
    if (loaderController != null && !loaderController!.isDone) {
      loaderController!.loading();
      return;
    }
    return listState?.requestNetwork(1);
  }

  /// 静默加载
  Future<void> silentLoad() async {
    if (loaderController != null && !loaderController!.isDone) {
      loaderController!.loading();
      return;
    }
    return listState?.requestNetwork(pageCount);
  }

  /// 刷新
  Future<void> refresh() async {
    if (loaderController != null && !loaderController!.isDone) {
      loaderController!.loading();
      return;
    }
    return callRefresh();
  }

  /// 加载
  Future<void> load() async {
    if (loaderController != null && !loaderController!.isDone) {
      loaderController!.loading();
      return;
    }
    return callLoad();
  }

  /// 添加数据
  @override
  void add(ItemType item) {
    super.add(item);
    if (loaderController != null && !loaderController!.isDone) {
      loaderController!.done();
    }
  }

  /// 添加数据
  @override
  void addAll(List<ItemType>? list) {
    super.addAll(list);
    if (list != null &&
        list.isNotEmpty &&
        loaderController != null &&
        !loaderController!.isDone) {
      loaderController!.done();
    }
  }

  /// 插入数据
  @override
  void insert(int index, ItemType item) {
    super.insert(index, item);
    if (loaderController != null && !loaderController!.isDone) {
      loaderController!.done();
    }
  }

  /// 插入数据
  @override
  void insertAll(int index, List<ItemType>? list) {
    super.insertAll(index, list);
    if (list != null &&
        list.isNotEmpty &&
        loaderController != null &&
        !loaderController!.isDone) {
      loaderController!.done();
    }
  }

  /// 插入头部
  @override
  void insertAllHead(List<ItemType>? list) {
    super.insertAllHead(list);
    if (list != null &&
        list.isNotEmpty &&
        loaderController != null &&
        !loaderController!.isDone) {
      loaderController!.done();
    }
  }

  /// 插入尾部
  @override
  void insertAllTail(List<ItemType>? list) {
    super.insertAllTail(list);
    if (list != null &&
        list.isNotEmpty &&
        loaderController != null &&
        !loaderController!.isDone) {
      loaderController!.done();
    }
  }

  /// 删除数据
  @override
  void removeAt(int index, ItemType item) {
    super.removeAt(index, item);
    if (loaderController != null && !loaderController!.isDone) {
      loaderController!.done();
    }
  }

  /// 更新数据
  @override
  void upadteAt(int index, ItemType item) {
    super.upadteAt(index, item);
    if (loaderController != null && !loaderController!.isDone) {
      loaderController!.done();
    }
  }

  /// 绑定状态
  @override
  void dispose() {
    super.dispose();
    // super.clear();
    super.destroy();
    loaderController?.dispose();
    loaderController = null;
  }
}
