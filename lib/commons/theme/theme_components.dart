import 'package:weclubbing/design_widgets/design_widgets.dart';

/// 设计规范-组件规范
class ThemeComponents {
  /// 构造
  ThemeComponents({
    required this.buttonTheme,
    required this.cellGroupTheme,
    required this.cellTheme,
    required this.iconTheme,
    required this.dividerTheme,
  });

  /// 按钮规范
  final DSButtonTheme buttonTheme;

  /// 单元格组规范
  final DSCellGroupTheme cellGroupTheme;

  /// 单元格规范
  final DSCellTheme cellTheme;

  /// 图标规范
  final DSIconTheme iconTheme;

  /// 分割线规范
  final DSDividerTheme dividerTheme;

  /// 属性值
  T? keyValue<T>(String key) {
    final map = toMap();
    if (map.containsKey(key) && map[key] is T) {
      return map[key] as T;
    }
    return null;
  }

  /// 序列化
  Map<String, dynamic> toMap() => <String, dynamic>{
        "DSButtonTheme": buttonTheme,
        "DSIconTheme": iconTheme,
        "DSCellGroupTheme": cellGroupTheme,
        "DSCellTheme": cellTheme,
        "DSDividerTheme": dividerTheme,
      };
}
