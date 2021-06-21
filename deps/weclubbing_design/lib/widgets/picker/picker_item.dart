part of 'picker.dart';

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
