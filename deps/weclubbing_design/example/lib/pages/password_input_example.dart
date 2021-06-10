// import 'package:flutter/material.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
//
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
//
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// /// 样式
// mixin PasswordInputExampleStyles {
//   ///
//   DSViewStyles get containerStyles => DSViewStyles(
//         width: double.infinity,
//         flexDirection: DSViewStylesFlexDirection.column,
//       );
// }
//
// ///
// @GetXRouteGetPage(
//     name: DesignWidgetExamplePageKeys.designWidgetPasswordInputExample)
// class PasswordInputExample extends StatefulWidget {
//   @override
//   _PasswordInputExampleState createState() => _PasswordInputExampleState();
// }
//
// ///
// class _PasswordInputExampleState extends State<PasswordInputExample>
//     with PasswordInputExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'PasswordInput 密码输入框',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: SingleChildScrollView(
//         child: DSView(
//           styles: super.containerStyles,
//           children: const [
//             DSCellGroup(
//               title: '基础用法',
//               children: [],
//             ),
//             DSPasswordInput(),
//             DSCellGroup(
//               title: '无间隔',
//               children: [],
//             ),
//             DSPasswordInput(
//               gutter: 0,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
