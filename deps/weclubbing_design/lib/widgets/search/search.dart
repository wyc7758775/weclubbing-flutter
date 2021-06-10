// import 'package:flutter/material.dart';
//
//
//
// /// 搜索
// class DSSearch extends StatefulWidget {
//   /// 构造
//   const DSSearch({
//     Key? key,
//     this.controller,
//     this.focusNode,
//     this.value = "",
//     this.label,
//     this.labelWidget,
//     this.shape = DSSearchShape.square,
//     this.background,
//     this.maxLength = 100,
//     this.placeholder,
//     this.clearable = true,
//     this.clearTrigger = DSSearchClearTrigger.focus,
//     this.autofocus = false,
//     this.showAction = false,
//     this.actionText = "取消",
//     this.actionWidget,
//     this.disabled = false,
//     this.readonly = false,
//     this.error = false,
//     this.inputAlign = DSSearchInputAlign.left,
//     this.leftIcon = DSIcons.search,
//     this.clearIcon = DSIcons.clear,
//     this.rightIcon,
//     this.leftWidget,
//     this.clearWidget,
//     this.rightWidget,
//     this.onSearch,
//     this.onChanged,
//     this.onFocus,
//     this.onBlur,
//     this.onClear,
//     this.onCancel,
//     this.theme,
//     this.styles,
//   }) : super(key: key);
//
//   /// 控制器
//   final TextEditingController? controller;
//
//   /// 控制器
//   final FocusNode? focusNode;
//
//   /// 搜索框文本
//   final String value;
//
//   /// 搜索框左侧文本
//   final String? label;
//
//   /// 搜索框左侧文本组件
//   final Widget? labelWidget;
//
//   /// 搜索框形状，可选值为 square round
//   final DSSearchShape shape;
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
//   /// 是否启用清除图标，点击清除图标后会清空
//   final bool clearable;
//
//   /// 显示清除图标的时机
//   final DSSearchClearTrigger clearTrigger;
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
//   /// 是否禁用
//   final bool disabled;
//
//   /// 是否将设为只读状态，只读状态下无法输入内容
//   final bool readonly;
//
//   /// 是否将输入内容标红
//   final bool error;
//
//   /// 内容对齐方式，可选值为 left center right
//   final DSSearchInputAlign inputAlign;
//
//   /// 左侧图标
//   final IconData leftIcon;
//
//   /// 清除图标
//   final IconData clearIcon;
//
//   /// 右侧图标
//   final IconData? rightIcon;
//
//   /// 左侧组件
//   final Widget? leftWidget;
//
//   /// 清除组件
//   final Widget? clearWidget;
//
//   /// 右侧内容组件
//   final Widget? rightWidget;
//
//   /// 确定搜索时触发
//   final ValueChanged<String>? onSearch;
//
//   /// 内容变化时触发
//   final ValueChanged<String>? onChanged;
//
//   /// 获得焦点时触发
//   final VoidCallback? onFocus;
//
//   /// 失去焦点时触发
//   final VoidCallback? onBlur;
//
//   /// 点击清除按钮后触发
//   final VoidCallback? onClear;
//
//   /// 点击取消按钮时触发
//   final VoidCallback? onCancel;
//
//   /// 自定义主题
//   final DSSearchTheme? theme;
//
//   /// 自定义样式
//   final DSSearchStyles? styles;
//
//   /// 当前组件样式(Null Safety)
//   DSSearchStyles get _styles => styles ?? DSSearchStyles(theme: theme);
//
//   @override
//   _DSSearch createState() => _DSSearch();
// }
//
// class _DSSearch extends State<DSSearch> {
//   /// 控制器
//   late TextEditingController _controller;
//
//   /// 控制器
//   late FocusNode _focusNode;
//
//   /// 是否处于焦点状态
//   bool _focused = false;
//
//   /// 是否展示清除图标
//   bool _clear = false;
//
//   /// 焦点变化回调
//   void _handleFocusChange() {
//     final _nextFocused = _focusNode.hasFocus;
//     bool _nextClear = _clear;
//     if (_nextFocused != _focused) {
//       if (_nextFocused) {
//         if (widget.clearTrigger == DSSearchClearTrigger.focus &&
//             _controller.text != "") {
//           _nextClear = true;
//         }
//         if (widget.onFocus != null) {
//           widget.onFocus!();
//         }
//       } else {
//         _nextClear = false;
//         if (widget.onBlur != null) {
//           widget.onBlur!();
//         }
//       }
//       setState(() {
//         _clear = _nextClear;
//         _focused = _nextFocused;
//       });
//     }
//   }
//
//   /// 初始化
//   @override
//   void initState() {
//     _controller = widget.controller ?? TextEditingController();
//     _focusNode = widget.focusNode ?? FocusNode();
//
//     _controller.text = widget.value;
//     _focusNode.addListener(_handleFocusChange);
//
//     _clear =
//         widget.clearable && widget.clearTrigger == DSSearchClearTrigger.always;
//     super.initState();
//   }
//
//   @override
//   void didUpdateWidget(DSSearch oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     if (widget.controller != oldWidget.controller) {
//       if (oldWidget.controller != null) {
//         _controller.dispose();
//       }
//       if (widget.controller != null) {
//         _controller = widget.controller!;
//       }
//     }
//     if (widget.focusNode != oldWidget.focusNode) {
//       if (oldWidget.focusNode != null) {
//         _focusNode.removeListener(_handleFocusChange);
//       }
//       if (widget.focusNode != null) {
//         _focusNode = widget.focusNode!;
//         _focusNode.addListener(_handleFocusChange);
//       }
//     }
//     if (widget.value != oldWidget.value) {
//       _controller.text = widget.value;
//     }
//   }
//
//   /// 销毁
//   @override
//   void dispose() {
//     _controller.dispose();
//     _focusNode.removeListener(_handleFocusChange);
//     _focusNode.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final _styles = widget._styles;
//     return DSRow(
//       styles: _styles.getContainerStyles(
//         background: widget.background,
//       ),
//       children: [
//         DSCol(
//           children: [renderInput()],
//         ),
//         if (widget.showAction)
//           DSTouchable(
//             styles: _styles.getActionContainerStyles(),
//             onPress: handleCancel,
//             children: [
//               if (widget.actionWidget != null)
//                 widget.actionWidget!
//               else
//                 DSTextView(
//                   text: widget.actionText,
//                   styles: _styles.getActionTextStyles(
//                     error: widget.error,
//                   ),
//                 ),
//             ],
//           )
//       ],
//     );
//   }
//
//   /// 输入框对齐方式
//   TextAlign get _inputTextAlign {
//     late TextAlign textAlign;
//     switch (widget.inputAlign) {
//       case DSSearchInputAlign.left:
//         textAlign = TextAlign.left;
//         break;
//       case DSSearchInputAlign.center:
//         textAlign = TextAlign.center;
//         break;
//       case DSSearchInputAlign.right:
//         textAlign = TextAlign.right;
//         break;
//       default:
//         textAlign = TextAlign.left;
//         break;
//     }
//     return textAlign;
//   }
//
//   /// 输入框
//   Widget renderInput() {
//     final _styles = widget._styles;
//     final themeConfig = _styles.themeConfig;
//     final activeTheme = _styles.activeTheme;
//     return DSRow(
//       styles: _styles.getInputContainerStyles(
//         shape: widget.shape,
//       ),
//       children: [
//         if (widget.labelWidget != null || widget.label != null)
//           DSView(
//             styles: _styles.getLabelContainerStyles(),
//             children: [
//               if (widget.labelWidget != null)
//                 widget.labelWidget!
//               else if (widget.label != null)
//                 DSTextView(
//                   text: widget.label,
//                   styles: _styles.getLabelTextStyles(
//                     error: widget.error,
//                   ),
//                 ),
//             ],
//           ),
//         if (widget.leftWidget != null)
//           DSView(
//             styles: _styles.getLeftIconStyles(),
//             children: [
//               widget.leftWidget!,
//             ],
//           )
//         else
//           DSIcon(
//             widget.leftIcon,
//             color: widget.error
//                 ? themeConfig.colors.red
//                 : activeTheme.searchLeftIconColor,
//             styles: _styles.getLeftIconStyles(),
//           ),
//         DSCol(
//           styles: _styles.getInputStyles(),
//           children: [
//             TextField(
//               controller: _controller,
//               focusNode: _focusNode,
//               textInputAction: TextInputAction.search,
//               textAlign: _inputTextAlign,
//               readOnly: widget.readonly,
//               enabled: !widget.disabled,
//               autofocus: widget.autofocus,
//               style: TextStyle(
//                 color: widget.error
//                     ? themeConfig.colors.red
//                     : themeConfig.base.textColor,
//                 fontSize: themeConfig.base.fontSizeMd,
//               ),
//               decoration: InputDecoration(
//                 isDense: true,
//                 contentPadding: EdgeInsets.symmetric(
//                   horizontal: activeTheme.searchPadding,
//                 ),
//                 hintText: widget.placeholder,
//                 hintStyle: TextStyle(
//                   color: widget.error
//                       ? themeConfig.colors.red
//                       : themeConfig.colors.gray_4,
//                   fontSize: themeConfig.base.fontSizeMd,
//                 ),
//                 errorStyle: TextStyle(
//                   color: themeConfig.colors.red,
//                   fontSize: themeConfig.base.fontSizeMd,
//                 ),
//                 counterText: "",
//                 border: InputBorder.none,
//               ),
//               maxLength: widget.maxLength,
//               cursorColor: themeConfig.colors.primary,
//               cursorWidth: 1.0,
//               onSubmitted: handleSubmitted,
//               onChanged: handleChanged,
//             )
//           ],
//         ),
//         if (_clear)
//           if (widget.clearWidget != null)
//             DSTouchable(
//               styles: _styles.getClearIconStyles(),
//               onPress: handleClear,
//               children: [
//                 widget.clearWidget!,
//               ],
//             )
//           else
//             DSIcon(
//               widget.clearIcon,
//               color: widget.error
//                   ? themeConfig.colors.red
//                   : themeConfig.colors.gray_3,
//               styles: _styles.getClearIconStyles(),
//               onPress: handleClear,
//             ),
//         if (widget.rightWidget != null)
//           DSView(
//             styles: _styles.getRightIconStyles(),
//             children: [
//               widget.rightWidget!,
//             ],
//           )
//         else if (widget.rightIcon != null)
//           DSIcon(
//             widget.rightIcon!,
//             color: widget.error
//                 ? themeConfig.colors.red
//                 : themeConfig.colors.gray_3,
//             styles: _styles.getRightIconStyles(),
//           ),
//       ],
//     );
//   }
//
//   /// 输入结束回调
//   void handleSubmitted(String value) {
//     if (widget.onSearch != null) {
//       widget.onSearch!(value);
//     }
//   }
//
//   /// 输入改变回调
//   void handleChanged(String value) {
//     if (widget.clearable) {
//       bool _nextClear = _clear;
//       if (widget.clearTrigger == DSSearchClearTrigger.focus && _focused) {
//         _nextClear = value != "";
//       }
//       if (_nextClear != _clear) {
//         setState(() {
//           _clear = _nextClear;
//         });
//       }
//     }
//     if (widget.onChanged != null) {
//       widget.onChanged!(value);
//     }
//   }
//
//   /// 清除回调
//   void handleClear() {
//     _controller.clear();
//     setState(() {
//       _clear = false;
//     });
//   }
//
//   /// 取消回调
//   void handleCancel() {
//     if (widget.onCancel != null) {
//       widget.onCancel!();
//     }
//     _focusNode.unfocus();
//     handleClear();
//   }
// }
