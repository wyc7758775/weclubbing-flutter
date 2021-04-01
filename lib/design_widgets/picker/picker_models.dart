/// 多列
class DSPickerData {
  /// 构造
  DSPickerData({
    required this.data,
  });

  /// 数据
  List<DSPickerDataItem> data;
}

/// 多列 item
class DSPickerDataItem {
  /// 构造
  DSPickerDataItem({
    required this.name,
    required this.value,
  });

  /// 文字
  final String name;

  /// 值
  final String value;
}

/// 级联
class DSPickerCascadeData {
  /// 构造
  DSPickerCascadeData({
    required this.data,
  });

  /// 数据
  List<DSPickerCascadeDataItem> data;
}

/// 级联 item
class DSPickerCascadeDataItem extends DSPickerDataItem {
  /// 构造
  DSPickerCascadeDataItem({
    required String name,
    required String value,
    this.children,
  }) : super(name: name, value: value);

  /// 级联子集
  final List<DSPickerCascadeDataItem>? children;
}
