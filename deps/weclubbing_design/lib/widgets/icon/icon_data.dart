part of 'icon.dart';

/// 图标数据类
class DSIconData extends IconData {
  /// 构造
  const DSIconData(
    int codePoint, {
    this.name,
    String? fontFamily,
    String? fontPackage,
  }) : super(
          codePoint,
          fontFamily: fontFamily ?? "vantIcon",
          fontPackage: fontPackage ?? 'weclubbing_design',
        );

  ///
  final String? name;
}
