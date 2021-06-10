// import 'package:flutter/material.dart';
// import 'package:weclubbing/commons/get_x/get_x.dart';
//
//
//
// /// 搜索
// class DSNavBar extends StatelessWidget implements PreferredSizeWidget {
//   /// 构造
//   const DSNavBar({
//     Key? key,
//     this.title = "",
//     this.titleWidget,
//     this.leftText = "",
//     this.leftWidget,
//     this.rightText = "",
//     this.rightWidget,
//     this.leftArrow = false,
//     this.border = true,
//     this.safeAreaInsetTop = false,
//     this.onPressLeft,
//     this.onPressRight,
//     this.theme,
//     this.styles,
//   }) : super(key: key);
//
//   /// 标题
//   final String title;
//
//   /// 标题组件
//   final Widget? titleWidget;
//
//   /// 左侧文案
//   final String leftText;
//
//   /// 左侧组件
//   final Widget? leftWidget;
//
//   /// 右侧文案
//   final String rightText;
//
//   /// 右侧组件
//   final Widget? rightWidget;
//
//   /// 是否显示左侧箭头
//   final bool leftArrow;
//
//   /// 是否显示下边框
//   final bool border;
//
//   /// 是否开启顶部安全区适配
//   final bool safeAreaInsetTop;
//
//   /// 点击左侧按钮时触发
//   final VoidCallback? onPressLeft;
//
//   /// 点击右侧按钮时触发
//   final VoidCallback? onPressRight;
//
//   /// 自定义主题
//   final DSNavBarTheme? theme;
//
//   /// 自定义样式
//   final DSNavBarStyles? styles;
//
//   /// 当前组件样式(Null Safety)
//   DSNavBarStyles get _styles => styles ?? DSNavBarStyles(theme: theme);
//
//   /// leading
//   bool get hasLeading => leftArrow || leftText != "" || leftWidget != null;
//
//   @override
//   Size get preferredSize => Size.fromHeight(
//         _styles.activeTheme.navBarHeight,
//       );
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(
//       () => AppBar(
//         // centerTitle: true,   //标题居中
//         key: key,
//         toolbarHeight: _styles.activeTheme.navBarHeight,
//         leadingWidth: _styles.activeTheme.navBarLeftWidth,
//         leading: renderLeft(context),
//         automaticallyImplyLeading: false,
//         title: renderTitle(),
//         actions: renderRight(),
//         primary: safeAreaInsetTop,
//         elevation: 0.0,
//         backgroundColor: _styles.activeTheme.navBarBackgroundColor,
//       ),
//     );
//   }
//
//   /// 左侧按钮
//   Widget? renderLeft(BuildContext context) {
//     if (!hasLeading) {
//       return null;
//     }
//     final ModalRoute<dynamic>? parentRoute = ModalRoute.of(context);
//     final bool canPop = parentRoute?.canPop ?? false;
//     return DSRow(
//       styles: _styles.getLeftContainerStyles(),
//       children: [
//         DSTouchable(
//           styles: _styles.getLeftContentStyles(),
//           onPress: canPop
//               ? onPressLeft ??
//                   () {
//                     Navigator.maybePop(context);
//                   }
//               : null,
//           children: [
//             if (leftArrow)
//               DSIcon(
//                 DSIcons.arrowLeft,
//                 size: _styles.activeTheme.navBarArrowSize,
//                 color: _styles.activeTheme.navBarIconColor,
//                 styles: _styles.getArrowStyles(),
//               ),
//             if (leftWidget != null)
//               leftWidget!
//             else if (leftText != "")
//               DSTextView(
//                 text: leftText,
//                 styles: _styles.getLeftTextStyles(),
//               ),
//           ],
//         ),
//       ],
//     );
//   }
//
//   /// 标题
//   Widget? renderTitle() {
//     return title != ""
//         ? DSTextView(
//             text: title,
//             styles: _styles.getTitleTextStyles(),
//           )
//         : null;
//   }
//
//   /// 右侧按钮
//   List<Widget> renderRight() {
//     return [
//       DSRow(
//         styles: _styles.getRightContainerStyles(
//           width: _styles.activeTheme.navBarRightWidth,
//         ),
//         children: [
//           if (rightWidget != null || rightText != "")
//             DSTouchable(
//               styles: _styles.getRightContentStyles(),
//               onPress: onPressRight,
//               children: [
//                 if (rightWidget != null)
//                   rightWidget!
//                 else if (rightText != "")
//                   DSTextView(
//                     text: rightText,
//                     styles: _styles.getRightTextStyles(),
//                   )
//               ],
//             ),
//         ],
//       ),
//     ];
//   }
// }
