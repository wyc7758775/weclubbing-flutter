// import 'package:flutter/material.dart';
//
//
//
// /// 徽标
// class DSBadge extends StatefulWidget {
//   /// 构造
//   const DSBadge({
//     Key? key,
//     this.position = DSBadgePosition.topRight,
//     this.distance = DSBadgeDistance.center,
//     this.count,
//     this.content,
//     this.contentWidget,
//     this.color,
//     this.dot = false,
//     this.maxCount,
//     this.child,
//     this.theme,
//     this.styles,
//   })  : assert(
//             dot || contentWidget != null || content != null || count != null),
//         super(key: key);
//
//   /// 位置方向
//   final DSBadgePosition position;
//
//   /// 位置间距
//   final DSBadgeDistance distance;
//
//   /// 徽标数值内容
//   final int? count;
//
//   /// 徽标字符内容
//   final String? content;
//
//   /// 徽标内容组件
//   final Widget? contentWidget;
//
//   /// 徽标背景颜色
//   final Color? color;
//
//   /// 是否展示为小红点
//   final bool dot;
//
//   /// count 最大值，超过最大值会显示 {max}+
//   final int? maxCount;
//
//   /// 自定义主题
//   final DSBadgeTheme? theme;
//
//   /// 自定义样式
//   final DSBadgeStyles? styles;
//
//   /// 子项
//   final Widget? child;
//
//   /// 当前组件样式(Null Safety)
//   DSBadgeStyles get _styles => styles ?? DSBadgeStyles(theme: theme);
//
//   /// 是否包含子项
//   bool get hasChild => child != null;
//
//   /// 是否包含徽标内容
//   bool get hasContentText {
//     return content != null || count != null;
//   }
//
//   /// 徽标内容
//   String get contentText {
//     if (content != null) {
//       return content!;
//     } else {
//       return "${maxCount == null ? count! : (count! <= maxCount! ? count : "$maxCount+")}";
//     }
//   }
//
//   @override
//   _DSBadge createState() => _DSBadge();
// }
//
// class _DSBadge extends State<DSBadge> {
//   /// key
//   final GlobalKey _badgeKey = GlobalKey();
//
//   /// 宽
//   double _badgeWidth = 0;
//
//   /// 高
//   double _badgeHeight = 0;
//
//   @override
//   void initState() {
//     if (widget.hasChild) {
//       WidgetsBinding.instance!.addPostFrameCallback(_onLayoutDone);
//     }
//     super.initState();
//   }
//
//   @override
//   void didUpdateWidget(DSBadge oldWidget) {
//     _onLayoutDone(Duration.zero);
//     super.didUpdateWidget(oldWidget);
//   }
//
//   void _onLayoutDone(Duration timeStamp) {
//     final badge = _badgeKey.currentContext!.findRenderObject()!.paintBounds;
//     final double badgeWidth = badge.size.width;
//     final double badgeHeight = badge.size.height;
//     if (badgeWidth != _badgeWidth || badgeHeight != _badgeHeight) {
//       setState(() {
//         _badgeWidth = badgeWidth;
//         _badgeHeight = badgeHeight;
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final styles = widget._styles.getContainerStyles(
//       hasChild: widget.hasChild,
//       position: widget.position,
//     );
//     return DSView(
//       styles: styles,
//       children: [
//         if (widget.hasChild) widget.child!,
//         if (widget.dot) renderDot() else renderContent(),
//       ],
//     );
//   }
//
//   /// 徽标红点
//   Widget renderDot() {
//     return DSView(
//       key: _badgeKey,
//       styles: _contentStyles,
//     );
//   }
//
//   /// 徽标内容
//   Widget renderContent() {
//     return DSView(
//       key: _badgeKey,
//       styles: _contentStyles,
//       children: [
//         if (widget.contentWidget != null)
//           widget.contentWidget!
//         else if (widget.hasContentText)
//           DSTextView(
//             type: DSTextViewType.t7,
//             text: widget.contentText,
//             styles: widget._styles.getTextStyles(),
//           ),
//       ],
//     );
//   }
//
//   /// 内容样式
//   DSViewStyles get _contentStyles {
//     final styles = widget.dot
//         ? widget._styles.getDotStyles(
//             hasChild: widget.hasChild,
//             color: widget.color,
//             top: positionTop,
//             bottom: positionBottom,
//             left: positionLeft,
//             right: positionRight,
//           )
//         : widget._styles.getContentStyles(
//             hasChild: widget.hasChild,
//             color: widget.color,
//             top: positionTop,
//             bottom: positionBottom,
//             left: positionLeft,
//             right: positionRight,
//           );
//     return styles;
//   }
//
//   double? get positionTop {
//     if (widget.position == DSBadgePosition.topLeft ||
//         widget.position == DSBadgePosition.topRight) {
//       return -_badgeHeight / distanceFactor;
//     }
//     return null;
//   }
//
//   double? get positionBottom {
//     if (widget.position == DSBadgePosition.bottomLeft ||
//         widget.position == DSBadgePosition.bottomRight) {
//       return -_badgeHeight / distanceFactor;
//     }
//     return null;
//   }
//
//   double? get positionLeft {
//     if (widget.position == DSBadgePosition.topLeft ||
//         widget.position == DSBadgePosition.bottomLeft) {
//       return -_badgeWidth / distanceFactor;
//     }
//     return null;
//   }
//
//   double? get positionRight {
//     if (widget.position == DSBadgePosition.topRight ||
//         widget.position == DSBadgePosition.bottomRight) {
//       return -_badgeWidth / distanceFactor;
//     }
//     return null;
//   }
//
//   double get distanceFactor {
//     if (widget.distance == DSBadgeDistance.absolute) {
//       return 1;
//     }
//     return 2;
//   }
// }
