/// 按钮回调
typedef DSSwipeCellActionHandler = Future<void> Function({bool value});

/// 选择回调
typedef DSSwipeCellSelectedIndexPathsChangeCallback = Function(
    List<int> changedIndexPaths, bool selected, int currentSelectedCount);
