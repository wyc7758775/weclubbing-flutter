// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// import 'package:get_x_route_annotation/get_x_route_annotation.dart';
//
// import 'package:weclubbing/commons/helpers/helpers.dart';
// import 'package:weclubbing/commons/screen/screen.dart';
// import '../../../../deps/weclubbing_design/lib/design_widgets.dart';
//
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// ///
// mixin TextViewExampleStyles {
//   ///
//   DSViewStyles get containerStyles => DSViewStyles(
//         flexDirection: DSViewStylesFlexDirection.column,
//         justifyContent: DSViewStylesJustifyContent.spaceBetween,
//         alignItems: DSViewStylesAlignItems.flexStart,
//         width: double.infinity,
//         paddingHorizontal: 20,
//         paddingBottom: 200,
//       );
//
//   ///
//   DSTextViewStyles get customTextStyles => DSTextViewStyles(
//         color: Colors.green,
//         backgroundColor: Colors.transparent,
//         letterSpacing: 10,
//         wordSpacing: 10,
//         lineHeight: 2,
//         fontSize: 24,
//         fontStyle: DSTextViewFontStyle.italic,
//         fontWeight: DSTextViewFontWeight.fw900,
//         baseline: DSTextViewBaseLine.ideographic,
//         textAlign: DSTextViewTextAlign.center,
//         textDecorationLine: DSTextViewDecorationLine.underline,
//         textDecorationStyle: DSTextViewDecorationStyle.wavy,
//         textDecorationColor: Colors.red,
//         textDirection: TextViewTextDirection.rtl,
//         wrap: DSTextViewWrap.wrap,
//         overflow: DSTextViewOverflow.ellipsis,
//         maxLines: 3,
//       );
// }
//
// ///
// @GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetTextViewExample)
// class TextViewExample extends StatefulWidget {
//   @override
//   _TextViewExampleState createState() => _TextViewExampleState();
// }
//
// ///
// class _TextViewExampleState extends State<TextViewExample>
//     with TextViewExampleStyles {
//   ///
//   bool _responsive = false;
//
//   ///
//   DSTextViewFontWeight _fw = DSTextViewFontWeight.fw400;
//
//   final List<DSTextViewFontWeight> _fws = [
//     DSTextViewFontWeight.fw100,
//     DSTextViewFontWeight.fw200,
//     DSTextViewFontWeight.fw300,
//     DSTextViewFontWeight.fw400,
//     DSTextViewFontWeight.fw500,
//     DSTextViewFontWeight.fw600,
//     DSTextViewFontWeight.fw700,
//     DSTextViewFontWeight.fw800,
//     DSTextViewFontWeight.fw900,
//   ];
//
//   ///
//   double _fs = 10;
//
//   List<int> _indexes = [2, 3];
//
//   @override
//   Widget build(BuildContext context) {
//     return OrientationBuilder(builder: (_, __) {
//       return Scaffold(
//         appBar: const DSNavBar(
//           title: 'TextView 文字视图',
//           leftArrow: true,
//           safeAreaInsetTop: true,
//         ),
//         body: SingleChildScrollView(
//           child: DSView(
//             styles: super.containerStyles,
//             children: [
//               const DSDivider(
//                 text: 'Wechat Typography',
//                 contentPosition: DSDividerContentTypes.left,
//               ),
//               const SizedBox(width: double.infinity, height: 16),
//               ...renderWidgets(),
//               const DSDivider(
//                 text: 'Custom Wechat Typography',
//                 contentPosition: DSDividerContentTypes.left,
//               ),
//               const SizedBox(width: double.infinity, height: 16),
//               DSCell(
//                 title: '是否响应式',
//                 rightIconWidget: DSSwitch(
//                   value: _responsive,
//                   onChange: ({required bool value}) {
//                     setState(() {
//                       _responsive = value;
//                     });
//                   },
//                 ),
//               ),
//               const SizedBox(width: double.infinity, height: 16),
//               DSTextView(
//                 text:
//                     "响应式参数：\n\n设计稿宽度(width):${ScreenAdapter().screenDesignSize.width}\n\n设计稿高度(height):${ScreenAdapter().screenDesignSize.height}\n\n设计稿像素密度(pixelRatio):${ScreenAdapter().screenDesignSize.pixelRatio}\n\n设备宽度(screenWidth):${ScreenAdapter().screenWidth}\n\n设备高度(screenHeight):${ScreenAdapter().screenHeight}\n\n设备像素密度(screenPixelRatio):${ScreenAdapter().screenPixelRatio}\n\n系统字体缩放(textScaleFactor):${ScreenAdapter().textScaleFactor}\n\n宽度缩放系数(scaleWidth = screenWidth / width):${ScreenAdapter().scaleWidth}\n\n高度缩放系数(scaleHeight = screenHeight / height):${ScreenAdapter().scaleHeight}\n\n最小缩放系数(scaleMinimum = min(scaleWidth, scaleHeight)):${ScreenAdapter().scaleMinimum}",
//               ),
//               const SizedBox(width: double.infinity, height: 16),
//               DSPicker(
//                 level: 2,
//                 data: [
//                   List.generate(
//                     92,
//                     (index) {
//                       final value = (index + 8).toString();
//                       return DSPickerDataItem(name: value, value: value);
//                     },
//                   ),
//                   List.generate(
//                     9,
//                     (index) {
//                       final value = ((index + 1) * 100).toString();
//                       return DSPickerDataItem(
//                           name: value, value: index.toString());
//                     },
//                   ),
//                 ],
//                 title: "Custom Wechat Typography",
//                 defaultIndexes: _indexes,
//                 onChange: (
//                   List<String?> values,
//                   List<int> indexes,
//                 ) {
//                   setState(() {
//                     if (values.isNotEmpty && values[0] != null) {
//                       _fs = double.parse(values[0]!);
//                     }
//                     if (values.length > 1 &&
//                         values[1] != null &&
//                         int.parse(values[1]!) < _fws.length) {
//                       _fw = _fws[int.parse(values[1]!)];
//                     }
//                     _indexes = indexes;
//                   });
//                 },
//               ),
//               const SizedBox(width: double.infinity, height: 16),
//               DSTextView(
//                 text:
//                     '系统(FW:${_fw.toString().replaceFirst('DSTextViewFontWeight.fw', '')},FS:$_fs)',
//                 styles: DSTextViewStyles(
//                   fontWeight: _fw,
//                   fontSize: _fs,
//                   color: Colors.black,
//                 ),
//               ),
//               if (_responsive) ...[
//                 const SizedBox(width: double.infinity, height: 16),
//                 DSTextView(
//                   text: '按宽度缩放(FS:${_fs.sw})',
//                   styles: DSTextViewStyles(
//                     fontWeight: _fw,
//                     fontSize: _fs.sw,
//                     color: Colors.black,
//                   ),
//                 ),
//                 const SizedBox(width: double.infinity, height: 16),
//                 DSTextView(
//                   text: '按高度缩放(FS:${_fs.sh})',
//                   styles: DSTextViewStyles(
//                     fontWeight: _fw,
//                     fontSize: _fs.sh,
//                     color: Colors.black,
//                   ),
//                 ),
//                 const SizedBox(width: double.infinity, height: 16),
//                 DSTextView(
//                   text: '按最小缩放(FS:${_fs.sm})',
//                   styles: DSTextViewStyles(
//                     fontWeight: _fw,
//                     fontSize: _fs.sm,
//                     color: Colors.black,
//                   ),
//                 ),
//                 const SizedBox(width: double.infinity, height: 16),
//                 DSTextView(
//                   text:
//                       '按像素比例字体缩放(FS:${_fs.sfsbpr} = pt + (pt * screenPixelRatio - pt * pixelRatio) / screenPixelRatio)',
//                   styles: DSTextViewStyles(
//                     fontWeight: _fw,
//                     fontSize: _fs.sfsbpr,
//                     color: Colors.black,
//                   ),
//                 ),
//                 const SizedBox(width: double.infinity, height: 16),
//                 DSTextView(
//                   text:
//                       '自定义字体缩放(FS:${_fs.scfs} = pt + (screenPixelRatio - pixelRatio) * 2',
//                   styles: DSTextViewStyles(
//                     fontWeight: _fw,
//                     fontSize: _fs.scfs,
//                     color: Colors.black,
//                   ),
//                 ),
//               ]
//
//               // /// 超大标题
//               // /// Bold 17pt 26H 600
//               // const DSTextView(
//               //   text: 't1( 超大标题 超大标题 Bold 17pt 26H 600)',
//               //   type: DSTextViewType.t10,
//               // ),
//               //
//               // /// 导航栏的文字
//               // /// Medium 17pt 26H 500
//               // const DSTextView(
//               //   text: 't9(导航栏的文字 Medium 17pt 26H 500)',
//               //   type: DSTextViewType.t9,
//               // ),
//               //
//               // /// 模块标题
//               // /// Bold 16pt 24H 600
//               // const DSTextView(
//               //   text: 't8(模块标题 Bold 16pt 24H 600)',
//               //   type: DSTextViewType.t8,
//               // ),
//               //
//               // /// 着重强调文字+列表标题
//               // /// Medium 16pt 24H 500
//               // const DSTextView(
//               //   text: 't7(着重强调文字+列表标题 Medium 16pt 24H 500)',
//               //   type: DSTextViewType.t7,
//               // ),
//               //
//               // /// 小模块标题+正文强调+重点阅读
//               // /// Bold 14pt 22H 600
//               // const DSTextView(
//               //   text: 't6(小模块标题+正文强调+重点阅读 Bold 14pt 22H 600)',
//               //   type: DSTextViewType.t6,
//               // ),
//               //
//               // /// 正文1 信息较多且需要多呈现时的正文使用
//               // /// Medium 14pt 22H 500
//               // const DSTextView(
//               //   text: 't5(正文1 信息较多且需要多呈现时的正文使用 Medium 14pt 22H 500)',
//               //   type: DSTextViewType.t5,
//               // ),
//               //
//               // /// 正文2 信息较多且需要多呈现时的正文使用
//               // /// Regular 14pt 22H 400
//               // const DSTextView(
//               //   text: 't4(正文2 信息较多且需要多呈现时的正文使用 Regular 14pt 22H 400)',
//               //   type: DSTextViewType.t4,
//               // ),
//               //
//               // /// 辅助文字1 对主题进行释意的文字+协议条款文字等
//               // /// Medium 12pt 20H 500
//               // const DSTextView(
//               //   text: 't3(辅助文字1 对主题进行释意的文字+协议条款文字等 Medium 12pt 20H 500)',
//               //   type: DSTextViewType.t3,
//               // ),
//               //
//               // /// 辅助文字2 日期+辅助阅读展示
//               // /// Medium 11pt 17H 500
//               // const DSTextView(
//               //   text: 't2(辅助文字2 日期+辅助阅读展示 Medium 11pt 17H 500)',
//               //   type: DSTextViewType.t2,
//               // ),
//               //
//               // /// 辅助文字3 最小阅读文字
//               // /// Medium 10pt 15H 500
//               // const DSTextView(
//               //   text: 't1(辅助文字3 最小阅读文字 Medium 10pt 15H 500)',
//               //   type: DSTextViewType.t1,
//               // ),
//               //
//               // /// 24pt
//               // DSTextView(
//               //   text:
//               //       'TextViewTextViewTextViewTextViewTextViewTextViewTextViewTextViewTextViewTextViewTextViewTextView',
//               //   styles: super.customTextStyles,
//               // ),
//             ],
//           ),
//         ),
//       );
//     });
//   }
//
//   ///
//   List<Widget> renderWidgets() {
//     final List<Typography> list = [
//       Typography(
//         text: "WCTextStyleHeadline Medium 22 BW_0_alpha_0.9 公众号文章标题、大页面标题",
//         fw: DSTextViewFontWeight.fw500,
//         fs: 22,
//         fc: Colors.black.withOpacity(0.9),
//       ),
//       Typography(
//         text: "WCTextEmTitle Medium 17 BW_0_alpha_0.9 弹窗标题",
//         fw: DSTextViewFontWeight.fw500,
//         fs: 17,
//         fc: Colors.black.withOpacity(0.9),
//       ),
//       Typography(
//         text: "WCTextStyleTitle Regular 17 BW_0_alpha_0.9 列表内标题、聊天气泡消息",
//         fw: DSTextViewFontWeight.fw400,
//         fs: 17,
//         fc: Colors.black.withOpacity(0.9),
//       ),
//       Typography(
//         text: "WCTextStyleEmGroupTitle Medium 15 BW_0_alpha_0.9 看一看分组标题",
//         fw: DSTextViewFontWeight.fw500,
//         fs: 15,
//         fc: Colors.black.withOpacity(0.9),
//       ),
//       Typography(
//         text: "WCTextStyleGroupTitle Regular 14 BW_0_alpha_0.5 tableview分组标题",
//         fw: DSTextViewFontWeight.fw500,
//         fs: 14,
//         fc: Colors.black.withOpacity(0.5),
//       ),
//       Typography(
//         text: "WCTextStyleBody Regular 17 BW_0_alpha_0.5 表单预设内容、弹窗正文",
//         fw: DSTextViewFontWeight.fw400,
//         fs: 17,
//         fc: Colors.black.withOpacity(0.5),
//       ),
//       Typography(
//         text: "WCTextStyleText Regular 17 BW_0_alpha_0.9 公众号、大标题页面正文",
//         fw: DSTextViewFontWeight.fw400,
//         fs: 17,
//         fc: Colors.black.withOpacity(0.9),
//       ),
//       Typography(
//         text: "WCTextStyleEmDesc Regular 14 BW_0_alpha_0.5 profile页描述",
//         fw: DSTextViewFontWeight.fw400,
//         fs: 14,
//         fc: Colors.black.withOpacity(0.5),
//       ),
//       Typography(
//         text: "WCTextStyleDesc Regular 14 BW_0_alpha_0.3 tableview二级描述",
//         fw: DSTextViewFontWeight.fw400,
//         fs: 14,
//         fc: Colors.black.withOpacity(0.3),
//       ),
//       Typography(
//         text: "WCTextStyleFootnote Regular 12 BW_0_alpha_0.3 tableview时间标注",
//         fw: DSTextViewFontWeight.fw400,
//         fs: 12,
//         fc: Colors.black.withOpacity(0.3),
//       ),
//     ];
//     final List<Widget> widgets = [];
//     for (final item in list) {
//       widgets.add(
//         DSTextView(
//           text: item.text,
//           styles: DSTextViewStyles(
//             fontWeight: item.fw,
//             fontSize: item.fs,
//             color: item.fc,
//           ),
//         ),
//       );
//       widgets.add(const SizedBox(width: double.infinity, height: 16));
//     }
//     return widgets;
//   }
// }
//
// ///
// class Typography {
//   ///
//   Typography({
//     required this.text,
//     required this.fw,
//     required this.fs,
//     required this.fc,
//   });
//
//   ///
//   final String text;
//
//   ///
//   final DSTextViewFontWeight fw;
//
//   ///
//   final double fs;
//
//   ///
//   final Color fc;
// }
