// import 'dart:math';
//
// import 'package:flutter/foundation.dart';
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
//
//
//
// /// 回调
// typedef DSSwitchCallback = void Function({required bool value});
//
// /// Switch 开关
// class DSSwitch extends StatefulWidget {
//   ///
//   const DSSwitch({
//     Key? key,
//     required this.value,
//     this.loading = false,
//     this.loadingWidget,
//     this.disabled = false,
//     this.size,
//     this.activeColor,
//     this.inactiveColor,
//     required this.onChange,
//     this.theme,
//     this.styles,
//   }) : super(key: key);
//
//   /// 开关选中状态
//   final bool value;
//
//   /// 是否为加载状态
//   final bool loading;
//
//   /// 加载组件
//   final Widget? loadingWidget;
//
//   /// 是否为禁用状态
//   final bool disabled;
//
//   /// 开关尺寸
//   final double? size;
//
//   /// 打开时的背景色
//   final Color? activeColor;
//
//   /// 关闭时的背景色
//   final Color? inactiveColor;
//
//   /// 开关状态切换时触发
//   final DSSwitchCallback onChange;
//
//   /// 自定义主题
//   final DSSwitchTheme? theme;
//
//   /// 自定义样式
//   final DSSwitchStyles? styles;
//
//   /// 当前组件样式(Null Safety)
//   DSSwitchStyles get _styles => styles ?? DSSwitchStyles(theme: theme);
//
//   @override
//   _DSSwitchState createState() => _DSSwitchState();
// }
//
// class _DSSwitchState extends State<DSSwitch>
//     with SingleTickerProviderStateMixin {
//   /// 位置动画控制器
//   late AnimationController _animationController;
//
//   /// 位置动画曲线
//   late CurvedAnimation _positionCurved;
//
//   /// 位置插值
//   late Tween<double> _positionTween;
//
//   /// 位置动画
//   late Animation<double> _positionAnimation;
//
//   /// 颜色插值
//   late DecorationTween _backgroundColorTween;
//
//   /// 背景颜色动画
//   late Animation<Decoration> _backgroundColorAnimation;
//
//   /// 是否开启位置动画
//   bool _needsPositionAnimation = false;
//
//   /// 是否禁用
//   bool get _enabled => !widget.loading && !widget.disabled;
//
//   /// 动画时间
//   Duration get _transitionDuration =>
//       widget._styles.activeTheme.switchTransitionDuration;
//
//   double get _maxTranslateX =>
//       widget._styles.getMaxTranslateX(size: widget.size);
//
//   /// 打开时的背景色
//   Color get _activeColor =>
//       widget.activeColor ?? widget._styles.activeTheme.switchActiveColor;
//
//   /// 关闭时的背景色
//   Color get _inactiveColor =>
//       widget.inactiveColor ?? widget._styles.activeTheme.switchInactiveColor;
//
//   /// 外层样式
//   DSViewStyles get _containerStyles =>
//       widget._styles.getContainerStyles(size: widget.size);
//
//   /// 外层样式
//   DSViewStyles get _circleStyles =>
//       widget._styles.getCircleStyles(size: widget.size);
//
//   double get _loadingSize =>
//       min(
//         _circleStyles.computedMaxWidth!,
//         _circleStyles.computedMaxHeight!,
//       ) /
//       5 *
//       4;
//
//   @override
//   void initState() {
//     super.initState();
//     final containerStyles = _containerStyles;
//     _animationController = AnimationController(
//       duration: _transitionDuration,
//       value: widget.value ? 1.0 : 0.0,
//       vsync: this,
//     )..addListener(() {
//         setState(() {});
//       });
//     _positionCurved = CurvedAnimation(
//       parent: _animationController,
//       curve: Curves.linear,
//     );
//     _positionTween = Tween<double>(
//       begin: 0.0,
//       end: _maxTranslateX,
//     );
//     _positionAnimation = _positionTween.animate(_positionCurved);
//     _backgroundColorTween = DecorationTween(
//       begin: BoxDecoration(
//         color: _inactiveColor,
//         border: containerStyles.nativeBorder,
//         borderRadius: containerStyles.nativeBorderRadius,
//       ),
//       end: BoxDecoration(
//         color: _activeColor,
//         border: containerStyles.nativeBorder,
//         borderRadius: containerStyles.nativeBorderRadius,
//         // No shadow.
//       ),
//     );
//     _backgroundColorAnimation =
//         _backgroundColorTween.animate(_animationController);
//   }
//
//   @override
//   void didUpdateWidget(DSSwitch oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     if (widget.activeColor != oldWidget.activeColor ||
//         widget.inactiveColor != oldWidget.inactiveColor ||
//         widget.size != oldWidget.size) {
//       final containerStyles = _containerStyles;
//       _needsPositionAnimation = true;
//       _backgroundColorTween
//         ..begin = BoxDecoration(
//           color: _inactiveColor,
//           border: containerStyles.nativeBorder,
//           borderRadius: containerStyles.nativeBorderRadius,
//         )
//         ..end = BoxDecoration(
//           color: _activeColor,
//           border: containerStyles.nativeBorder,
//           borderRadius: containerStyles.nativeBorderRadius,
//           // No shadow.
//         );
//       _positionTween.end = _maxTranslateX;
//     }
//     if (_needsPositionAnimation || oldWidget.value != widget.value) {
//       _resumePositionAnimation(isLinear: _needsPositionAnimation);
//     }
//   }
//
//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     if (_needsPositionAnimation) _resumePositionAnimation();
//     return GestureDetector(
//       behavior: HitTestBehavior.opaque,
//       onTapDown: _handleTapDown,
//       onTap: _handleTap,
//       onTapUp: _handleTapUp,
//       onTapCancel: _handleTapCancel,
//       onHorizontalDragStart: _handleDragStart,
//       onHorizontalDragUpdate: _handleDragUpdate,
//       onHorizontalDragEnd: _handleDragEnd,
//       child: Semantics(
//           button: true,
//           child: Opacity(
//             opacity:
//                 _enabled ? 1 : widget._styles.activeTheme.switchDisabledOpacity,
//             child: DecoratedBoxTransition(
//               decoration: _backgroundColorAnimation,
//               child: DSView(
//                 styles: _containerStyles,
//                 children: [
//                   Transform.translate(
//                     offset: Offset(_positionAnimation.value, 0),
//                     child: DSView(
//                       styles: _circleStyles,
//                       children: [
//                         if (widget.loading)
//                           if (widget.loadingWidget != null)
//                             widget.loadingWidget!
//                           else
//                             DSLoading(
//                               size: _loadingSize,
//                             ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           )),
//     );
//   }
//
//   /// 开启位置动画
//   void _resumePositionAnimation({bool isLinear = true}) {
//     _needsPositionAnimation = false;
//     _positionCurved
//       ..curve = isLinear ? Curves.linear : Curves.ease
//       ..reverseCurve = isLinear ? Curves.linear : Curves.ease.flipped;
//     if (widget.value) {
//       _animationController.forward();
//     } else {
//       _animationController.reverse();
//     }
//   }
//
//   /// 点击按下回调
//   void _handleTapDown(TapDownDetails details) {
//     if (_enabled) _needsPositionAnimation = false;
//   }
//
//   /// 点击回调
//   void _handleTap() {
//     if (_enabled) {
//       widget.onChange(value: !widget.value);
//       _emitVibration();
//     }
//   }
//
//   /// 点击抬起回调
//   void _handleTapUp(TapUpDetails details) {
//     if (_enabled) {
//       _needsPositionAnimation = false;
//     }
//   }
//
//   /// 点击取消回调
//   void _handleTapCancel() {}
//
//   /// 拖动开始回调
//   void _handleDragStart(DragStartDetails details) {
//     if (_enabled) {
//       _needsPositionAnimation = false;
//
//       _emitVibration();
//     }
//   }
//
//   /// 拖动回调
//   void _handleDragUpdate(DragUpdateDetails details) {
//     if (_enabled) {
//       _positionCurved
//         ..curve = Curves.linear
//         ..reverseCurve = Curves.linear;
//       final double delta = details.delta.dx / _maxTranslateX;
//       _animationController.value += delta;
//     }
//   }
//
//   /// 拖动结束回调
//   void _handleDragEnd(DragEndDetails details) {
//     setState(() {
//       _needsPositionAnimation = true;
//     });
//
//     if (_positionCurved.value >= 0.5 != widget.value) {
//       widget.onChange(value: !widget.value);
//     }
//   }
//
//   /// 震动反馈
//   void _emitVibration() {
//     switch (defaultTargetPlatform) {
//       case TargetPlatform.iOS:
//         HapticFeedback.lightImpact();
//         break;
//       case TargetPlatform.android:
//       case TargetPlatform.fuchsia:
//       case TargetPlatform.linux:
//       case TargetPlatform.macOS:
//       case TargetPlatform.windows:
//         break;
//     }
//   }
// }
