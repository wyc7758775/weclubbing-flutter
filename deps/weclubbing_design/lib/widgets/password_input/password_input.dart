// import 'dart:async';
//
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
// import 'package:flutter/services.dart';
//
//
// import 'password_input_util.dart';
//
// /// 密码输入框
// class DSPasswordInput extends StatefulWidget {
//   /// 构造
//   const DSPasswordInput({
//     Key? key,
//     this.length = 6,
//     this.gutter,
//     this.mask = true,
//     this.onSubmitted,
//     this.decoration,
//     this.inputFormatters,
//     this.keyboardType = TextInputType.phone,
//     this.controller,
//     this.focusNode,
//     this.autoFocus = false,
//     this.textInputAction = TextInputAction.done,
//     this.enabled = true,
//     this.onChanged,
//     this.textCapitalization = TextCapitalization.none,
//     this.autocorrect = false,
//     this.enableInteractiveSelection = false,
//     this.toolbarOptions,
//     this.autofillHints,
//     this.cursor,
//     this.theme,
//     this.styles,
//   })  : assert(length > 0),
//         assert(gutter == null || gutter >= 0),
//         super(key: key);
//
//   /// 最大长度
//   final int length;
//
//   /// 输入框格子之间的间距
//   final double? gutter;
//
//   /// 是否隐藏密码内容
//   final bool mask;
//
//   /// 完成回调 [TextField.onSubmitted]
//   final ValueChanged<String>? onSubmitted;
//
//   /// 装饰
//   final DSPasswordInputDecoration? decoration;
//
//   /// 输入格式化 [TextField.inputFormatters]
//   final List<TextInputFormatter>? inputFormatters;
//
//   /// 键盘类型 [TextField.keyboardType]
//   final TextInputType keyboardType;
//
//   /// 控制器
//   final TextEditingController? controller;
//
//   /// 自动聚焦 [TextField.autoFocus]
//   final bool autoFocus;
//
//   /// 聚焦节点 [TextField.focusNode]
//   final FocusNode? focusNode;
//
//   /// 键盘动作 [TextField.textInputAction]
//   final TextInputAction textInputAction;
//
//   /// 是否开启 [TextField.enabled]
//   final bool enabled;
//
//   /// 变更回调 [TextField.onChanged]
//   final ValueChanged<String>? onChanged;
//
//   /// 文字大写 [TextField.textCapitalization]
//   final TextCapitalization textCapitalization;
//
//   /// 自动更正 [TextField.autocorrect]
//   final bool autocorrect;
//
//   /// 是否开启复制粘贴 [TextField.enableInteractiveSelection]
//   final bool enableInteractiveSelection;
//
//   /// 工具栏选项 [TextField.toolbarOptions]
//   final ToolbarOptions? toolbarOptions;
//
//   /// 自动填充提示 [TextField.autofillHints]
//   final Iterable<String>? autofillHints;
//
//   /// 光标
//   final DSPasswordInputCursor? cursor;
//
//   /// 自定义主题
//   final DSPasswordInputTheme? theme;
//
//   /// 自定义样式
//   final DSPasswordInputStyles? styles;
//
//   /// 当前组件样式(Null Safety)
//   DSPasswordInputStyles get _styles =>
//       styles ?? DSPasswordInputStyles(theme: theme);
//
//   @override
//   State createState() {
//     return _DSPasswordInputState();
//   }
// }
//
// class _DSPasswordInputState extends State<DSPasswordInput>
//     with SingleTickerProviderStateMixin {
//   /// 用户所看到的真实文本
//   String _text = "";
//
//   /// 控制器
//   TextEditingController? _controller;
//
//   /// 光标动画控制器
//   late AnimationController _cursorFadeOpacityController;
//
//   /// 光标通知
//   final ValueNotifier<bool> _cursorVisibilityNotifier =
//       ValueNotifier<bool>(true);
//
//   /// 光标画笔
//   late _DSPasswordInputPainter _painter;
//
//   /// 光标计数器
//   Timer? _cursorTimer;
//
//   /// 光标是否显示
//   bool _targetCursorVisibility = false;
//
//   /// 光标颜色
//   Color _cursorColor = Colors.transparent;
//
//   /// 控制器
//   TextEditingController? get _effectiveController =>
//       widget.controller ?? _controller;
//
//   /// 文本变更
//   void _textChanged() {
//     setState(() => _updateText());
//   }
//
//   /// 聚焦节点
//   FocusNode? _focusNode;
//
//   /// 聚焦节点
//   FocusNode get _effectiveFocusNode =>
//       widget.focusNode ?? (_focusNode ??= FocusNode());
//
//   double get _gutter =>
//       widget.gutter ?? widget._styles.activeTheme.passwordInputGutter;
//
//   DSPasswordInputDecoration get _decoration {
//     final mask = widget.mask
//         ? DSPasswordInputMask(
//             showMaskText: true,
//           )
//         : null;
//     final DSPasswordInputDecoration boxLooseDecoration =
//         DSPasswordInputBoxLooseDecoration(
//       textStyle: widget._styles.themeConfig.textStyles.t6.merge(
//         widget._styles.getTextStyles().nativeTextStyle,
//       ),
//       strokeWidth: widget._styles.activeTheme.passwordInputBorderWidth,
//       radius: Radius.circular(
//         widget._styles.activeTheme.passwordInputBorderRadius,
//       ),
//       colorBuilder: FixedColorBuilder(
//         widget._styles.activeTheme.passwordInputBorderColor,
//       ),
//       backgroundColorBuilder: FixedColorBuilder(
//         widget._styles.activeTheme.passwordInputBackgroundColor,
//       ),
//       space: _gutter,
//       mask: mask,
//     );
//     final DSPasswordInputDecoration boxTightDecoration =
//         DSPasswordInputBoxTightDecoration(
//       textStyle: widget._styles.themeConfig.textStyles.t6.merge(
//         widget._styles.getTextStyles().nativeTextStyle,
//       ),
//       strokeWidth: widget._styles.activeTheme.passwordInputBorderWidth,
//       radius: Radius.circular(
//         widget._styles.activeTheme.passwordInputBorderRadius,
//       ),
//       colorBuilder: FixedColorBuilder(
//         widget._styles.activeTheme.passwordInputBorderColor,
//       ),
//       backgroundColorBuilder: FixedColorBuilder(
//         widget._styles.activeTheme.passwordInputBackgroundColor,
//       ),
//       mask: mask,
//     );
//     final decoration = widget.decoration ??
//         (_gutter > 0 ? boxLooseDecoration : boxTightDecoration);
//     assert(decoration.hintText == null ||
//         decoration.hintText!.length == widget.length);
//     assert(decoration is! DSPasswordInputSupportSpace ||
//         (decoration is DSPasswordInputSupportSpace &&
//                 (decoration as DSPasswordInputSupportSpace).getSpaces == null ||
//             (decoration as DSPasswordInputSupportSpace).getSpaces!.length ==
//                 widget.length - 1));
//     return decoration;
//   }
//
//   DSPasswordInputCursor get _cursor =>
//       widget.cursor ??
//       DSPasswordInputCursor(
//         color: widget._styles.activeTheme.passwordInputCursorColor,
//         width: widget._styles.activeTheme.passwordInputCursorWidth,
//         height: widget._styles.activeTheme.passwordInputCursorHeight,
//         fadeInDuration: Duration(
//           milliseconds:
//               widget._styles.activeTheme.passwordInputCursorFadeInDuration,
//         ),
//         fadeOutDuration: Duration(
//           milliseconds:
//               widget._styles.activeTheme.passwordInputCursorFadeOutDuration,
//         ),
//         fadeWaitForStartDuration: Duration(
//           milliseconds: widget
//               ._styles.activeTheme.passwordInputCursorFadeWaitForStarDuration,
//         ),
//         enabled: true,
//       );
//
//   /// 更新文本
//   void _updateText() {
//     if (_effectiveController!.text.runes.length > widget.length) {
//       _text = String.fromCharCodes(
//           _effectiveController!.text.runes.take(widget.length));
//     } else {
//       _text = _effectiveController!.text;
//     }
//
//     _decoration.notifyChange(_text);
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     _cursorFadeOpacityController =
//         AnimationController(vsync: this, duration: _cursor.fadeOutDuration);
//     _cursorFadeOpacityController.addListener(_onCursorColorTick);
//     _cursorVisibilityNotifier.value = _cursor.enabled;
//     _effectiveFocusNode.addListener(_handleFocusChanged);
//     if (widget.controller == null) {
//       _controller = TextEditingController();
//     }
//     _effectiveController!.addListener(_textChanged);
//     _updateText();
//     _startOrStopCursorTimerIfNeeded();
//   }
//
//   void _onCursorColorTick() {
//     if (_cursor.enabled) {
//       _cursorColor =
//           _cursor.color.withOpacity(_cursorFadeOpacityController.value);
//       _cursorVisibilityNotifier.value = _cursorFadeOpacityController.value > 0;
//       setState(() {});
//     }
//   }
//
//   @override
//   void dispose() {
//     _effectiveController!.removeListener(_textChanged);
//     _cursorFadeOpacityController.removeListener(_onCursorColorTick);
//     _stopCursorTimer();
//     _effectiveFocusNode.removeListener(_handleFocusChanged);
//     super.dispose();
//   }
//
//   @override
//   void didUpdateWidget(DSPasswordInput oldWidget) {
//     super.didUpdateWidget(oldWidget);
//
//     if (widget.controller == null && oldWidget.controller != null) {
//       oldWidget.controller!.removeListener(_textChanged);
//       _controller =
//           TextEditingController.fromValue(oldWidget.controller!.value);
//       _controller!.addListener(_textChanged);
//     } else if (widget.controller != null && oldWidget.controller == null) {
//       _controller!.removeListener(_textChanged);
//       _controller = null;
//       widget.controller!.addListener(_textChanged);
//       if (_text != widget.controller!.text) {
//         _textChanged();
//       }
//     } else if (widget.controller != oldWidget.controller) {
//       oldWidget.controller!.removeListener(_textChanged);
//       widget.controller!.addListener(_textChanged);
//     }
//
//     if (_effectiveFocusNode != oldWidget.focusNode) {
//       oldWidget.focusNode?.removeListener(_handleFocusChanged);
//       _effectiveFocusNode.addListener(_handleFocusChanged);
//     }
//
//     if (oldWidget.length > widget.length &&
//         _text.runes.length > widget.length) {
//       setState(() {
//         _text = _text.substring(0, widget.length);
//         _effectiveController!.text = _text;
//         _effectiveController!.selection =
//             TextSelection.collapsed(offset: _text.runes.length);
//       });
//     }
//
//     _decoration.notifyChange(_text);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     _painter = _DSPasswordInputPainter(
//       text: _text,
//       length: widget.length,
//       decoration: _decoration,
//       themeData: Theme.of(context),
//       cursor: _cursor.copyWith(color: _cursorColor),
//     );
//     return DSRow(
//       children: [
//         DSCol(
//           children: [
//             CustomPaint(
//               foregroundPainter: _painter,
//               child: TextField(
//                 controller: _effectiveController,
//                 style: TextStyle(
//                   color: Colors.transparent,
//                   fontSize: platformMiniFontSize(),
//                 ),
//                 showCursor: false,
//                 autofillHints: widget.autofillHints,
//                 autocorrect: widget.autocorrect,
//                 textAlign: TextAlign.center,
//                 toolbarOptions: widget.toolbarOptions,
//                 enableInteractiveSelection: widget.enableInteractiveSelection,
//                 maxLength: widget.length,
//                 onSubmitted: widget.onSubmitted,
//                 keyboardType: widget.keyboardType,
//                 inputFormatters: widget.inputFormatters,
//                 focusNode: _effectiveFocusNode,
//                 autofocus: widget.autoFocus,
//                 textInputAction: widget.textInputAction,
//                 onChanged: widget.onChanged,
//                 enabled: widget.enabled,
//                 textCapitalization: widget.textCapitalization,
//                 decoration: InputDecoration(
//                   counterText: '',
//                   errorText: _decoration.errorText,
//                   errorStyle: _decoration.errorTextStyle,
//                   enabled: false,
//                   border: InputBorder.none,
//                   focusedBorder: InputBorder.none,
//                   enabledBorder: InputBorder.none,
//                   errorBorder: InputBorder.none,
//                   focusedErrorBorder: InputBorder.none,
//                   disabledBorder: InputBorder.none,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
//
//   void _cursorTick(Timer timer) {
//     _targetCursorVisibility = !_targetCursorVisibility;
//     final double targetOpacity = _targetCursorVisibility ? 1.0 : 0.0;
//     _cursorFadeOpacityController.animateTo(targetOpacity,
//         curve: Curves.easeOut);
//   }
//
//   void _cursorWaitForStart(Timer timer) {
//     assert(_cursor.fadeInDuration > _cursor.fadeOutDuration);
//     _cursorTimer?.cancel();
//     _cursorTimer = Timer.periodic(_cursor.fadeInDuration, _cursorTick);
//   }
//
//   void _startCursorTimer() {
//     _targetCursorVisibility = true;
//     _cursorFadeOpacityController.value = 1.0;
//     _cursorTimer =
//         Timer.periodic(_cursor.fadeWaitForStartDuration, _cursorWaitForStart);
//   }
//
//   void _stopCursorTimer() {
//     _cursorTimer?.cancel();
//     _cursorTimer = null;
//     _targetCursorVisibility = false;
//     _cursorFadeOpacityController.value = 0.0;
//     if (EditableText.debugDeterministicCursor) return;
//     _cursorFadeOpacityController.stop();
//     _cursorFadeOpacityController.value = 0.0;
//   }
//
//   void _startOrStopCursorTimerIfNeeded() {
//     if (_cursorTimer == null && _hasFocus && _value.selection.isCollapsed) {
//       _startCursorTimer();
//     } else if (_cursorTimer != null &&
//         (!_hasFocus || !_value.selection.isCollapsed)) _stopCursorTimer();
//   }
//
//   bool get _hasFocus => _effectiveFocusNode.hasFocus;
//
//   TextEditingValue get _value => _effectiveController!.value;
//
//   void _handleFocusChanged() {
//     _startOrStopCursorTimerIfNeeded();
//   }
// }
//
// /// 密码输入 + 表单
// class DSPasswordInputForm extends FormField<String> {
//   /// 构造
//   DSPasswordInputForm({
//     Key? key,
//     this.controller,
//     String? initialValue,
//     this.length = 6,
//     ValueChanged<String>? onSubmitted,
//     DSPasswordInputDecoration decoration =
//         const DSPasswordInputBoxLooseDecoration(
//       colorBuilder: FixedColorBuilder(Colors.blue),
//       backgroundColorBuilder: FixedColorBuilder(Colors.white),
//     ),
//     List<TextInputFormatter>? inputFormatters,
//     TextInputType keyboardType = TextInputType.phone,
//     FocusNode? focusNode,
//     bool autoFocus = false,
//     TextInputAction textInputAction = TextInputAction.done,
//     bool enabled = true,
//     AutovalidateMode autovalidateMode = AutovalidateMode.disabled,
//     ValueChanged<String>? onChanged,
//     TextCapitalization textCapitalization = TextCapitalization.none,
//     bool autocorrect = false,
//     bool enableInteractiveSelection = false,
//     ToolbarOptions? toolbarOptions,
//     Iterable<String>? autofillHints,
//     DSPasswordInputCursor? cursor,
//
//     /// 表单
//     FormFieldSetter<String>? onSaved,
//     FormFieldValidator<String>? validator,
//   })  : assert(initialValue == null || controller == null),
//         super(
//             key: key,
//             initialValue:
//                 controller != null ? controller.text : (initialValue ?? ''),
//             onSaved: onSaved,
//             validator: validator,
//             autovalidateMode: autovalidateMode,
//             enabled: enabled,
//             builder: (FormFieldState<String> field) {
//               return DSPasswordInput(
//                 length: length,
//                 onSubmitted: onSubmitted,
//                 decoration: decoration.copyWith(errorText: field.errorText),
//                 inputFormatters: inputFormatters,
//                 keyboardType: keyboardType,
//                 controller:
//                     (field as _DSPasswordInputFormState)._effectiveController,
//                 focusNode: focusNode,
//                 autoFocus: autoFocus,
//                 textInputAction: textInputAction,
//                 enabled: enabled,
//                 onChanged: onChanged,
//                 textCapitalization: textCapitalization,
//                 enableInteractiveSelection: enableInteractiveSelection,
//                 autocorrect: autocorrect,
//                 toolbarOptions: toolbarOptions,
//                 autofillHints: autofillHints,
//                 cursor: cursor,
//               );
//             });
//
//   /// 控制器
//   final TextEditingController? controller;
//
//   /// 最大长度
//   final int length;
//
//   @override
//   _DSPasswordInputFormState createState() => _DSPasswordInputFormState();
// }
//
// class _DSPasswordInputFormState extends FormFieldState<String> {
//   TextEditingController? _controller;
//
//   TextEditingController? get _effectiveController =>
//       widget.controller ?? _controller;
//
//   @override
//   DSPasswordInputForm get widget => super.widget as DSPasswordInputForm;
//
//   @override
//   void initState() {
//     super.initState();
//     if (widget.controller == null) {
//       _controller = TextEditingController(text: widget.initialValue);
//     }
//     _effectiveController!.addListener(_handleControllerChanged);
//   }
//
//   @override
//   void didUpdateWidget(DSPasswordInputForm oldWidget) {
//     super.didUpdateWidget(oldWidget);
//
//     if (widget.controller == null && oldWidget.controller != null) {
//       oldWidget.controller!.removeListener(_handleControllerChanged);
//       _controller =
//           TextEditingController.fromValue(oldWidget.controller!.value);
//       _controller!.addListener(_handleControllerChanged);
//     } else if (widget.controller != null && oldWidget.controller == null) {
//       _controller!.removeListener(_handleControllerChanged);
//       _controller = null;
//       widget.controller!.addListener(_handleControllerChanged);
//       if (value != widget.controller!.text) {
//         _handleControllerChanged();
//       }
//     } else if (widget.controller != oldWidget.controller) {
//       oldWidget.controller!.removeListener(_handleControllerChanged);
//       widget.controller!.addListener(_handleControllerChanged);
//     }
//
//     if (oldWidget.length > widget.length &&
//         value!.runes.length > widget.length) {
//       setState(() {
//         setValue(value!.substring(0, widget.length));
//         _effectiveController!.text = value!;
//         _effectiveController!.selection = TextSelection.collapsed(
//           offset: value!.runes.length,
//         );
//       });
//     }
//   }
//
//   @override
//   void dispose() {
//     _effectiveController!.removeListener(_handleControllerChanged);
//     super.dispose();
//   }
//
//   @override
//   void reset() {
//     super.reset();
//     setState(() {
//       _effectiveController!.text = widget.initialValue!;
//     });
//   }
//
//   @override
//   void didChange(String? value) {
//     if (value!.runes.length > widget.length) {
//       super.didChange(String.fromCharCodes(
//         value.runes.take(widget.length),
//       ));
//     } else {
//       super.didChange(value);
//     }
//   }
//
//   void _handleControllerChanged() {
//     if (_effectiveController!.text != value) {
//       didChange(_effectiveController!.text);
//     }
//   }
// }
//
// class _DSPasswordInputPainter extends CustomPainter {
//   final String text;
//   final int length;
//   final DSPasswordInputDecorationType type;
//   final DSPasswordInputDecoration decoration;
//   final ThemeData themeData;
//   DSPasswordInputCursor? cursor;
//
//   _DSPasswordInputPainter({
//     required this.text,
//     required this.length,
//     required DSPasswordInputDecoration decoration,
//     this.type = DSPasswordInputDecorationType.boxTight,
//     required this.themeData,
//     this.cursor,
//   }) : decoration = decoration.copyWith(
//           textStyle: decoration.textStyle ?? themeData.textTheme.headline5,
//           errorTextStyle: decoration.errorTextStyle ??
//               themeData.textTheme.caption
//                   ?.copyWith(color: themeData.errorColor),
//           hintTextStyle: decoration.hintTextStyle ??
//               themeData.textTheme.headline5
//                   ?.copyWith(color: themeData.hintColor),
//         );
//
//   @override
//   bool shouldRepaint(_DSPasswordInputPainter oldDelegate) =>
//       oldDelegate != this;
//
//   @override
//   void paint(Canvas canvas, Size size) {
//     decoration.draw(canvas, size, text, length, cursor);
//   }
//
//   _DSPasswordInputPainter copyWith({
//     String? text,
//     int? length,
//     DSPasswordInputDecoration? decoration,
//     DSPasswordInputDecorationType? type,
//     ThemeData? themeData,
//     DSPasswordInputCursor? cursor,
//   }) =>
//       _DSPasswordInputPainter(
//         text: text ?? this.text,
//         length: length ?? this.length,
//         decoration: decoration ?? this.decoration,
//         type: type ?? this.type,
//         themeData: themeData ?? this.themeData,
//         cursor: cursor ?? this.cursor,
//       );
//
//   @override
//   bool operator ==(Object other) =>
//       identical(this, other) ||
//       other is _DSPasswordInputPainter &&
//           runtimeType == other.runtimeType &&
//           text == other.text &&
//           length == other.length &&
//           type == other.type &&
//           decoration == other.decoration &&
//           themeData == other.themeData &&
//           cursor == other.cursor;
//
//   @override
//   int get hashCode =>
//       text.hashCode ^
//       length.hashCode ^
//       type.hashCode ^
//       decoration.hashCode ^
//       themeData.hashCode ^
//       cursor.hashCode;
// }
