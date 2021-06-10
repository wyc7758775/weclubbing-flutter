part of 'icon.dart';

/// 图标数据类
class DSIconData extends IconData {
  /// 初始化
  const DSIconData(
    int codePoint, {
    String? fontFamily,
    String? fontPackage,
  }) : super(
          codePoint,
          fontFamily: fontFamily ?? "vantIcon",
          fontPackage: fontPackage ?? 'weclubbing_design',
        );
}
