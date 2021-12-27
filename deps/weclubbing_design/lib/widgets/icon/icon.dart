import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../badge/badge.dart';
import '../image/image.dart';
import '../touchable/touchable.dart';

/// 图标组件
class DSIcon extends StatelessWidget {
  /// 构造
  const DSIcon({
    Key? key,
    this.icon,
    this.iconUrl,
    this.color,
    this.size = 16.0,
    this.semanticLabel,
    this.textDirection,
    this.dot = false,
    this.badge,
    this.imageThemeData,
    this.badgeThemeData,
    this.touchableThemeData,
    this.onPress,
    this.onLongPress,
  })  : assert(size != null && size > 0),
        super(key: key);

  /// icon 源数据
  final IconData? icon;

  /// icon 源数据
  final String? iconUrl;

  /// 图标颜色
  final Color? color;

  /// 图标大小
  final double? size;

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

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    Widget _icon = const SizedBox.shrink();
    final _theme = IconTheme.of(context);
    final _color = color ?? _theme.color;
    final _size = size;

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
