// import 'dart:ui';
//
// import 'package:flutter/material.dart';
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
// import 'package:get/get.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// ///Radio示例样式
// mixin CalendarExampleStyles {
//   /// 标题容器样式
//   DSViewStyles get titleContainerStyle => DSViewStyles(
//         height: 50,
//         flexDirection: DSViewStylesFlexDirection.row,
//         alignItems: DSViewStylesAlignItems.center,
//       );
//
//   ///
//   DSViewStyles get rowContainerStyles => DSViewStyles(
//       height: 60,
//       borderBottomWidth: 0.5,
//       alignItems: DSViewStylesAlignItems.center,
//       justifyContent: DSViewStylesJustifyContent.spaceBetween,
//       borderBottomColor: Colors.grey[300]);
//
//   /// 标题文字样式
//   DSTextViewStyles get titleStyle => DSTextViewStyles(color: Color(0xff999999));
// }
//
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetCalendarExample)
// class CalendarExample extends StatefulWidget {
//   @override
//   _CalendarExampleState createState() => _CalendarExampleState();
// }
//
// class _CalendarExampleState extends State<CalendarExample>
//     with CalendarExampleStyles {
//   String value1 = "";
//   String value2 = "";
//   String value3 = "";
//   String value4 = "";
//   String value5 = "";
//   String value6 = "";
//   String value7 = "";
//   String value8 = "";
//   String value9 = "";
//   String value10 = "";
//   String value11 = "";
//   String value12 = "";
//
//   List<DateTime> valueList1 = [];
//   List<DateTime> valueList2 = [];
//   List<DateTime> valueList3 = [];
//   List<DateTime> valueList4 = [];
//   List<DateTime> valueList5 = [];
//   List<DateTime> valueList6 = [];
//   List<DateTime> valueList7 = [];
//   List<DateTime> valueList8 = [];
//   List<DateTime> valueList9 = [];
//   List<DateTime> valueList10 = [];
//   List<DateTime> valueList11 = [];
//   List<DateTime> valueList12 = [];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'Calendar 日历',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.only(left: 20, right: 20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "基础用法",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             InkWell(
//               onTap: () {
//                 _click(0);
//               },
//               child: Container(
//                 height: 100,
//                 color: Colors.red,
//               ),
//             ),
//             DSCell(
//               title: '选择单个日期',
//               value: value1,
//               arrowDirection: CellArrowDirection.right,
//               onPress: () {
//                 _click(0);
//               },
//             ),
//             DSCell(
//               title: '选择多个日期',
//               value: value2,
//               arrowDirection: CellArrowDirection.right,
//               onPress: () {
//                 _click(1);
//               },
//             ),
//             DSCell(
//               title: '选择日期区间',
//               value: value3,
//               arrowDirection: CellArrowDirection.right,
//               onPress: () {
//                 _click(2);
//               },
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "快捷选择",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             DSCell(
//               title: '选择单个日期',
//               value: value4,
//               arrowDirection: CellArrowDirection.right,
//               onPress: () {
//                 _click(3);
//               },
//             ),
//             DSCell(
//               title: '选择日期区间',
//               value: value5,
//               arrowDirection: CellArrowDirection.right,
//               onPress: () {
//                 _click(4);
//               },
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "自定义日历",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             DSCell(
//               title: '自定义颜色',
//               value: value6,
//               arrowDirection: CellArrowDirection.right,
//               onPress: () {
//                 _click(5);
//               },
//             ),
//             DSCell(
//               title: '自定义日期范围',
//               value: value7,
//               arrowDirection: CellArrowDirection.right,
//               onPress: () {
//                 _click(6);
//               },
//             ),
//             DSCell(
//               title: '自定义按钮文字',
//               value: value8,
//               arrowDirection: CellArrowDirection.right,
//               onPress: () {
//                 _click(7);
//               },
//             ),
//             DSCell(
//               title: '自定义日期文案',
//               value: value9,
//               arrowDirection: CellArrowDirection.right,
//               onPress: () {
//                 _click(8);
//               },
//             ),
//             DSCell(
//               title: '自定义弹出位置',
//               value: value10,
//               arrowDirection: CellArrowDirection.right,
//               onPress: () {
//                 _click(9);
//               },
//             ),
//             DSCell(
//               title: '日期区间最大范围',
//               value: value11,
//               arrowDirection: CellArrowDirection.right,
//               onPress: () {
//                 _click(10);
//               },
//             ),
//             DSCell(
//               title: '自定义周起始日',
//               value: value12,
//               arrowDirection: CellArrowDirection.right,
//               onPress: () {
//                 _click(11);
//               },
//             ),
//             DSCell(
//               title: '横向展示',
//               value: value12,
//               arrowDirection: CellArrowDirection.right,
//               onPress: () {
//                 _click(12);
//               },
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "平铺展示",
//                   styles: super.titleStyle,
//                 ),
//               ],
//             ),
//             DSRow(
//               styles: DSViewStyles(
//                 height: 500,
//                 borderRadius: 10,
//                 backgroundColor: Colors.white,
//                 flexDirection: DSViewStylesFlexDirection.column,
//                 alignItems: DSViewStylesAlignItems.center,
//                 paddingTop: 15,
//               ),
//               children: [
//                 DSTextView(
//                   text: "日历",
//                   styles: DSTextViewStyles(fontSize: 25),
//                 ),
//                 Expanded(
//                   child: DSCalendar(
//                     isVertical: true,
//                     firstDayOfWeek: 3,
//                     maxValueNum: 3,
//                     type: DSCalendarType.range,
// //                startTime: DateTime(2021,8),
// //                valueList:[DateTime(2021,5,1) ,DateTime(2021,5,5),],
//                   ),
//                 ),
//               ],
//             )
//           ],
//         ),
//       ),
//     );
//   }
//
//   void _click(int tag) {
//     Widget? content;
//     DSPopupPosition position = DSPopupPosition.bottom;
//     switch (tag) {
//       case 0:
//         content = DSCalendar(
//           valueList: valueList1,
//         );
//         break;
//       case 1:
//         content = DSCalendar(
//           type: DSCalendarType.multiple,
//           valueList: valueList2,
// //                startTime: DateTime(2021,8),
// //                valueList:[DateTime(2021,5,1) ,DateTime(2021,5,5),],
//         );
//         break;
//       case 2:
//         content = DSCalendar(
//           type: DSCalendarType.range,
//           valueList: valueList3,
//         );
//         break;
//       case 3:
//         content = DSCalendar(
//           valueList: valueList4,
//         );
//         break;
//       case 4:
//         content = DSCalendar(
//           type: DSCalendarType.range,
//           valueList: valueList5,
//         );
//         break;
//       case 5:
//         content = DSCalendar(
//           type: DSCalendarType.range,
//           valueList: valueList6,
//           styles: DSCalendarStyles(
//               theme: DSCalendarTheme(
//             dayFontColor: Colors.black,
//             dayFontSize: 16,
//             titleFontColor: Colors.blue,
//             titleFontSize: 18,
//             selectColor: Colors.blue,
//             markFontColor: Colors.blue[100],
//             markFontSize: 150,
//             weekBarFontColor: Colors.blue,
//             weekBarFontSize: 16,
//             titleHeight: 50,
//           )),
//         );
//         break;
//       case 6:
//         content = DSCalendar(
//           startTime: DateTime(2021, 1),
//           endTime: DateTime(2021, 11),
//           type: DSCalendarType.range,
//           valueList: valueList7,
//         );
//         break;
//       case 7:
//         content = DSCalendar(
//           type: DSCalendarType.range,
//           valueList: valueList8,
//         );
//         break;
//       case 8:
//         content = DSCalendar(
//           type: DSCalendarType.range,
//           startStr: "入店",
//           endStr: "退房",
//           valueList: valueList9,
//         );
//         break;
//       case 9:
//         DSPopup.show(
//             position: DSPopupPosition.right,
//             child: DSView(
//               styles: DSViewStyles(
//                 flex: 1,
//                 width: MediaQuery.of(context).size.width * 0.6,
//                 paddingTop: MediaQueryData.fromWindow(window).padding.top,
//                 flexDirection: DSViewStylesFlexDirection.column,
//               ),
//               children: [
//                 DSView(
//                   styles: DSViewStyles(
//                       height: 50,
//                       alignItems: DSViewStylesAlignItems.center,
//                       justifyContent: DSViewStylesJustifyContent.spaceBetween),
//                   children: [
//                     Opacity(
//                       opacity: 0,
//                       child: DSView(
//                         styles: DSViewStyles(
//                           marginLeft: 20,
//                         ),
//                         children: [DSIcon(Icons.close)],
//                       ),
//                     ),
//                     DSTextView(
//                       text: "日期选择",
//                       styles: DSTextViewStyles(fontSize: 20),
//                     ),
//                     DSTouchable(
//                       styles: DSViewStyles(
//                         marginRight: 20,
//                       ),
//                       onPress: () {
//                         Navigator.pop(context);
//                       },
//                       children: [DSIcon(Icons.close)],
//                     )
//                   ],
//                 ),
//                 Expanded(
//                   child: DSCalendar(
//                     type: DSCalendarType.range,
//                     startStr: "入店",
//                     endStr: "退房",
//                     valueList: valueList9,
//                   ),
//                 ),
//                 DSTouchable(
//                   onPress: () {
//                     Navigator.pop(context);
//                     setState(() {});
//                   },
//                   styles: DSViewStyles(
//                     padding: 20,
//                   ),
//                   children: [
//                     DSView(
//                       styles: DSViewStyles(
//                         flex: 1,
//                         height: 50,
//                         borderRadius: 25,
//                         backgroundColor: Colors.red,
//                         justifyContent: DSViewStylesJustifyContent.center,
//                         alignItems: DSViewStylesAlignItems.center,
//                       ),
//                       children: [
//                         DSTextView(
//                           text: "确定",
//                           styles: DSTextViewStyles(color: Colors.white),
//                         )
//                       ],
//                     ),
//                   ],
//                 )
//               ],
//             ));
//         return;
//         break;
//       case 10:
//         content = DSCalendar(
//           type: DSCalendarType.range,
//           startStr: "入店",
//           endStr: "退房",
//           maxValueNum: 3,
//           valueList: valueList11,
//         );
//         break;
//       case 11:
//         content = DSCalendar(
//           type: DSCalendarType.range,
//           startStr: "入店",
//           endStr: "退房",
//           firstDayOfWeek: 3,
//           valueList: valueList12,
//         );
//         break;
//       case 12:
//         content = DSCalendar(
//           isVertical: false,
//         );
//         break;
//     }
//
//     DSPopup.show(
//       child: DSView(
//         styles: DSViewStyles(flexDirection: DSViewStylesFlexDirection.column),
//         children: [
//           DSView(
//             styles: DSViewStyles(
//                 height: 50,
//                 alignItems: DSViewStylesAlignItems.center,
//                 justifyContent: DSViewStylesJustifyContent.spaceBetween),
//             children: [
//               Opacity(
//                 opacity: 0,
//                 child: DSView(
//                   styles: DSViewStyles(
//                     marginLeft: 20,
//                   ),
//                   children: [DSIcon(Icons.close)],
//                 ),
//               ),
//               DSTextView(
//                 text: "日期选择",
//                 styles: DSTextViewStyles(fontSize: 20),
//               ),
//               DSTouchable(
//                 styles: DSViewStyles(
//                   marginRight: 20,
//                 ),
//                 onPress: () {
//                   Navigator.pop(context);
//                 },
//                 children: [DSIcon(Icons.close)],
//               )
//             ],
//           ),
//           DSRow(
//             styles: DSViewStyles(
//               height: tag == 12 ? 600 : 450,
//             ),
//             children: [
//               Expanded(
//                 child: content!,
//               ),
//             ],
//           ),
//           DSTouchable(
//             onPress: () {
//               switch (tag) {
//                 case 0:
//                   if (valueList1.isEmpty) {
//                     DSToast.showmessage("请选择日期");
//                     return;
//                   }
//                   value1 = valueList1[0].toString();
//                   break;
//                 case 1:
//                   if (valueList2.isEmpty) {
//                     DSToast.showmessage("请选择日期");
//                     return;
//                   }
//                   value2 = valueList2.toString();
//                   break;
//                 case 2:
//                   if (valueList3.length < 2) {
//                     DSToast.showmessage("请选择一个区间");
//                     return;
//                   }
//                   value3 = valueList3.toString();
//                   break;
//                 case 3:
//                   if (valueList4.isEmpty) {
//                     DSToast.showmessage("请选择日期");
//                     return;
//                   }
//                   value4 = valueList4[0].toString();
//                   break;
//                 case 4:
//                   if (valueList5.length < 2) {
//                     DSToast.showmessage("请选择一个区间");
//                     return;
//                   }
//                   value3 = valueList5.toString();
//                   break;
//                 case 5:
//                   break;
//                 case 6:
//                   break;
//                 case 7:
//                   break;
//                 case 8:
//                   break;
//                 case 9:
//                   break;
//                 case 10:
//                   break;
//                 case 11:
//                   break;
//               }
//               Navigator.pop(context);
//               setState(() {});
//             },
//             styles: DSViewStyles(
//               padding: 20,
//             ),
//             children: [
//               DSView(
//                 styles: DSViewStyles(
//                   flex: 1,
//                   height: 50,
//                   borderRadius: 25,
//                   backgroundColor: Colors.red,
//                   justifyContent: DSViewStylesJustifyContent.center,
//                   alignItems: DSViewStylesAlignItems.center,
//                 ),
//                 children: [
//                   DSTextView(
//                     text: "确定",
//                     styles: DSTextViewStyles(color: Colors.white),
//                   )
//                 ],
//               ),
//             ],
//           )
//         ],
//       ),
//       position: position,
//     );
//   }
// }
