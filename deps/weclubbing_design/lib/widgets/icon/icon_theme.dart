part of 'icon.dart';

/// 设计规范-组件规范-图标规范
class DSIconTheme {
  /// 构造
  DSIconTheme({
    required this.iconSize12,
    required this.iconSize16,
    required this.iconSize20,
    required this.iconSize24,
    required this.iconSize32,
    required this.iconSize40,
    required this.iconSize44,
  });

  /// 12
  final double iconSize12;

  /// 16
  final double iconSize16;

  /// 20
  final double iconSize20;

  /// 24
  final double iconSize24;

  /// 32
  final double iconSize32;

  /// 40
  final double iconSize40;

  /// 44
  final double iconSize44;

  /// 复制
  DSIconTheme copyWith({
    double? iconSize12,
    double? iconSize16,
    double? iconSize20,
    double? iconSize24,
    double? iconSize32,
    double? iconSize40,
    double? iconSize44,
  }) {
    return DSIconTheme(
      iconSize12: iconSize12 ?? this.iconSize12,
      iconSize16: iconSize16 ?? this.iconSize16,
      iconSize20: iconSize20 ?? this.iconSize20,
      iconSize24: iconSize24 ?? this.iconSize24,
      iconSize32: iconSize32 ?? this.iconSize32,
      iconSize40: iconSize40 ?? this.iconSize40,
      iconSize44: iconSize44 ?? this.iconSize44,
    );
  }

  /// 合并
  DSIconTheme merge(DSIconTheme? other) {
    return copyWith(
      iconSize12: other?.iconSize12,
      iconSize16: other?.iconSize16,
      iconSize20: other?.iconSize20,
      iconSize24: other?.iconSize24,
      iconSize32: other?.iconSize32,
      iconSize40: other?.iconSize40,
      iconSize44: other?.iconSize44,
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
        "iconSize12": iconSize12,
        "iconSize16": iconSize16,
        "iconSize20": iconSize20,
        "iconSize24": iconSize24,
        "iconSize32": iconSize32,
        "iconSize40": iconSize40,
        "iconSize44": iconSize44,
      };
}
