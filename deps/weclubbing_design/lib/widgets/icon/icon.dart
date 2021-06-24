import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

part 'icon_data.dart';

part 'icon_theme.dart';

part 'icons.dart';

/// icon
enum DSIconSizeTypes {
  ///
  size12,

  ///
  size16,

  ///
  size20,

  ///
  size24,

  ///
  size32,

  ///
  size40,

  ///
  size44,
}

/// 图标组件
class DSIcon extends StatelessWidget {
  /// 构造
  const DSIcon(
    this.icon, {
    Key? key,
    this.color,
    this.size,
    this.sizeType = DSIconSizeTypes.size16,
    this.semanticLabel,
    this.textDirection,
  })  : assert(size == null || size > 0),
        super(key: key);

  /// icon 源数据
  final IconData icon;

  /// 图标颜色
  final Color? color;

  /// 图标大小
  final double? size;

  /// 图标大小类型
  final DSIconSizeTypes sizeType;

  /// 无障碍
  final String? semanticLabel;

  /// 方向
  final TextDirection? textDirection;

  double _getSize(BuildContext context) {
    if (size != null) {
      return size!;
    }
    final iconThemeData = DSIconTheme.of(context);
    double? _size;
    switch (sizeType) {
      case DSIconSizeTypes.size12:
        _size = iconThemeData.iconSize12;
        break;
      case DSIconSizeTypes.size16:
        _size = iconThemeData.iconSize16;
        break;
      case DSIconSizeTypes.size20:
        _size = iconThemeData.iconSize20;
        break;
      case DSIconSizeTypes.size24:
        _size = iconThemeData.iconSize24;
        break;
      case DSIconSizeTypes.size32:
        _size = iconThemeData.iconSize32;
        break;
      case DSIconSizeTypes.size40:
        _size = iconThemeData.iconSize40;
        break;
      case DSIconSizeTypes.size44:
        _size = iconThemeData.iconSize44;
        break;
    }
    return _size ?? 16;
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    return Icon(
      icon,
      size: _getSize(context),
      color: color,
      semanticLabel: semanticLabel,
      textDirection: textDirection,
    );
  }
}
