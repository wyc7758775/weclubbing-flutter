// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
//
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
//
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// /// 样式
// mixin SwitchExampleStyles {
//   ///
//   DSViewStyles get containerStyles => DSViewStyles(
//         width: double.infinity,
//         flexDirection: DSViewStylesFlexDirection.column,
//         backgroundColor: Colors.white,
//       );
// }
//
// ///
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetSwitchExample)
// class SwitchExample extends StatefulWidget {
//   @override
//   _SwitchExampleState createState() => _SwitchExampleState();
// }
//
// ///
// class _SwitchExampleState extends State<SwitchExample>
//     with SwitchExampleStyles {
//   bool _switchValue = true;
//
//   @override
//   void initState() {
//     super.initState();
//   }
//
//   @override
//   void dispose() {
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'Switch 开关',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: SingleChildScrollView(
//         child: DSView(
//           styles: super.containerStyles,
//           children: renderExample(),
//         ),
//       ),
//     );
//   }
//
//   ///
//   List<Widget> renderExample() {
//     return [
//       const DSCellGroup(
//         border: false,
//         title: '基础用法',
//         children: [],
//       ),
//       DSSwitch(
//         value: _switchValue,
//         onChange: handleChange,
//       ),
//       const DSCellGroup(
//         border: false,
//         title: '禁用状态',
//         children: [],
//       ),
//       DSSwitch(
//         disabled: true,
//         value: _switchValue,
//         onChange: handleChange,
//       ),
//       const DSCellGroup(
//         border: false,
//         title: '加载状态',
//         children: [],
//       ),
//       DSSwitch(
//         loading: true,
//         value: _switchValue,
//         onChange: handleChange,
//       ),
//       const DSCellGroup(
//         border: false,
//         title: '自定义大小',
//         children: [],
//       ),
//       DSSwitch(
//         size: 24.0,
//         value: _switchValue,
//         onChange: handleChange,
//       ),
//       const DSCellGroup(
//         border: false,
//         title: '自定义颜色',
//         children: [],
//       ),
//       DSSwitch(
//         inactiveColor: Colors.red,
//         activeColor: Colors.green,
//         value: _switchValue,
//         onChange: handleChange,
//       ),
//       // const DSCellGroup(
//       //   border: false,
//       //   title: '异步控制',
//       //   children: [],
//       // ),
//       // DSSwitch(
//       //   value: _switchValue,
//       //   onChange: handleChange,
//       // ),
//       DSCellGroup(
//         border: false,
//         title: '搭配单元格使用',
//         children: [
//           DSCell(
//             title: "标题",
//             rightIconWidget: DSSwitch(
//               value: _switchValue,
//               onChange: handleChange,
//             ),
//           )
//         ],
//       ),
//     ];
//   }
//
//   void handleChange({required bool value}) {
//     setState(() {
//       _switchValue = value;
//     });
//   }
// }
