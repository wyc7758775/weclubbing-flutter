// import 'package:flutter/material.dart';
//
// import 'package:weclubbing/design_widgets/design_widgets.dart';
//
// /// 搜索
// class DSTextInput extends StatefulWidget {
//   /// 构造
//   const DSTextInput({
//     Key? key,
//     this.label,
//     this.labelWidget,
//     this.shape = DSTextInputShape.square,
//     this.background,
//     this.maxLength = 100,
//     this.placeholder,
//     this.clearable = true,
//     this.clearTrigger = DSTextInputClearTrigger.focus,
//     this.autofocus = false,
//     this.showAction = false,
//     this.actionText = "取消",
//     this.actionWidget,
//     this.disabled = false,
//     this.readonly = false,
//     this.error = false,
//     this.inputAlign = DSTextInputInputAlign.left,
//     this.leftIcon = DSIcons.search,
//     this.rightIcon,
//     this.leftWidget,
//     this.rightWidget,
//     this.onClickLeft,
//     this.onClickRight,
//     this.onCancel,
//     this.onSubmitted,
//     this.theme,
//     this.styles,
//   }) : super(key: key);
//
//   /// 搜索框左侧文本
//   final String? label;
//
//   /// 搜索框左侧文本组件
//   final Widget? labelWidget;
//
//   /// 搜索框形状，可选值为 square round
//   final DSTextInputShape shape;
//
//   /// 搜索框外部背景色
//   final Color? background;
//
//   /// 输入的最大字符数
//   final int maxLength;
//
//   /// 占位提示文字
//   final String? placeholder;
//
//   /// 是否启用清除图标，点击清除图标后会清空输入框
//   final bool clearable;
//
//   /// 显示清除图标的时机
//   final DSTextInputClearTrigger clearTrigger;
//
//   /// 是否自动聚焦
//   final bool autofocus;
//
//   /// 是否在搜索框右侧显示取消按钮
//   final bool showAction;
//
//   /// 取消按钮文字
//   final String actionText;
//
//   /// 取消按钮文字组件
//   final Widget? actionWidget;
//
//   /// 是否禁用输入框
//   final bool disabled;
//
//   /// 是否将输入框设为只读状态，只读状态下无法输入内容
//   final bool readonly;
//
//   /// 是否将输入内容标红
//   final bool error;
//
//   /// 输入框内容对齐方式，可选值为 left center right
//   final DSTextInputInputAlign inputAlign;
//
//   /// 输入框左侧图标
//   final IconData leftIcon;
//
//   /// 输入框右侧图标
//   final IconData? rightIcon;
//
//   /// 输入框左侧图标组件
//   final Widget? leftWidget;
//
//   /// 输入框右侧内容组件
//   final Widget? rightWidget;
//
//   /// 点击左侧内容反馈
//   final VoidCallback? onClickLeft;
//
//   /// 点击右侧内容反馈
//   final VoidCallback? onClickRight;
//
//   /// 点击提交按钮反馈
//   final ValueChanged<String>? onSubmitted;
//
//   /// 点击取消按钮反馈
//   final VoidCallback? onCancel;
//
//   /// 自定义主题
//   final DSTextInputTheme? theme;
//
//   /// 自定义样式
//   final DSTextInputStyles? styles;
//
//   /// 当前组件样式(Null Safety)
//   DSTextInputStyles get _styles => styles ?? DSTextInputStyles(theme: theme);
//
//   @override
//   _DSTextInput createState() => _DSTextInput();
// }
//
// class _DSTextInput extends State<DSTextInput> {
//   /// 文字输入控制器
//   final TextEditingController _controller = TextEditingController();
//
//   /// 销毁
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return DSRow(
//       styles: widget._styles.getContainerStyles(),
//       children: [
//         TextField(
//           controller: _controller,
//           textInputAction: TextInputAction.search,
//           readOnly: widget.readonly,
//           enabled: !widget.disabled,
//           decoration: InputDecoration(
//             isDense: true,
//             contentPadding: const EdgeInsets.symmetric(vertical: 8),
//             hintText: widget.placeholder,
//             hintStyle: TextStyle(
//               color: Style.searchInputPlaceholderColor,
//               fontSize: Style.searchInputFontSize,
//             ),
//             counterText: "",
//             border: InputBorder.none,
//           ),
//           maxLength: widget.maxLength,
//           cursorColor: Style.searchInputColor,
//           cursorWidth: 1.0,
//           onSubmitted: widget.onSubmitted != null ? handleSubmitted : null,
//         )
//       ],
//     );
//   }
//
//   /// 输入结束回调
//   void handleSubmitted(String value) {
//     widget.onSubmitted!(value);
//   }
// }
