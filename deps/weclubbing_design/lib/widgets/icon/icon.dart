import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../theme/theme_2.dart';

import '../badge/badge.dart';
import '../image/image.dart';
import '../touchable/touchable.dart';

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
  const DSIcon({
    Key? key,
    this.icon,
    this.iconUrl,
    this.color,
    this.size,
    this.sizeType = DSIconSizeTypes.size16,
    this.semanticLabel,
    this.textDirection,
    this.dot = false,
    this.badge,
    this.imageThemeData,
    this.badgeThemeData,
    this.touchableThemeData,
    this.onPress,
    this.onLongPress,
  })
      : assert(size == null || size > 0),
        super(key: key);

  /// icon 源数据
  final IconData? icon;

  /// icon 源数据
  final String? iconUrl;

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

  /// 红点
  final bool dot;

  /// 徽标内容
  final String? badge;

  /// 图片主题
  final DSImageThemeData? imageThemeData;

  /// 徽标主题
  final DSBadgeThemeData? badgeThemeData;

  /// 徽标主题
  final DSTouchableThemeData? touchableThemeData;

  /// 点击
  final VoidCallback? onPress;

  /// 长按
  final VoidCallback? onLongPress;

  double? _getSize(BuildContext context) {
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
    return _size;
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    Widget _icon = const SizedBox.shrink();
    final _theme = IconTheme.of(context);
    final _color = color ?? _theme.color;
    final _size = _getSize(context) ?? _theme.size;

    if (icon == null && iconUrl == null) {
      return _icon;
    }

    if (icon != null) {
      _icon = Icon(
        icon,
        size: _size,
        color: _color,
        semanticLabel: semanticLabel,
        textDirection: textDirection,
      );
    }
    if (iconUrl != null) {
      _icon = DSImageTheme.merge(
        data: imageThemeData,
        child: DSImage.network(
          iconUrl!,
          width: _size,
          height: _size,
          color: _color,
          fit: BoxFit.scaleDown,
        ),
      );
    }
    if (dot || badge != null) {
      _icon = DSBadgeTheme.merge(
        data: badgeThemeData,
        child: DSBadge(
          dot: dot,
          content: badge ?? '',
          child: _icon,
        ),
      );
    }
    if (onPress != null || onLongPress != null) {
      _icon = DSTouchableTheme.merge(
        data: touchableThemeData,
        child: DSTouchable(
          onPress: onPress,
          onLongPress: onLongPress,
          child: _icon,
        ),
      );
    }
    return _icon;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    properties.add(DiagnosticsProperty<IconData>('icon', icon));
    properties.add(DiagnosticsProperty<String>('iconUrl', iconUrl));
    properties.add(DiagnosticsProperty<Color>('color', color));
    properties.add(DiagnosticsProperty<double>('size', size));
    properties.add(DiagnosticsProperty<DSIconSizeTypes>('sizeType', sizeType));
    properties.add(DiagnosticsProperty<String>('semanticLabel', semanticLabel));
    properties.add(
        DiagnosticsProperty<TextDirection>('textDirection', textDirection));
    properties.add(DiagnosticsProperty<bool>('dot', dot));
    properties.add(DiagnosticsProperty<String>('badge', badge));
    properties.add(DiagnosticsProperty<DSImageThemeData>(
        'imageThemeData', imageThemeData));
    properties.add(DiagnosticsProperty<DSBadgeThemeData>(
        'badgeThemeData', badgeThemeData));
    properties.add(DiagnosticsProperty<DSTouchableThemeData>(
        'touchableThemeData', touchableThemeData));
    properties.add(DiagnosticsProperty<VoidCallback>('onPress', onPress));
    properties
        .add(DiagnosticsProperty<VoidCallback>('onLongPress', onLongPress));
    super.debugFillProperties(properties);
  }
}
