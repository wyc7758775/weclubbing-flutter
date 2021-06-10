// import 'package:flutter/material.dart';
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
// import 'package:get/get.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// ///Radio示例样式
// mixin StepperExampleStyles {
//   /// 标题容器样式
//   DSViewStyles get titleContainerStyle => DSViewStyles(
//       height: 50,
//       flexDirection: DSViewStylesFlexDirection.row,
//       alignItems: DSViewStylesAlignItems.center,
//       marginLeft: 20);
//
//   /// 步进器行样式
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
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetStepperExample)
// class StepperExample extends GetView<dynamic> with StepperExampleStyles {
//   GlobalKey<DSStepperState> _globalKey = GlobalKey();
//
//   @override
//   Widget build(BuildContext context) {
//     Row();
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: const DSNavBar(
//         title: 'stepper 步进器',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.only(left: 20, right: 20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             getRow("基础用法", DSStepper()),
//             getRow(
//                 "步长设置",
//                 DSStepper(
//                   step: 2,
//                 )),
//             getRow(
//                 "限制输入范围",
//                 DSStepper(
//                   min: 0,
//                   max: 10,
//                 )),
//             getRow(
//                 "限制输入整数",
//                 DSStepper(
//                   min: 0,
//                   max: 10,
//                 )),
//             getRow(
//                 "禁用状态",
//                 DSStepper(
//                   disable: false,
//                 )),
//             getRow(
//                 "禁用输入",
//                 DSStepper(
//                   disableInput: false,
//                 )),
//             getRow(
//                 "固定小数位数",
//                 DSStepper(
//                   step: 0.2,
//                   integer: false,
//                   min: 0,
//                   max: 10,
//                   value: 1.0,
//                 )),
//             getRow(
//                 "自定义",
//                 DSStepper(
//                   styles: DSStepperStyles(
//                     plusContainerStyles: DSViewStyles(
//                         width: 50,
//                         height: 50,
//                         borderRadius: 10,
//                         backgroundColor: Colors.red),
//                     minusContainerStyles: DSViewStyles(
//                         width: 60,
//                         height: 60,
//                         borderRadius: 10,
//                         backgroundColor: Colors.blue),
//                     containerStyles: DSViewStyles(
//                         padding: 5, backgroundColor: Colors.orange),
//                     contentContainerStyles: DSViewStyles(
//                       width: 70,
//                       height: 45,
//                       marginHorizontal: 10,
//                     ),
//                     minusLabelStyles:
//                         DSTextViewStyles(fontSize: 25, color: Colors.black),
//                     plusLabelStyles:
//                         DSTextViewStyles(fontSize: 25, color: Colors.white),
//                   ),
//                 )),
//             getRow(
//                 "异步变更",
//                 DSStepper(
//                   key: _globalKey,
//                   minus: () {
//                     DSPopup.show(
//                       child: DSLoading(),
//                     );
//                     Future.delayed(Duration(seconds: 2), () {
//                       Navigator.pop(context);
//                       _globalKey.currentState!.minus();
//                     });
//                   },
//                   plus: () {
//                     DSPopup.show(child: DSLoading());
//                     Future.delayed(Duration(seconds: 2), () {
//                       Navigator.pop(context);
//                       _globalKey.currentState!.plus();
//                     });
//                   },
//                 )),
//             getRow(
//                 "圆角风格",
//                 DSStepper(
//                   styles: DSStepperStyles(
//                       contentContainerStyles:
//                           DSViewStyles(backgroundColor: Colors.white),
//                       minusContainerStyles: DSViewStyles(
//                         width: 30,
//                         height: 30,
//                         borderRadius: 15,
//                         borderWidth: 1,
//                         backgroundColor: Colors.white,
//                         borderColor: Colors.red,
//                       ),
//                       plusContainerStyles: DSViewStyles(
//                           width: 30,
//                           height: 30,
//                           borderRadius: 15,
//                           backgroundColor: Colors.red),
//                       minusLabelStyles: DSTextViewStyles(color: Colors.red),
//                       plusLabelStyles: DSTextViewStyles(color: Colors.white)),
//                 )),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget getRow(String key, Widget stepper) {
//     return DSView(
//       styles: super.rowContainerStyles,
//       children: [
//         DSTextView(
//           text: key,
//         ),
//         stepper
//       ],
//     );
//   }
// }
