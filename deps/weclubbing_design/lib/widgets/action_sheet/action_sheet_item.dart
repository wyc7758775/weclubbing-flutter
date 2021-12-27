part of 'action_sheet.dart';

/// 分享面板单项
@immutable
class DSActionSheetItem {
  /// 构造
  const DSActionSheetItem({
    required this.name,
    this.color,
    this.disabled = false,
  });

  /// 文本
  final String name;

  /// 选项文字颜色
  final Color? color;

  /// 是否为禁用状态
  final bool disabled;
}
