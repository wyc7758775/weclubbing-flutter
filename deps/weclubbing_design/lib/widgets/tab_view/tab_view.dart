// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:weclubbing_design/weclubbing_design.dart';
// import 'package:weclubbing_design/widgets/tab_view/tab_bar_bubble_indicator.dart';
// import 'package:weclubbing_design/widgets/tab_view/tab_bar_line_indicator.dart';
// import 'package:weclubbing_design/widgets/tab_view/tab_view_theme.dart';
//
// /// 标签页
// class DSTabView extends StatefulWidget {
//   /// 控制器
//   TabController? controller;
//
//   /// 指示器颜色
//   Color? indicatorColor;
//
//   /// 指示器宽度
//   double? indicatorWidth;
//
//   /// 指示器高度
//   double? indicatorHeight;
//
//   /// 是否允许滚动
//   final bool scroll;
//
//   /// 是否显示为气泡
//   final bool? bubble;
//
//   /// 右侧组件
//   final Icon? rightIcon;
//
//   /// 右侧文本
//   String? rightText;
//
//   /// 右侧文本
//   final Color? rightColor;
//
//   /// 右侧箭头
//   final bool? enableRightArrows;
//
//   /// 指示器布局
//   final TabBarIndicatorSize indicatorSize;
//
//   /// 气泡圆角
//   final double? indicatorBubbleRadius;
//
//   /// 点击
//   final ValueChanged<int>? onPress;
//
//   /// 点击右侧图标
//   final VoidCallback? rightOnPress;
//
//   /// 子集
//   final List<Widget>? children;
//
//   /// 更多列表
//   final List<String>? moreList;
//
//   ///内容
//   final List<Widget>? content;
//
//   // ///主题
//   // final DSTabViewTheme? theme;
//
//   ///构造
//   DSTabView({
//     Key? key,
//     this.controller,
//     this.indicatorColor,
//     this.indicatorWidth,
//     this.indicatorHeight,
//     this.onPress,
//     this.indicatorBubbleRadius,
//     required this.children,
//     TabBarIndicatorSize? indicatorSize,
//     this.scroll = false,
//     this.bubble = false,
//     this.rightIcon,
//     this.rightText,
//     this.rightColor,
//     this.enableRightArrows = false,
//     this.rightOnPress,
//     this.moreList,
//     this.content,
//     // this.theme,
//   })  : indicatorSize = indicatorSize ?? TabBarIndicatorSize.label,
//         super(key: key);
//
//   @override
//   _DSTabView createState() => _DSTabView();
// }
//
// var _tabs = const [
//   DSButton(text: '蔡徐坤'),
//   DSButton(text: '徐坤'),
//   DSButton(text: '蔡徐坤'),
//   DSButton(text: '坤'),
//   DSButton(text: '徐坤'),
//   DSButton(text: '蔡徐坤'),
//   DSButton(text: '蔡徐坤'),
//   DSButton(text: '徐坤'),
//   DSButton(text: '蔡徐坤'),
//   DSButton(text: '蔡徐坤'),
//   DSButton(text: '徐坤'),
//   DSButton(text: '蔡徐坤'),
//   DSButton(text: '蔡徐坤'),
//   DSButton(text: '徐坤'),
//   DSButton(text: '蔡徐坤'),
//   DSButton(text: '蔡徐坤'),
//   DSButton(text: '徐坤'),
//   DSButton(text: '蔡徐坤'),
// ];
//
// class _DSTabView extends State<DSTabView> {
//   double containerWidth = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     final tabViewTheme = DSTabViewTheme.of(context);
//     if (widget.content != null) {
//       // assert(widget.content?.length == widget.children?.length);
//       return Column(
//         children: [
//           TabBar(
//             tabs: widget.children!,
//             isScrollable: true,
//             indicatorSize: widget.indicatorSize,
//             indicatorColor:
//                 widget.indicatorColor ?? tabViewTheme.indicatorColor,
//             controller: widget.controller,
//             onTap: widget.onPress,
//           ),
//           // ignore: sized_box_for_whitespace
//           Container(
//             height: 200,
//             child: TabBarView(
//               controller: widget.controller,
//               children: widget.content!,
//             ),
//           ),
//         ],
//       );
//     } else {
//       if (widget.bubble!) {
//         return TabBar(
//           tabs: widget.children!,
//           controller: widget.controller,
//           indicator: getIndicator(context),
//         );
//       }
//       if (widget.enableRightArrows!) {
//         return Column(
//           children: [
//             Row(
//               children: [
//                 Expanded(
//                   child: TabBar(
//                     tabs: widget.children!,
//                     isScrollable: true,
//                     indicatorSize: widget.indicatorSize,
//                     indicatorColor:
//                         widget.indicatorColor ?? tabViewTheme.indicatorColor,
//                     controller: widget.controller,
//                     onTap: widget.onPress,
//                   ),
//                 ),
//                 Container(
//                   color: Colors.white,
//                   child: DSTouchable(
//                     onPress: () {
//                       setState(() {
//                         containerWidth == 0
//                             ? containerWidth = 200
//                             : containerWidth = 0;
//                       });
//                     },
//                     child: Icon(
//                       Icons.keyboard_arrow_down,
//                       size: tabViewTheme.itemSize,
//                       color: tabViewTheme.itemColor,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             Container(
//               color: Colors.white54,
//               width: MediaQuery.of(context).size.width,
//               height: containerWidth,
//               child: Wrap(
//                 spacing: 10,
//                 children: containerWidth == 200 ? _tabs : [],
//               ),
//             ),
//           ],
//         );
//       }
//       if (widget.rightIcon != null || widget.rightText != null) {
//         return Row(
//           children: [
//             Expanded(
//               child: TabBar(
//                 tabs: widget.children!,
//                 isScrollable: true,
//                 indicatorSize: widget.indicatorSize,
//                 indicatorColor:
//                     widget.indicatorColor ?? tabViewTheme.indicatorColor,
//                 controller: widget.controller,
//                 onTap: widget.onPress,
//               ),
//             ),
//             Container(
//               color: widget.rightColor ?? Colors.white,
//               child: DSTouchable(
//                 onPress: widget.rightOnPress,
//                 child: Row(
//                   children: <Widget>[
//                     widget.rightIcon ??
//                         Icon(
//                           Icons.view_list,
//                           size: tabViewTheme.textFontSize,
//                           color: tabViewTheme.rightColor,
//                         ),
//                     Container(
//                       width: 5,
//                     ),
//                     if (widget.rightText == null)
//                       Text(
//                         '更多',
//                         style: TextStyle(
//                             color: tabViewTheme.rightColor,
//                             fontSize: tabViewTheme.textFontSize),
//                       )
//                     else
//                       Text(
//                         widget.rightText!,
//                         style: TextStyle(
//                             color: tabViewTheme.rightColor,
//                             fontSize: tabViewTheme.textFontSize),
//                       ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         );
//       } else {
//         return TabBar(
//           tabs: widget.children!,
//           isScrollable: widget.scroll,
//           indicatorSize: widget.indicatorSize,
//           indicatorColor: widget.indicatorColor ?? tabViewTheme.indicatorColor,
//           controller: widget.controller,
//           onTap: widget.onPress,
//         );
//       }
//     }
//   }
//
//   Decoration getIndicator(BuildContext context) {
//     final tabViewTheme = DSTabViewTheme.of(context);
//     if (widget.bubble!) {
//       return DSTabBarBubbleTabIndicator(
//         indicatorWidth: widget.indicatorWidth,
//         indicatorHeight: widget.indicatorHeight ?? tabViewTheme.indicatorHeight,
//         indicatorColor: widget.indicatorColor ?? tabViewTheme.indicatorColor,
//         indicatorRadius:
//             widget.indicatorBubbleRadius ?? tabViewTheme.indicatorHeight! / 2,
//       );
//     } else {
//       return DSTabBarLineIndicator(
//         indicatorWidth: widget.indicatorWidth,
//         indicatorHeight:
//             widget.indicatorHeight ?? tabViewTheme.indicatorHeight!,
//         indicatorColor: widget.indicatorColor ?? tabViewTheme.indicatorColor!,
//       );
//     }
//   }
//
//   // Decoration? get _indicator => widget.bubble!
//   //     ? DSTabBarBubbleTabIndicator(
//   //         indicatorWidth: widget.indicatorWidth,
//   //         indicatorHeight: widget.indicatorHeight ?? 50,
//   //         indicatorColor:
//   //             widget.indicatorColor ?? Theme.of(context).accentColor,
//   //         indicatorRadius: widget.indicatorBubbleRadius ?? 25,
//   //       )
//   //     : DSTabBarLineIndicator(
//   //         indicatorWidth: widget.indicatorWidth,
//   //         indicatorHeight: widget.indicatorHeight ?? 50,
//   //         indicatorColor:
//   //             widget.indicatorColor ?? Theme.of(context).accentColor,
//   //       );
// }
