import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/theme_2.dart';

import '../loading/loading.dart';

part 'switch_theme.dart';

/// 回调
typedef DSSwitchCallback = void Function({required bool value});

/// Switch 开关
class DSSwitch extends StatefulWidget {
  /// 构造
  const DSSwitch({
    Key? key,
    required this.value,
    this.disabled = false,
    this.loading = false,
    this.loadingWidget,
    required this.onChange,
  }) : super(key: key);

  /// 开关选中状态
  final bool value;

  /// 是否为禁用状态
  final bool disabled;

  /// 是否为加载状态
  final bool loading;

  /// 加载组件
  final Widget? loadingWidget;

  /// 开关状态切换时触发
  final DSSwitchCallback onChange;

  @override
  _DSSwitchState createState() => _DSSwitchState();
}

class _DSSwitchState extends State<DSSwitch>
    with SingleTickerProviderStateMixin {
  /// 位置动画控制器
  late AnimationController _animationController;

  /// 位置动画曲线
  late CurvedAnimation _positionCurved;

  /// 位置插值
  late Tween<double> _positionTween;

  /// 位置动画
  late Animation<double> _positionAnimation;

  /// 颜色插值
  late DecorationTween _backgroundColorTween;

  /// 背景颜色动画
  late Animation<Decoration> _backgroundColorAnimation;

  /// 主题数据
  late DSSwitchThemeData _switchThemeData;

  late double _maxTranslateX;

  /// 初始化
  bool _isInit = false;

  /// 是否开启位置动画
  bool _needsPositionAnimation = false;

  /// 是否禁用
  bool get _enabled => !widget.loading && !widget.disabled;

  @override
  void didUpdateWidget(DSSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    update(oldWidget);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  /// 初始化
  void init() {
    setMaxTranslateX();
    _animationController = AnimationController(
      duration: Duration(milliseconds: _switchThemeData.switchDuration ?? 0),
      value: widget.value ? 1.0 : 0.0,
      vsync: this,
    )..addListener(() {
        setState(() {});
      });
    _positionCurved = CurvedAnimation(
      parent: _animationController,
      curve: Curves.linear,
    );
    _positionTween = Tween<double>(
      begin: 0.0,
      end: _maxTranslateX,
    );
    _positionAnimation = _positionTween.animate(_positionCurved);
    _backgroundColorTween = DecorationTween(
      begin: BoxDecoration(
        color: _switchThemeData.switchInactiveColor,
        borderRadius: BorderRadius.circular(999),
      ),
      end: BoxDecoration(
        color: _switchThemeData.switchActiveColor,
        borderRadius: BorderRadius.circular(999),
        // No shadow.
      ),
    );
    _backgroundColorAnimation =
        _backgroundColorTween.animate(_animationController);
  }

  void update(DSSwitch oldWidget) {
    final _nextSwitchThemeData = DSSwitchTheme.of(context);
    if (_nextSwitchThemeData != _switchThemeData) {
      if (_nextSwitchThemeData != _switchThemeData) {
        _switchThemeData = _nextSwitchThemeData;
      }
      setMaxTranslateX();
      _needsPositionAnimation = true;
      _backgroundColorTween
        ..begin = BoxDecoration(
          color: _switchThemeData.switchInactiveColor,
          borderRadius: BorderRadius.circular(999),
        )
        ..end = BoxDecoration(
          color: _switchThemeData.switchActiveColor,
          borderRadius: BorderRadius.circular(999),
          // No shadow.
        );
      _positionTween.end = _maxTranslateX;
    }
    if (_needsPositionAnimation || oldWidget.value != widget.value) {
      _resumePositionAnimation(isLinear: _needsPositionAnimation);
    }
  }

  void setMaxTranslateX() {
    _maxTranslateX = (_switchThemeData.switchWidth ?? 0) -
        (_switchThemeData.switchPadding ?? 0) * 2 -
        (_switchThemeData.switchSize ?? 0);
  }

  @override
  Widget build(BuildContext context) {
    _switchThemeData = DSSwitchTheme.of(context);

    /// 初始化
    if (!_isInit) {
      init();
      _isInit = true;
    }

    /// 动画
    if (_needsPositionAnimation) {
      _resumePositionAnimation();
    }

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: _handleTapDown,
      onTap: _handleTap,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      onHorizontalDragStart: _handleDragStart,
      onHorizontalDragUpdate: _handleDragUpdate,
      onHorizontalDragEnd: _handleDragEnd,
      child: Semantics(
          button: true,
          child: Opacity(
            opacity:
                (_enabled ? 1 : _switchThemeData.switchDisabledOpacity) ?? 1,
            child: DecoratedBoxTransition(
              decoration: _backgroundColorAnimation,
              child: Container(
                width: _switchThemeData.switchWidth,
                height: _switchThemeData.switchHeight,
                padding: EdgeInsets.all(_switchThemeData.switchPadding ?? 0),
                alignment: Alignment.centerLeft,
                child: Transform.translate(
                  offset: Offset(_positionAnimation.value, 0),
                  child: Container(
                    width: _switchThemeData.switchSize,
                    height: _switchThemeData.switchSize,
                    decoration: BoxDecoration(
                      color: _switchThemeData.switchCircleColor,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    alignment: Alignment.center,
                    child: widget.loading
                        ? (widget.loadingWidget != null
                            ? widget.loadingWidget!
                            : DSLoadingTheme(
                                data: DSLoadingThemeData(
                                  loadingSize:
                                      (_switchThemeData.switchSize ?? 0) / 2,
                                ),
                                child: const DSLoading(),
                              ))
                        : null,
                  ),
                ),
              ),
            ),
          )),
    );
  }

  /// 开启位置动画
  void _resumePositionAnimation({bool isLinear = true}) {
    _needsPositionAnimation = false;
    _positionCurved
      ..curve = isLinear ? Curves.linear : Curves.ease
      ..reverseCurve = isLinear ? Curves.linear : Curves.ease.flipped;
    if (widget.value) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }
  }

  /// 点击按下回调
  void _handleTapDown(TapDownDetails details) {
    if (_enabled) _needsPositionAnimation = false;
  }

  /// 点击回调
  void _handleTap() {
    if (_enabled) {
      widget.onChange(value: !widget.value);
      _emitVibration();
    }
  }

  /// 点击抬起回调
  void _handleTapUp(TapUpDetails details) {
    if (_enabled) {
      _needsPositionAnimation = false;
    }
  }

  /// 点击取消回调
  void _handleTapCancel() {}

  /// 拖动开始回调
  void _handleDragStart(DragStartDetails details) {
    if (_enabled) {
      _needsPositionAnimation = false;

      _emitVibration();
    }
  }

  /// 拖动回调
  void _handleDragUpdate(DragUpdateDetails details) {
    if (_enabled) {
      _positionCurved
        ..curve = Curves.linear
        ..reverseCurve = Curves.linear;
      final double delta = details.delta.dx / _maxTranslateX;
      _animationController.value += delta;
    }
  }

  /// 拖动结束回调
  void _handleDragEnd(DragEndDetails details) {
    setState(() {
      _needsPositionAnimation = true;
    });

    if (_positionCurved.value >= 0.5 != widget.value) {
      widget.onChange(value: !widget.value);
    }
  }

  /// 震动反馈
  void _emitVibration() {
    switch (defaultTargetPlatform) {
      case TargetPlatform.iOS:
        HapticFeedback.lightImpact();
        break;
      case TargetPlatform.android:
      case TargetPlatform.fuchsia:
      case TargetPlatform.linux:
      case TargetPlatform.macOS:
      case TargetPlatform.windows:
        break;
    }
  }
}
