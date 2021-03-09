import 'package:flutter/material.dart' as material;

/// 图标数据类
class DSIconData extends material.IconData {
  /// 初始化
  const DSIconData(
    int codePoint, {
    String? fontFamily,
  }) : super(
          codePoint,
          fontFamily: fontFamily ?? "vant-icon",
        );
}
