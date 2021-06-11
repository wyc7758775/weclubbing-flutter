part of 'touchable.dart';

/// 设计规范-组件规范-触摸点击规范
class DSTouchableTheme {
  /// 构造
  DSTouchableTheme({
    this.color,
    this.focusColor,
    this.hoverColor,
    this.highlightColor,
    this.splashColor,
  });

  /// 背景颜色
  final Color? color;

  /// web 焦点颜色
  final Color? focusColor;

  /// web 悬停颜色
  final Color? hoverColor;

  /// 高亮颜色
  final Color? highlightColor;

  /// 涟漪颜色
  final Color? splashColor;

  /// 复制
  DSTouchableTheme copyWith({
    final Color? color,
    final Color? focusColor,
    final Color? hoverColor,
    final Color? highlightColor,
    final Color? splashColor,
  }) {
    return DSTouchableTheme(
      color: color ?? this.color,
      focusColor: focusColor ?? this.focusColor,
      hoverColor: hoverColor ?? this.hoverColor,
      highlightColor: highlightColor ?? this.highlightColor,
      splashColor: splashColor ?? this.splashColor,
    );
  }

  /// 合并
  DSTouchableTheme merge(DSTouchableTheme? other) {
    return copyWith(
      color: other?.color,
      focusColor: other?.focusColor,
      hoverColor: other?.hoverColor,
      highlightColor: other?.highlightColor,
      splashColor: other?.splashColor,
    );
  }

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
        "color": color,
        "focusColor": focusColor,
        "hoverColor": hoverColor,
        "highlightColor": highlightColor,
        "splashColor": splashColor,
      };
}
