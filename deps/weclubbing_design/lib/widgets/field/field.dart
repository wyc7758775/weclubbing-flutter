// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
//
//
//
// /// 输入框类型
// enum DSFieldType {
//   /// 文本
//   text,
//
//   /// 电话
//   tel,
//
//   /// 整数
//   digit,
//
//   /// 数字
//   number,
//
//   /// 密码
//   password,
//
//   /// 文本域
//   textArea,
// }
//
// /// 输入框
// class DSField extends StatefulWidget {
//   /// 占位提示文字
//   String placeholder;
//
//   /// 是否禁用
//   bool disable;
//
//   /// 是否只读
//   bool readOnly;
//
//   /// 是否启用清除图标，点击清除图标后会清空输入框
//   bool clearAble;
//
//   /// 是否显示字数统计，需要设置maxlength属性
//   bool showWordLimit;
//
//   /// 是否将输入内容标红
//   bool error;
//
//   /// 底部错误提示文案，为空时不展示
//   String? errorMessage;
//
//   /// 左侧文本
//   String? label;
//
//   /// 左文本宽
//   double? labelWidth;
//
//   /// 当前值
//   String? value;
//
//   /// 输入最大字符串
//   int? maxLength;
//
//   /// 是否文字后显示冒号
//   bool colon;
//
//   /// 是否显示表单必填星号
//   bool required;
//
//   /// 展示下边框
//   bool border;
//
//   /// 右侧图标
//   IconData? rightIconData;
//
//   /// 右侧组件
//   Widget? rightIcon;
//
//   /// 左图标
//   IconData? leftIconData;
//
//   /// 左测组件
//   Widget? leftIcon;
//
//   /// 样式
//   DSFieldStyles? styles;
//
//   DSFieldStyles get _styles => styles ?? DSFieldStyles();
//
//   /// 点击右侧图标时触发
//   Function? clickRightIcon;
//
//   /// 点击左侧图标时触发
//   Function? clickLeftIcon;
//
//   /// 点击输入区域时触发
//   Function? clickInput;
//
//   /// 点击Field时触发
//   Function? click;
//
//   /// 点击清楚按钮时触发
//   Function? clear;
//
//   /// 输入框内容变化是触发
//   Function(String value)? input;
//
//   /// 输入框获取焦点时触发
//   Function? focus;
//
//   /// 输入框失去焦点时触发
//   Function? blur;
//
//   /// 输入框类型
//   DSFieldType type;
//
//   /// 是否自适应内容高度  只对type = textArea有效
//   bool autoSize;
//
//   /// 输入框对齐方式，可选left,center,right;
//   TextAlign inputAlign;
//
//   /// 构造
//   DSField({
//     Key? key,
//     this.value,
//     this.label,
//     this.placeholder = "",
//     this.disable = true,
//     this.readOnly = false,
//     this.clearAble = false,
//     this.showWordLimit = false,
//     this.error = false,
//     this.errorMessage,
//     this.colon = false,
//     this.required = false,
//     this.border = false,
//     this.labelWidth,
//     this.maxLength,
//     this.rightIcon,
//     this.rightIconData,
//     this.leftIcon,
//     this.leftIconData,
//     this.styles,
//     this.clickRightIcon,
//     this.clickInput,
//     this.click,
//     this.clear,
//     this.clickLeftIcon,
//     this.input,
//     this.focus,
//     this.blur,
//     this.type = DSFieldType.text,
//     this.autoSize = false,
//     this.inputAlign = TextAlign.left,
//   }) : super(key: key);
//
//   @override
//   _DSFieldState createState() => _DSFieldState();
// }
//
// class _DSFieldState extends State<DSField> {
//   final TextEditingController _controller = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     _controller.text = widget.value ?? "";
//     return DSTouchable(
//       onPress: () {
//         if (widget.click != null) {
//           widget.click!();
//         }
//       },
//       styles: DSViewStyles(
//         paddingHorizontal: 15,
//         backgroundColor: Colors.white,
//       ),
//       children: [
//         if (widget.required)
//           DSView(
//             styles: widget._styles.getStartContainerStyles(),
//             children: [
//               DSTextView(
//                 text: "*",
//                 styles: DSTextViewStyles(color: Colors.red),
//               )
//             ],
//           ),
//         DSView(
//           styles: widget._styles.getBorderContainerStyles(widget.border),
//           children: [
//             getLeftWidget(),
//             DSView(
//               styles: widget._styles.getLabelContainerStyles(),
//               children: [
//                 DSTextView(
//                   text: "${widget.label}${widget.colon ? ":" : ""}",
//                   styles: widget._styles.getLabelStyles(widget.disable),
//                 )
//               ],
//             ),
//             DSView(
//               styles: widget._styles.getInputContainerStyles(),
//               children: [
//                 Expanded(
//                   child: TextField(
//                     textAlign: widget.inputAlign,
//                     controller: _controller,
//                     keyboardType: getType(),
//                     obscureText: widget.type == DSFieldType.password,
//                     inputFormatters: (widget.type == DSFieldType.tel ||
//                             widget.type == DSFieldType.digit ||
//                             widget.type == DSFieldType.number)
//                         ? [
//                             if (widget.type != DSFieldType.number)
//                               WhitelistingTextInputFormatter.digitsOnly
//                             else
//                               WhitelistingTextInputFormatter(
//                                   RegExp("[0-9](\.)?"))
//                           ]
//                         : null,
//                     decoration: InputDecoration(
//                       border: InputBorder.none,
//                       hintText: widget.placeholder,
//                       hintStyle: widget._styles.getPlaceholderStyles(),
//                       errorStyle: widget._styles.getErrorStyles(),
//                       errorText: widget.errorMessage,
//                     ),
//                     readOnly: widget.readOnly,
//                     style: widget._styles.getInputStyles(widget.disable),
//                     maxLines: widget.type == DSFieldType.password ? 1 : null,
//                     maxLength: widget.maxLength,
//                     onChanged: (details) {
//                       if (widget.input != null) {
//                         widget.input!(_controller.text);
//                       }
//                     },
//                     onTap: () {
//                       if (widget.clickInput != null) {
//                         widget.clickInput!();
//                       }
//                     },
//                   ),
//                 ),
//                 getRightWidget(),
//               ],
//             )
//           ],
//         )
//       ],
//     );
//   }
//
//   TextInputType? getType() {
//     TextInputType? type;
//     switch (widget.type) {
//       case DSFieldType.text:
//       case DSFieldType.password:
//         type = TextInputType.text;
//         break;
//       case DSFieldType.tel:
//         type = TextInputType.phone;
//         break;
//       case DSFieldType.digit:
//       case DSFieldType.number:
//         type = TextInputType.number;
//         break;
//       default:
//         type = TextInputType.multiline;
//         break;
//     }
//     return type;
//   }
//
//   Widget getLeftWidget() {
//     Widget? res;
//     if (widget.leftIconData != null) {
//       res = DSIcon(
//         widget.leftIconData!,
//         size: 20,
//       );
//     } else if (widget.leftIcon != null) {
//       res = widget.leftIcon;
//     }
//
//     return res == null
//         ? Container()
//         : DSTouchable(
//             styles: DSViewStyles(
//               paddingTop: 15,
//             ),
//             onPress: () {
//               if (widget.clickLeftIcon != null) {
//                 widget.clickLeftIcon!();
//               }
//             },
//             children: [res],
//           );
//   }
//
//   Widget getRightWidget() {
//     Widget res = Container();
//     if (widget.clearAble) {
//       res = const DSIcon(
//         DSIcons.delete,
//         size: 20,
//       );
//     } else if (widget.rightIconData != null) {
//       res = DSIcon(
//         widget.rightIconData!,
//         size: 20,
//       );
//     } else if (widget.rightIcon != null) {
//       res = widget.rightIcon!;
//     }
//
//     return DSTouchable(
//       onPress: () {
//         if (widget.clearAble) {
//           _controller.text = "";
//         }
//         if (widget.clear != null) {
//           widget.clear!();
//         }
//         if (widget.clickRightIcon != null) {
//           widget.clickRightIcon!();
//         }
//       },
//       children: [res],
//     );
//   }
// }
