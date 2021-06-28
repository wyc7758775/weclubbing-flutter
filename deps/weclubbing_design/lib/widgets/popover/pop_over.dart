// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart' as getx;
//
//
// import 'pop_over_styles.dart';
//
// /// 尖角位置
// enum DSPopOverArrowPosition {
//   /// 上左
//   topCenter,
//
//   /// 上中
//   topLeft,
//
//   /// 上右
//   topRight,
//
//   /// 下中
//   bottomCenter,
//
//   /// 下左
//   bottomLeft,
//
//   /// 下右
//   bottomRight,
//
//   /// 右上
//   rightTop,
//
//   /// 右中
//   rightCenter,
//
//   /// 右下
//   rightBottom,
//
//   /// 左上
//   leftTop,
//
//   /// 左中
//   leftCenter,
//
//   /// 左下
//   leftBottom,
// }
//
// ///主题
// enum DSPopOverColorTheme {
//   /// 浅色风格
//   light,
//
//   /// 深色风格
//   dark,
// }
//
// ///气泡选项
// class DSPopOverOptions {
//   ///图标
//   IconData? icon;
//
//   ///标题
//   String? title;
//
//   ///是否可用
//   bool? enable;
//
//   ///构造函数
//   DSPopOverOptions({
//     this.title,
//     this.icon,
//     this.enable,
//   });
// }
//
// ///气泡
// class DSPopOver {
//   /// 展示气泡
//   static void show(
//       {required GlobalKey target,
//       Widget? view,
//       List<DSPopOverOptions>? options,
//       bool? useOverlay,
//       DSPopOverArrowPosition? position,
//       Function? onClose,
//       PaintingStyle? paint,
//       DSPopOverStyles? styles,
//       DSPopOverColorTheme? colorTheme,
//       Function? onCellClick}) {
//     DSPopOverUtil().show(
//       target: target,
//       view: view,
//       options: options,
//       useOverlay: useOverlay,
//       position: position,
//       onClose: onClose,
//       paint: paint,
//       styles: styles,
//       colorTheme: colorTheme,
//       onCellClick: onCellClick,
//     );
//   }
// }
//
// ///气泡
// class DSPopOverUtil {
//   /// 遮罩层状态类
//   OverlayState? _overlayState;
//
//   /// 遮罩组件
//   OverlayEntry? _overlayEntry;
//
//   /// 气泡左坐标
//   double? left;
//
//   /// 气泡上坐标
//   double? top;
//
//   /// 自定义展示组件
//   Widget? view;
//
//   /// 展示内容
//   List<DSPopOverOptions>? options;
//
//   /// 是否使用遮罩背景
//   bool? useOverlay;
//
//   /// 箭头位置
//   DSPopOverArrowPosition? position;
//
//   /// 画笔，实心或者边框
//   PaintingStyle? paint;
//
//   /// 样式
//   DSPopOverStyles? styles;
//
//   /// 关闭回调
//   Function? onClose;
//
//   /// 展示项点击回调
//   Function? onCellClick;
//
//   /// 气泡组件大小
//   double? width, height;
//
//   /// 气泡
//   RenderBox? targetSize;
//
//   /// 气泡主题
//   DSPopOverColorTheme? colorTheme;
//
//   /// 气泡key，用于调用关闭
//   GlobalKey<_BubbleWidgetState>? _bubbleKey;
//
//   static final DSPopOverUtil _singleton = DSPopOverUtil._getInstance();
//
//   /// 工厂
//   factory DSPopOverUtil() {
//     return _singleton;
//   }
//
//   /// 单例
//   DSPopOverUtil._getInstance() {
//     final GlobalKey<NavigatorState> key = getx.Get.key;
//
//     final NavigatorState state = key.currentState!;
//
//     _overlayState = state.overlay;
//   }
//
//   /// 展示气泡
//   void show(
//       {required GlobalKey target,
//       Widget? view,
//       List<DSPopOverOptions>? options,
//       bool? useOverlay,
//       DSPopOverArrowPosition? position,
//       Function? onClose,
//       PaintingStyle? paint,
//       DSPopOverStyles? styles,
//       DSPopOverColorTheme? colorTheme,
//       Function? onCellClick}) {
//     this.left = left = 0;
//     this.top = top = 0;
//     this.view = view;
//     this.options = options;
//     this.useOverlay = useOverlay;
//     this.position = position;
//     this.onClose = onClose;
//     this.paint = paint;
//     this.onCellClick = onCellClick;
//     this.styles = styles;
//     this.colorTheme = colorTheme;
//
//     targetSize = target.currentContext!.findRenderObject() as RenderBox;
//     Offset offset = targetSize!.localToGlobal(Offset.zero);
//
//     top = offset.dy;
//     left = offset.dx;
//
//     if (_overlayEntry != null) {
//       _overlayEntry!.remove();
//     }
//     create();
//   }
//
//   /// 遮罩层点击调用气泡层关闭动画
//   void close() {
//     _bubbleKey!.currentState!.close();
//   }
//
//   /// 关闭气泡
//   Future<Null> dismiss() async {
//     if (_overlayEntry != null && _overlayState != null) {
//       _overlayEntry!.remove();
//       _overlayEntry = null;
//       options = null;
//       view = null;
//       _bubbleKey = null;
//     }
//     if (onClose != null) {
//       onClose!();
//     }
//   }
//
//   /// 更新气泡
//   void update() {
//     _overlayEntry!.markNeedsBuild();
//   }
//
//   /// 创建气泡
//   void create() {
//     _bubbleKey = GlobalKey();
//     _overlayEntry = OverlayEntry(builder: (BuildContext context) {
//       final Widget temp = GestureDetector(
//         onTap: () {
//           close();
//         },
//         child: Container(
//           child: BubbleWidget(
//             key: _bubbleKey,
//             styles: styles,
//             position: position,
//             colorTheme: colorTheme,
//             child: view ?? getOptionList(),
//             close: () {
//               dismiss();
//             },
//             sizeBack: (w, h, arrowSize) {
//               width = w;
//               height = h;
//               if (position == DSPopOverArrowPosition.bottomLeft) {
//                 top = top! + targetSize!.size.height;
//               } else if (position == DSPopOverArrowPosition.bottomCenter) {
//                 top = top! + targetSize!.size.height;
//                 left = left! + targetSize!.size.width / 2 - w / 2;
//               } else if (position == DSPopOverArrowPosition.bottomRight) {
//                 top = top! + targetSize!.size.height;
//                 left = left! + targetSize!.size.width - w;
//               } else if (position == DSPopOverArrowPosition.topLeft) {
//                 top = top! - h - arrowSize;
//               } else if (position == DSPopOverArrowPosition.topCenter) {
//                 top = top! - h - arrowSize;
//                 left = left! + targetSize!.size.width / 2 - w / 2;
//               } else if (position == DSPopOverArrowPosition.topRight) {
//                 top = top! - h - arrowSize;
//                 left = left! + targetSize!.size.width - w;
//               } else if (position == DSPopOverArrowPosition.leftTop) {
//                 left = left! - w - arrowSize;
//               } else if (position == DSPopOverArrowPosition.leftCenter) {
//                 left = left! - w - arrowSize;
//                 top = top! + targetSize!.size.height / 2 - h / 2;
//               } else if (position == DSPopOverArrowPosition.leftBottom) {
//                 left = left! - w - arrowSize;
//                 top = top! + targetSize!.size.height - h;
//               } else if (position == DSPopOverArrowPosition.rightTop) {
//                 left = left! + targetSize!.size.width;
//               } else if (position == DSPopOverArrowPosition.rightCenter) {
//                 left = left! + targetSize!.size.width;
//                 top = top! + targetSize!.size.height / 2 - h / 2;
//               } else if (position == DSPopOverArrowPosition.rightBottom) {
//                 left = left! + targetSize!.size.width;
//                 top = top! + targetSize!.size.height - h;
//               }
//
//               update();
//             },
//           ),
//         ),
//       );
//
//       if (useOverlay ?? true) {
//         return GestureDetector(
//           onTap: () {
//             close();
//           },
//           child: Material(
//             color: Colors.transparent,
//             child: Stack(
//               children: [
//                 Positioned(
//                   left: left,
//                   top: top,
//                   child: temp,
//                 )
//               ],
//             ),
//           ),
//         );
//       } else {
//         return Positioned(
//             left: left,
//             top: top,
//             child: Material(
//               color: Colors.transparent,
//               child: Container(
//                 color: Colors.transparent,
//                 child: temp,
//               ),
//             ));
//       }
//     });
//
//     _overlayState!.insert(_overlayEntry!);
//   }
//
//   /// 创建内容项
//   Widget getOptionList() {
//     return Column(
//       children: (options ?? []).asMap().keys.map((index) {
//         return DSView(
//           styles: DSViewStyles(
//               width: 200,
//               height: 45,
//               borderBottomColor: Colors.grey[300],
//               paddingHorizontal: 10,
//               borderBottomWidth: index == ((options ?? []).length - 1) ? 0 : 1,
//               justifyContent: DSViewStylesJustifyContent.center,
//               alignItems: DSViewStylesAlignItems.center,
//               display: DSViewStylesDisplay.flex),
//           children: [
// //            DSCell(
// //              title: options![index].title,
// //              leftIcon: options![index].icon,
// //            )
//             if (options![index].icon != null)
//               DSIcon(
//                 options![index].icon!,
//                 size: 20,
//                 color: Colors.black,
//               ),
//             Expanded(
//                 child: DSTextView(
//               text: options![index].title,
//               styles: DSTextViewStyles(textAlign: DSTextViewTextAlign.center),
//             ))
//           ],
//         );
//       }).toList(),
//     );
//   }
// }
//
// /// 气泡组件
// class BubbleWidget extends StatefulWidget {
//   /// 捕获大小后回调
//   Function(double, double, double)? sizeBack;
//
//   /// 关闭动画执行完毕后回调
//   Function? close;
//
//   /// 箭头位置
//   DSPopOverArrowPosition? position;
//
//   /// 气泡主题
//   DSPopOverColorTheme? colorTheme;
//
//   ///展示组件
//   Widget? child;
//
//   ///样式
//   DSPopOverStyles? styles;
//
//   DSPopOverStyles get _styles => styles ?? DSPopOverStyles();
//
//   /// 构造方法
//   BubbleWidget({
//     Key? key,
//     this.child,
//     this.styles,
//     this.sizeBack,
//     this.position,
//     this.colorTheme,
//     this.close,
//   }) : super(key: key);
//
//   @override
//   State<StatefulWidget> createState() {
//     return _BubbleWidgetState();
//   }
// }
//
// class _BubbleWidgetState extends State<BubbleWidget>
//     with SingleTickerProviderStateMixin {
//   final GlobalKey _key = GlobalKey();
//
//   double width = 0;
//   double height = 0;
//
//   AnimationController? controller;
//   Animation<double>? animation;
//   Animation<double>? curve;
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//
//     controller = AnimationController(
//         duration: const Duration(milliseconds: 300), vsync: this);
//
//     curve = CurvedAnimation(parent: controller!, curve: Curves.ease);
//
//     animation = Tween(begin: 0.0, end: 1.0).animate(curve!)
//       ..addListener(() {
//         setState(() {});
//       });
//
//     controller!.addStatusListener((status) {
//       if (status == AnimationStatus.dismissed) {
//         if (widget.close != null) {
//           widget.close!();
//         }
//       }
//     });
//
//     controller!.forward();
//   }
//
//   void close() {
//     controller!.reverse();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     if (width == 0) {
//       Future.delayed(Duration(microseconds: 10), () {
//         final RenderBox renderBox =
//             _key.currentContext!.findRenderObject() as RenderBox;
//
//         width = renderBox.paintBounds.width;
//
//         height = renderBox.paintBounds.height;
//
//         widget.sizeBack!(
//             width +
//                 widget._styles.activeTheme.radius! * 2 +
//                 widget._styles.activeTheme.padding! * 2,
//             height +
//                 widget._styles.activeTheme.radius! * 2 +
//                 widget._styles.activeTheme.padding! * 2,
//             widget._styles.activeTheme.arrowSize!);
//
//         setState(() {});
//       });
//     }
//
//     Widget child = Container(key: _key, child: widget.child);
//
//     double top = widget._styles.activeTheme.radius! +
//         widget._styles.activeTheme.padding! +
//         ((widget.position == DSPopOverArrowPosition.bottomLeft ||
//                 widget.position == DSPopOverArrowPosition.bottomCenter ||
//                 widget.position == DSPopOverArrowPosition.bottomRight)
//             ? widget._styles.activeTheme.arrowSize!
//             : 0);
//
//     double left = widget._styles.activeTheme.radius! +
//         widget._styles.activeTheme.padding! +
//         ((widget.position == DSPopOverArrowPosition.rightCenter ||
//                 widget.position == DSPopOverArrowPosition.rightBottom ||
//                 widget.position == DSPopOverArrowPosition.rightTop)
//             ? widget._styles.activeTheme.arrowSize!
//             : 0);
//
// //    if ((widget.colorTheme ?? widget._styles.activeTheme.colorTheme) ==
// //        DSPopOverColorTheme.light) {
// //      Color t = widget._styles.activeTheme.color!;
// //    } else {
// //      Color t = const Color(0xff333333);
// //    }
//
//     return AnimatedOpacity(
//       duration: const Duration(microseconds: 200),
//       opacity: animation!.value,
//       child: ScaleTransition(
//         scale: animation!,
//         child: Stack(
//           children: [
//             if (width > 0)
//               Container(
//                 child: CustomPaint(
//                   painter: BubbleCanvas(
//                       width: width,
//                       height: height,
//                       radius: widget._styles.activeTheme.radius,
//                       position: widget.position ??
//                           widget._styles.activeTheme.position,
//                       arrowSize: widget._styles.activeTheme.arrowSize,
//                       color: (widget.colorTheme ??
//                                   widget._styles.activeTheme.colorTheme) ==
//                               DSPopOverColorTheme.light
//                           ? widget._styles.activeTheme.color
//                           : const Color(0xff333333),
//                       borderColor: widget._styles.activeTheme.borderColor,
//                       style: PaintingStyle.fill,
//                       padding: widget._styles.activeTheme.padding),
//                 ),
//               ),
//             if (width > 0 &&
//                 widget._styles.activeTheme.style == PaintingStyle.stroke)
//               Container(
//                 child: CustomPaint(
//                   painter: BubbleCanvas(
//                       width: width,
//                       height: height,
//                       radius: widget._styles.activeTheme.radius,
//                       position: widget.position ??
//                           widget._styles.activeTheme.position,
//                       arrowSize: widget._styles.activeTheme.arrowSize,
//                       color: widget._styles.activeTheme.color,
//                       borderColor: widget._styles.activeTheme.borderColor,
//                       style: PaintingStyle.stroke,
//                       padding: widget._styles.activeTheme.padding),
//                 ),
//               ),
//             if (width > 0)
//               Container(
//                   child: CustomPaint(
//                 painter: BubbleCanvas(
//                     width: width,
//                     height: height,
//                     radius: widget._styles.activeTheme.radius,
//                     position:
//                         widget.position ?? widget._styles.activeTheme.position,
//                     arrowSize: widget._styles.activeTheme.arrowSize,
//                     color: widget._styles.activeTheme.color,
//                     borderColor: const Color(0x50dddddd),
//                     borderWidth: 3,
//                     style: PaintingStyle.stroke,
//                     padding: widget._styles.activeTheme.padding),
//               )),
//             Container(
//               margin: EdgeInsets.only(
//                 top: top,
//                 left: left,
//               ),
//               child: child,
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// /// 气泡画布
// class BubbleCanvas extends CustomPainter {
//   double? width;
//   double? height;
//   double? radius;
//   double? padding;
//   Color? color;
//   Color? borderColor;
//   DSPopOverArrowPosition? position;
//   double? arrowSize;
//   PaintingStyle? style;
//   double? borderWidth;
//
//   ///
//   BubbleCanvas(
//       {this.width,
//       this.height,
//       this.radius,
//       this.padding,
//       this.color,
//       this.borderColor,
//       this.position,
//       this.arrowSize,
//       this.borderWidth,
//       this.style});
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     final Path path = Path();
//     final paint = Paint()
//       ..isAntiAlias = true
//       ..strokeWidth = 0.0
//       ..style = style!
//       ..color = color!
//       ..invertColors = false;
//     if (style == PaintingStyle.stroke) {
//       paint.strokeWidth = borderWidth ?? 1;
//       paint.color = borderColor!;
//     }
//
//     double x = 0;
//     double y = 0;
//     if (position == DSPopOverArrowPosition.topLeft ||
//         position == DSPopOverArrowPosition.topCenter ||
//         position == DSPopOverArrowPosition.topRight) {
//     } else if (position == DSPopOverArrowPosition.bottomLeft ||
//         position == DSPopOverArrowPosition.bottomRight ||
//         position == DSPopOverArrowPosition.bottomCenter) {
//       y += arrowSize!;
//     } else if (position == DSPopOverArrowPosition.leftCenter ||
//         position == DSPopOverArrowPosition.leftBottom ||
//         position == DSPopOverArrowPosition.leftTop) {
//     } else if (position == DSPopOverArrowPosition.rightCenter ||
//         position == DSPopOverArrowPosition.rightBottom ||
//         position == DSPopOverArrowPosition.rightTop) {
//       x += arrowSize!;
//     }
//
//     Offset? start;
//     Offset? top;
//     Offset? end;
//
//     if (position == DSPopOverArrowPosition.topLeft) {
//       start = Offset(radius! + padding!, height! + padding! * 2 + radius! * 2);
//       top = Offset(radius! + padding! + 0.5 * arrowSize!,
//           arrowSize! + height! + padding! * 2 + radius! * 2);
//       end = Offset(radius! + padding! + arrowSize!,
//           height! + padding! * 2 + radius! * 2);
//     } else if (position == DSPopOverArrowPosition.topCenter) {
//       start = Offset(radius! + padding! + width! / 2 - 0.5 * arrowSize!,
//           height! + padding! * 2 + radius! * 2);
//       top = Offset(radius! + padding! + width! / 2,
//           arrowSize! + height! + padding! * 2 + radius! * 2);
//       end = Offset(radius! + padding! + 0.5 * arrowSize! + width! / 2,
//           height! + padding! * 2 + radius! * 2);
//     } else if (position == DSPopOverArrowPosition.topRight) {
//       start = Offset(radius! + padding! + width! - arrowSize!,
//           height! + padding! * 2 + radius! * 2);
//       top = Offset(radius! + padding! + width! - 0.5 * arrowSize!,
//           arrowSize! + height! + padding! * 2 + radius! * 2);
//       end = Offset(
//           radius! + padding! + width!, height! + padding! * 2 + radius! * 2);
//     } else if (position == DSPopOverArrowPosition.bottomLeft) {
//       start = Offset(radius! + padding!, arrowSize!);
//       top = Offset(radius! + padding! + 0.5 * arrowSize!, 0);
//       end = Offset(radius! + padding! + arrowSize!, arrowSize!);
//     } else if (position == DSPopOverArrowPosition.bottomCenter) {
//       start = Offset(
//           radius! + padding! + width! / 2 - 0.5 * arrowSize!, arrowSize!);
//       top = Offset(radius! + padding! + width! / 2, 0);
//       end = Offset(
//           radius! + padding! + 0.5 * arrowSize! + width! / 2, arrowSize!);
//     } else if (position == DSPopOverArrowPosition.bottomRight) {
//       start = Offset(radius! + padding! + width! - arrowSize!, arrowSize!);
//       top = Offset(radius! + padding! + width! - 0.5 * arrowSize!, 0);
//       end = Offset(radius! + padding! + width!, arrowSize!);
//     } else if (position == DSPopOverArrowPosition.leftTop) {
//       start = Offset(width! + radius! * 2 + padding! * 2, padding! + radius!);
//       top = Offset(width! + radius! * 2 + arrowSize! + padding! * 2,
//           padding! + radius! + arrowSize! / 2);
//       end = Offset(
//           width! + radius! * 2 + padding! * 2, padding! + radius! + arrowSize!);
//     } else if (position == DSPopOverArrowPosition.leftCenter) {
//       start = Offset(width! + radius! * 2 + padding! * 2,
//           padding! + radius! + height! / 2 - arrowSize! / 2);
//       top = Offset(width! + radius! * 2 + arrowSize! + padding! * 2,
//           padding! + radius! + height! / 2);
//       end = Offset(width! + radius! * 2 + padding! * 2,
//           padding! + radius! + height! / 2 + arrowSize! / 2);
//     } else if (position == DSPopOverArrowPosition.leftBottom) {
//       start = Offset(width! + radius! * 2 + padding! * 2,
//           padding! + radius! + height! - arrowSize!);
//       top = Offset(width! + radius! * 2 + arrowSize! + padding! * 2,
//           padding! + radius! + height! - arrowSize! / 2);
//       end = Offset(
//           width! + radius! * 2 + padding! * 2, padding! + radius! + height!);
//     } else if (position == DSPopOverArrowPosition.rightTop) {
//       start = Offset(arrowSize!, radius! + padding!);
//       top = Offset(0, radius! + padding! + arrowSize! / 2);
//       end = Offset(arrowSize!, radius! + padding! + arrowSize!);
//     } else if (position == DSPopOverArrowPosition.rightCenter) {
//       start =
//           Offset(arrowSize!, radius! + padding! + height! / 2 - arrowSize! / 2);
//       top = Offset(0, radius! + padding! + height! / 2);
//       end =
//           Offset(arrowSize!, radius! + padding! + arrowSize! / 2 + height! / 2);
//     } else if (position == DSPopOverArrowPosition.rightBottom) {
//       start = Offset(arrowSize!, radius! + padding! + height! - arrowSize!);
//       top = Offset(0, radius! + padding! + height! - arrowSize! / 2);
//       end = Offset(arrowSize!, radius! + padding! + height!);
//     }
//
//     path.arcTo(
//         Rect.fromCircle(
//             center: Offset(x + radius!, y + radius!), radius: radius!),
//         pi,
//         pi * 0.5,
//         false);
//
//     path.lineTo(x + radius!, y);
//
//     if (position == DSPopOverArrowPosition.bottomLeft ||
//         position == DSPopOverArrowPosition.bottomRight ||
//         position == DSPopOverArrowPosition.bottomCenter) {
//       path.lineTo(start!.dx, start.dy);
//
//       path.lineTo(top!.dx, top.dy);
//
//       path.lineTo(end!.dx, end.dy);
//     }
//
//     path.lineTo(x + radius! + width! + padding! * 2, y);
//
//     path.arcTo(
//         Rect.fromCircle(
//             center: Offset(x + padding! * 2 + width! + radius!, y + radius!),
//             radius: radius!),
//         pi * 1.5,
//         pi * 0.5,
//         false);
//
//     if (position == DSPopOverArrowPosition.leftTop ||
//         position == DSPopOverArrowPosition.leftCenter ||
//         position == DSPopOverArrowPosition.leftBottom) {
//       path.lineTo(start!.dx, start.dy);
//
//       path.lineTo(top!.dx, top.dy);
//
//       path.lineTo(end!.dx, end.dy);
//     }
//
//     path.lineTo(x + width! + radius! * 2 + padding! * 2, y + radius!);
//
//     path.lineTo(x + width! + radius! * 2 + padding! * 2,
//         y + height! + radius! + padding! * 2);
//
//     path.arcTo(
//         Rect.fromCircle(
//             center: Offset(x + width! + radius! + padding! * 2,
//                 y + height! + radius! + padding! * 2),
//             radius: radius!),
//         0,
//         pi * 0.5,
//         false);
//
//     if (position == DSPopOverArrowPosition.topLeft ||
//         position == DSPopOverArrowPosition.topCenter ||
//         position == DSPopOverArrowPosition.topRight) {
//       path.lineTo(start!.dx, start.dy);
//
//       path.lineTo(top!.dx, top.dy);
//
//       path.lineTo(end!.dx, end.dy);
//     }
//
//     path.lineTo(x + width! + radius! + padding! * 2,
//         y + height! + radius! * 2 + padding! * 2);
//
//     path.lineTo(x + radius!, y + height! + radius! * 2 + padding! * 2);
//
//     path.arcTo(
//         Rect.fromCircle(
//             center: Offset(x + radius!, y + height! + radius! + padding! * 2),
//             radius: radius!),
//         pi * 0.5,
//         pi * 0.5,
//         false);
//
//     if (position == DSPopOverArrowPosition.rightCenter ||
//         position == DSPopOverArrowPosition.rightBottom ||
//         position == DSPopOverArrowPosition.rightTop) {
//       path.lineTo(start!.dx, start.dy);
//
//       path.lineTo(top!.dx, top.dy);
//
//       path.lineTo(end!.dx, end.dy);
//     }
//
//     path.lineTo(x, y + height! + radius! + padding! * 2);
//
//     path.lineTo(x, y + radius!);
//
//     path.close();
//
//     canvas.drawPath(path, paint);
//   }
//
//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) {
//     return true;
//   }
// }
