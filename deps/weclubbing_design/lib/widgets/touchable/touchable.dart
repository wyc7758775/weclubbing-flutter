// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
//
//
//
// /// 组件
// class DSTouchable extends StatefulWidget {
//   /// 初始化
//   const DSTouchable({
//     Key? key,
//     this.activeOpacity = 0.2,
//     this.underlayColor = Colors.transparent,
//     this.styles,
//     this.onPress,
//     this.onLongPress,
//     this.children,
//     this.child,
//   })  : assert(children != null || child != null),
//         assert(activeOpacity >= 0.0 && activeOpacity <= 1.0),
//         super(key: key);
//
//   /// 点击透明度
//   final double activeOpacity;
//
//   /// 点击背景
//   final Color? underlayColor;
//
//   /// 样式
//   final DSViewStyles? styles;
//
//   /// 点击回调
//   final VoidCallback? onPress;
//
//   /// 长按回调
//   final VoidCallback? onLongPress;
//
//   /// 子元素集
//   final List<Widget>? children;
//
//   /// 子元素
//   final Widget? child;
//
//   /// 是否点击失效
//   bool get disabledPress => onPress == null;
//
//   /// 是否长按失效
//   bool get disabledLongPress => onLongPress == null;
//
//   /// 是否失效
//   bool get disabled => disabledPress && disabledLongPress;
//
//   /// 样式
//   DSViewStyles get containerStyles {
//     /// 样式
//     const defaultContainerStyles = DSViewStyles(
//       flex: 0,
//       borderWidth: 0,
//       borderTopWidth: 0,
//       borderBottomWidth: 0,
//       borderLeftWidth: 0,
//       borderRightWidth: 0,
//       borderRadius: 0,
//       borderTopLeftRadius: 0,
//       borderTopRightRadius: 0,
//       borderBottomLeftRadius: 0,
//       borderBottomRightRadius: 0,
//       opacity: 1,
//       backgroundColor: Colors.transparent,
//     );
//     return styles != null
//         ? styles!.merge(defaultContainerStyles)
//         : defaultContainerStyles;
//   }
//
//   /// 创建状态
//   @override
//   _DSTouchableState createState() => _DSTouchableState();
//
//   /// 调试属性
//   @override
//   void debugFillProperties(DiagnosticPropertiesBuilder properties) {
//     super.debugFillProperties(properties);
//
//     properties.add(DiagnosticsProperty<bool>('disabled', disabled));
//     properties.add(DiagnosticsProperty<DSViewStyles>('styles', styles));
//   }
// }
//
// /// 组件状态
// class _DSTouchableState extends State<DSTouchable>
//     with SingleTickerProviderStateMixin {
//   /// 动画时间设置
//   static const Duration kFadeOutDuration = Duration(milliseconds: 10);
//   static const Duration kFadeInDuration = Duration(milliseconds: 100);
//
//   /// 动画控制器
//   late AnimationController _animationController;
//
//   /// 透明插值
//   final Tween<double> _opacityTween = Tween<double>(begin: 1.0, end: 0.0);
//
//   /// 透明动画
//   late Animation<double> _opacityAnimation;
//
//   /// 颜色插值
//   final DecorationTween _backgroundColorTween = DecorationTween(
//     begin: const BoxDecoration(
//       color: Colors.transparent,
//     ),
//     end: const BoxDecoration(
//       color: Colors.transparent,
//       // No shadow.
//     ),
//   );
//
//   /// 背景颜色动画
//   late Animation<Decoration> _backgroundColorAnimation;
//
//   /// 初始化状态
//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       duration: const Duration(milliseconds: 200),
//       value: 0.0,
//       vsync: this,
//     );
//     _opacityAnimation = _opacityTween.animate(CurvedAnimation(
//       parent: _animationController,
//       curve: const Interval(0.0, 1.0),
//     ));
//     _backgroundColorAnimation =
//         _backgroundColorTween.animate(_animationController);
//     _setTween();
//   }
//
//   /// 更新组件
//   @override
//   void didUpdateWidget(DSTouchable old) {
//     super.didUpdateWidget(old);
//     _setTween();
//   }
//
//   /// 设置插值
//   void _setTween() {
//     _opacityTween.begin = widget.styles?.opacity ?? 1.0;
//     _opacityTween.end = widget.activeOpacity;
//
//     _backgroundColorTween.begin = BoxDecoration(
//       color: widget.styles?.backgroundColor ?? Colors.transparent,
//       border: widget.styles?.nativeBorder,
//       borderRadius: widget.styles?.nativeBorderRadius,
//     );
//     _backgroundColorTween.end = BoxDecoration(
//       color: widget.underlayColor,
//       border: widget.styles?.nativeBorder,
//       borderRadius: widget.styles?.nativeBorderRadius,
//     );
//   }
//
//   /// 销毁组件
//   @override
//   void dispose() {
//     _animationController.dispose();
//     super.dispose();
//   }
//
//   /// 是否按压
//   bool _isHeldDown = false;
//
//   /// 是否长按
//   bool _isLongPress = false;
//
//   /// 点击按下回调
//   void _handlePressDown(TapDownDetails event) {
//     if (!_isHeldDown) {
//       _isHeldDown = true;
//       _animate();
//     }
//   }
//
//   /// 点击松开回调
//   void _handlePressUp(TapUpDetails event) {
//     if (_isHeldDown) {
//       _isHeldDown = false;
//       _animate();
//     }
//   }
//
//   /// 点击取消回调
//   void _handlePressCancel() {
//     // TODO 延迟回调
//     Future.delayed(const Duration(milliseconds: 10), () {
//       if (_isHeldDown && !_isLongPress) {
//         _isHeldDown = false;
//         _animate();
//       }
//     });
//   }
//
//   /// 长按开始回调
//   void _handleLongPressStart(LongPressStartDetails d) {
//     _isLongPress = true;
//   }
//
//   /// 长按松开回调
//   void _handleLongPressUp() {
//     if (_isHeldDown && _isLongPress) {
//       _isLongPress = false;
//       _isHeldDown = false;
//       _animate();
//     }
//   }
//
//   /// 动画
//   void _animate() {
//     if (!mounted || _animationController.isAnimating) {
//       return;
//     }
//     final bool wasHeldDown = _isHeldDown;
//     final TickerFuture ticker = wasHeldDown
//         ? _animationController.animateTo(1.0, duration: kFadeOutDuration)
//         : _animationController.animateTo(0.0, duration: kFadeInDuration);
//     ticker.then<void>((void value) {
//       if (mounted && wasHeldDown != _isHeldDown) {
//         _animate();
//       }
//     });
//   }
//
//   /// 构建渲染
//   @override
//   Widget build(BuildContext context) {
//     /// 渲染
//     return GestureDetector(
//       behavior: HitTestBehavior.opaque,
//       onTapDown: !widget.disabled ? _handlePressDown : null,
//       onTapUp: !widget.disabled ? _handlePressUp : null,
//       onTapCancel: !widget.disabled ? _handlePressCancel : null,
//       onLongPressStart:
//           !widget.disabledLongPress ? _handleLongPressStart : null,
//       onLongPressUp: !widget.disabledLongPress ? _handleLongPressUp : null,
//       onTap: widget.onPress,
//       onLongPress: widget.onLongPress,
//       child: Semantics(
//         button: true,
//         child: FadeTransition(
//           opacity: _opacityAnimation,
//           child: DecoratedBoxTransition(
//             decoration: _backgroundColorAnimation,
//             child: DSView(
//               styles: widget.containerStyles,
//               children: widget.children != null && widget.children!.isNotEmpty
//                   ? widget.children
//                   : widget.child != null
//                       ? [widget.child!]
//                       : [],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
