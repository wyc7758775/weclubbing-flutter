// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
// import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_menu.dart';
// import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_menu_controller.dart';
// import 'package:weclubbing/design_widgets/pop_over/pop_over.dart';
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// @GetXRouteGetPage(
//     name: DesignWidgetExamplePageKeys.designWidgetDropdownMenuExample2)
//
// ///dropdownMenu 下拉菜单示例
// class DropdownMenuExample2 extends GetView<dynamic> {
//   DSDropdownMenuController dsDropdownMenuController =
//       DSDropdownMenuController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'dropdown_menu 下拉框组合',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: DSDropdownMenu(
//         controller: dsDropdownMenuController,
//         itemList: [
//           DSDropdownMenuItem(
//             optionClick: (index) {
//               print(index);
//               dsDropdownMenuController.hide();
//             },
//             title: "哈哈",
//             options: ["哈哈", "嘻嘻", "呵呵"],
//           ),
//           DSDropdownMenuItem(
//             title: "嘻嘻",
//             options: ["哈哈", "嘻嘻", "呵呵", "嘻嘻", "呵呵"],
//           ),
//           DSDropdownMenuItem(
//               optionClick: (index) {},
//               title: "呵呵",
//               options: ["哈哈", "嘻嘻", "呵呵"],
//               menu: Container(
//                 width: MediaQuery.of(context).size.width,
//                 color: Colors.blue,
//                 height: 165,
//                 child: Column(
//                   children: [
//                     Container(
//                       child: Column(
//                         children: [
//                           Container(
//                             height: 50,
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Text("aaa"),
//                                 Switch(value: true, onChanged: (check) {})
//                               ],
//                             ),
//                           ),
//                           Container(
//                             height: 50,
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Text("bbb"),
//                                 Switch(value: false, onChanged: (check) {})
//                               ],
//                             ),
//                           ),
//                           Container(
//                             height: 40,
//                             margin: EdgeInsets.only(left: 20, right: 20),
//                             color: Colors.red,
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Text("aaa"),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     )
//                   ],
//                 ),
//               ))
//         ],
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               Container(
//                   width: MediaQuery.of(context).size.width,
//                   height: 200,
//                   color: Colors.red),
//               Container(
//                   width: MediaQuery.of(context).size.width,
//                   height: 200,
//                   color: Colors.orange),
//               Container(
//                   width: MediaQuery.of(context).size.width,
//                   height: 200,
//                   color: Colors.green),
//               Container(
//                   width: MediaQuery.of(context).size.width,
//                   height: 200,
//                   color: Colors.grey),
//               Container(
//                   width: MediaQuery.of(context).size.width,
//                   height: 200,
//                   color: Colors.blue),
//               Container(
//                   width: MediaQuery.of(context).size.width,
//                   height: 200,
//                   color: Colors.black),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
