// import 'package:flutter/material.dart';
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
// import 'package:get/get.dart';
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
// import 'package:weclubbing/design_widgets/icon/icon_data.dart';
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// ///Field示例样式
// mixin FieldExampleStyles {
//   ///标题容器样式
//   DSViewStyles get titleContainerStyle => DSViewStyles(
//         height: 50,
//         flexDirection: DSViewStylesFlexDirection.row,
//         alignItems: DSViewStylesAlignItems.center,
//         paddingHorizontal: 20,
//       );
//
//   ///标题文字样式
//   DSTextViewStyles get titleStyle => DSTextViewStyles(color: Color(0xff999999));
// }
//
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetFieldExample)
//
// ///Field
// class FieldExample extends GetView<dynamic> with FieldExampleStyles {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const DSNavBar(
//         title: 'Field 输入框',
//         leftArrow: true,
//         safeAreaInsetTop: true,
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "基础用法",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSField(
//               label: "文本",
//               placeholder: "请输入文本",
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "自定义类型",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSField(
//               label: "文本",
//               placeholder: "请输入文本",
//               border: true,
//             ),
//             DSField(
//               label: "手机号",
//               placeholder: "请输入手机号",
//               border: true,
//               type: DSFieldType.tel,
//             ),
//             DSField(
//               label: "整数",
//               placeholder: "请输入整数",
//               border: true,
//               type: DSFieldType.digit,
//             ),
//             DSField(
//               label: "数字",
//               placeholder: "请输入数字(支持小数)",
//               border: true,
//               type: DSFieldType.number,
//             ),
//             DSField(
//               label: "密码",
//               placeholder: "请输入密码",
//               type: DSFieldType.password,
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "禁用输入框",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSField(
//               label: "文本",
//               value: "输入框只读",
//               border: true,
//               readOnly: true,
//             ),
//             DSField(
//               label: "文本",
//               value: "输入框已禁用",
//               disable: false,
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "显示图标",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSField(
//               leftIconData: Icons.emoji_emotions,
//               rightIconData: Icons.error_outline,
//               label: "文本",
//               placeholder: "显示图标",
//               border: true,
//               disable: false,
//             ),
//             DSField(
//               leftIconData: Icons.music_note_outlined,
//               label: "文本",
//               placeholder: "显示图标",
//               value: "123",
//               disable: false,
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "错误提示",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSField(
//               required: true,
//               label: "用户名",
//               placeholder: "请输入用户名",
//               value: "1111111",
//               border: true,
//               error: true,
//               styles: DSFieldStyles(
//                   inputStyles: DSTextViewStyles(
//                 color: Colors.red,
//               )),
//             ),
//             DSField(
//               required: true,
//               label: "手机号",
//               placeholder: "请输入手机号",
//               error: true,
//               errorMessage: "手机号格式错误",
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "插入按钮",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSField(
//               required: true,
//               label: "短信验证码",
//               placeholder: "请输入短信验证码",
//               clickRightIcon: () {
//                 DSToast.showmessage("已发送");
//               },
//               rightIcon: DSView(
//                 styles: DSViewStyles(
//                   padding: 5,
//                   backgroundColor: Colors.green,
//                 ),
//                 children: [
//                   DSTextView(
//                     text: "发送验证码",
//                     styles: DSTextViewStyles(
//                       color: Colors.white,
//                     ),
//                   )
//                 ],
//               ),
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "格式化输入内容",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSField(
//               label: "文本",
//               placeholder: "在输入时执行格式化",
//               border: true,
//               input: (text) {},
//             ),
//             DSField(
//               label: "文本",
//               placeholder: "在失焦时执行格式化",
//               blur: () {},
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "高度自适应",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSField(
//               label: "留言",
//               placeholder: "请输入留言",
//               input: (text) {},
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "显示字数统计",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSField(
//               required: true,
//               label: "留言",
//               placeholder: "请输入留言",
//               maxLength: 100,
//             ),
//             DSView(
//               styles: super.titleContainerStyle,
//               children: [
//                 DSTextView(
//                   text: "输入框内容右对齐",
//                   styles: super.titleStyle,
//                 )
//               ],
//             ),
//             DSField(
//               label: "文本",
//               placeholder: "输入框内容右对齐",
//               inputAlign: TextAlign.right,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
