part of 'nav_bar.dart';

/// 设计规范-组件规范-导航栏规范
class DSNavBarTheme {
  /// 构造
  DSNavBarTheme({
    this.navBarHeight,
    this.navBarBackgroundColor,
    this.navBarLeadingIconSize,
    this.navBarLeadingIconColor,
    this.navBarTitleFontSize,
    this.navBarTitleTextColor,
  });

  /// 高
  final double? navBarHeight;

  /// 背景颜色
  final Color? navBarBackgroundColor;

  /// 左侧图标大小
  final double? navBarLeadingIconSize;

  /// 左侧图标颜色
  final Color? navBarLeadingIconColor;

  /// 标题字体大小
  final double? navBarTitleFontSize;

  /// 标题字体颜色
  final Color? navBarTitleTextColor;

  /// 复制
  DSNavBarTheme copyWith({
    double? navBarHeight,
    Color? navBarBackgroundColor,
    double? navBarLeadingIconSize,
    Color? navBarLeadingIconColor,
    double? navBarTitleFontSize,
    Color? navBarTitleTextColor,
  }) {
    return DSNavBarTheme(
      navBarHeight: navBarHeight ?? this.navBarHeight,
      navBarBackgroundColor:
          navBarBackgroundColor ?? this.navBarBackgroundColor,
      navBarLeadingIconSize:
          navBarLeadingIconSize ?? this.navBarLeadingIconSize,
      navBarLeadingIconColor:
          navBarLeadingIconColor ?? this.navBarLeadingIconColor,
      navBarTitleFontSize: navBarTitleFontSize ?? this.navBarTitleFontSize,
      navBarTitleTextColor: navBarTitleTextColor ?? this.navBarTitleTextColor,
    );
  }

  /// 合并
  DSNavBarTheme merge(DSNavBarTheme? other) {
    return copyWith(
      navBarHeight: other?.navBarHeight,
      navBarBackgroundColor: other?.navBarBackgroundColor,
      navBarLeadingIconSize: other?.navBarLeadingIconSize,
      navBarLeadingIconColor: other?.navBarLeadingIconColor,
      navBarTitleFontSize: other?.navBarTitleFontSize,
      navBarTitleTextColor: other?.navBarTitleTextColor,
    );
  }

  /// 属性值
  T keyValue<T>(String key) {
    final map = toMap();
    return map[key] as T;
  }

  /// 序列化
  Map<String, dynamic> toMap() => <String, dynamic>{
        "navBarHeight": navBarHeight,
        "navBarBackgroundColor": navBarBackgroundColor,
        "navBarLeadingIconSize": navBarLeadingIconSize,
        "navBarLeadingIconColor": navBarLeadingIconColor,
        "navBarTitleFontSize": navBarTitleFontSize,
        "navBarTitleTextColor": navBarTitleTextColor,
      };
}
