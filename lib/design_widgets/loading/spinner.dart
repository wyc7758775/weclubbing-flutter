import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:styled_widget/styled_widget.dart';

import 'package:weclubbing/commons/controllers/theme_controller.dart';
import 'package:weclubbing/commons/get_x/get_x.dart';
import 'package:weclubbing/commons/theme/theme_config.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

/// 加载圆圈
class LoadingSpinner extends GetView<ThemeController> {
  /// 主题配置
  ThemeConfig get themeConfig =>
      controller.themeModel.value.customTheme.themeConfig;

  /// 初始化
  const LoadingSpinner({
    Key key,
    this.value,
    this.size = 24,
    this.valueColor,
    this.styles,
  }) : super(key: key);

  /// 进度(0-1)
  final double value;

  /// 大小
  final double size;

  /// 转动圆圈颜色
  final Color valueColor;

  /// 样式
  final ViewStyles styles;

  /// 加载外层样式
  ViewStyles get _styles {
    return ViewStyles(
      flexDirection: ViewStylesFlexDirection.row,
      justifyContentSize: ViewStylesJustifyContentSize.min,
      justifyContent: ViewStylesJustifyContent.center,
      alignItems: ViewStylesAlignItems.center,
      width: size,
      height: size,
    ).merge(styles);
  }

  /// 渲染
  @override
  Widget build(BuildContext context) {
    return View(
      styles: _styles.merge(styles),
      children: [
        SpinnerIndicator(
          radius: size,
          value: value,
          valueColor: valueColor ?? themeConfig.colors.primary,
        ).constrained(width: size, height: size),
      ],
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);

    properties.add(DiagnosticsProperty<double>('value', value));
    properties.add(DiagnosticsProperty<double>('size', size));
    properties.add(DiagnosticsProperty<Color>('valueColor', valueColor));
    properties.add(DiagnosticsProperty<ViewStyles>('styles', styles));
  }
}

///
const double _kDefaultIndicatorRadius = 10.0;

/// 加载菊花
class SpinnerIndicator extends StatefulWidget {
  /// 初始化
  const SpinnerIndicator({
    Key key,
    this.valueColor,
    this.radius = _kDefaultIndicatorRadius,
    this.value,
  })  : assert(radius != null),
        assert(radius > 0.0),
        super(key: key);

  /// 颜色
  final Color valueColor;

  /// 大小
  final double radius;

  /// 进度
  final double value;

  @override
  _SpinnerIndicatorState createState() => _SpinnerIndicatorState();
}

class _SpinnerIndicatorState extends State<SpinnerIndicator>
    with SingleTickerProviderStateMixin {
  AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
    if (widget.value == null) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(SpinnerIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.value == null && !_controller.isAnimating) {
      _controller.repeat();
    } else if (widget.value != null && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.radius * 2,
      width: widget.radius * 2,
      child: CustomPaint(
        painter: _SpinnerIndicatorPainter(
          position: _controller,
          valueColor: widget.valueColor,
          radius: widget.radius,
          value: widget.value,
        ),
      ),
    );
  }
}

const double _kTwoPI = math.pi * 2.0;

/// The alpha value that is used to draw the partially revealed ticks.
const int _partiallyRevealedAlpha = 147;

///
const alphaValues = <int>[
  47,
  47,
  47,
  47,
  72,
  97,
  122,
  147,
];

class _SpinnerIndicatorPainter extends CustomPainter {
  _SpinnerIndicatorPainter({
    @required this.position,
    @required this.valueColor,
    @required this.radius,
    @required this.value,
  })  : tickFundamentalRRect = RRect.fromLTRBXY(
          -radius / _kDefaultIndicatorRadius,
          -radius / 3.0,
          radius / _kDefaultIndicatorRadius,
          -radius,
          radius / _kDefaultIndicatorRadius,
          radius / _kDefaultIndicatorRadius,
        ),
        super(repaint: position);

  final Animation<double> position;
  final Color valueColor;
  final double radius;
  final double value;

  final RRect tickFundamentalRRect;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint();
    final int tickCount = alphaValues.length;

    canvas.save();
    canvas.translate(size.width / 2.0, size.height / 2.0);

    final int activeTick = (tickCount * position.value).floor();

    for (int i = 0; i < tickCount * (value ?? 1); ++i) {
      final int t = (i - activeTick) % tickCount;
      paint.color = valueColor.withAlpha(value != null && value < 1
          ? _partiallyRevealedAlpha
          : alphaValues[t]);
      canvas.drawRRect(tickFundamentalRRect, paint);
      canvas.rotate(_kTwoPI / tickCount);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(_SpinnerIndicatorPainter oldPainter) {
    return oldPainter.position != position ||
        oldPainter.valueColor != valueColor ||
        oldPainter.value != value;
  }
}
