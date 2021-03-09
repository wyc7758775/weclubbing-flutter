import 'package:flutter/material.dart' as material;

/// 图标数据类
class IconData extends material.IconData {
  /// 初始化
  const IconData(
    int codePoint, {
    String? fontFamily,
  }) : super(
          codePoint,
          fontFamily: fontFamily ?? "vant-icon",
        );
}
