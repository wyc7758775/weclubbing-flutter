import 'dart:async';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import '../../theme/theme.dart';
import 'password_input_builder.dart';
import 'password_input_cursor.dart';
import 'password_input_decoration.dart';
import 'password_input_mask.dart';
import 'password_input_util.dart';

part 'password_input_theme.dart';

/// 密码输入框
class DSPasswordInput extends StatefulWidget {
  /// 构造
  const DSPasswordInput({
    Key? key,
    this.gutter = 0.0,
    this.mask = true,
    this.cursor,

    /// [TextField] props
    this.controller,
    this.focusNode,
    this.decoration,
    this.keyboardType = TextInputType.phone,
    this.textInputAction = TextInputAction.done,
    this.textCapitalization = TextCapitalization.none,
    this.toolbarOptions,
    this.autoFocus = false,
    this.autocorrect = false,
    this.maxLength = 6,
    this.maxLengthEnforcement,
    this.onChanged,
    this.onSubmitted,
    this.inputFormatters,
    this.enabled = true,
    this.autofillHints,
    this.enableInteractiveSelection = false,
  })  : assert(maxLength > 0),
        assert(gutter == null || gutter >= 0),
        super(key: key);

  /// 输入框格子之间的间距
  final double? gutter;

  /// 是否隐藏密码内容
  final bool mask;

  /// 光标
  final DSPasswordInputCursor? cursor;

  /// [TextField] props

  /// 控制器
  final TextEditingController? controller;

  /// 聚焦节点 [TextField.focusNode]
  final FocusNode? focusNode;

  /// 装饰
  final DSPasswordInputDecoration? decoration;

  /// 键盘类型 [TextField.keyboardType]
  final TextInputType keyboardType;

  /// 键盘动作 [TextField.textInputAction]
  final TextInputAction textInputAction;

  /// 文字大写 [TextField.textCapitalization]
  final TextCapitalization textCapitalization;

  /// 工具栏选项 [TextField.toolbarOptions]
  final ToolbarOptions? toolbarOptions;

  /// 自动聚焦 [TextField.autoFocus]
  final bool autoFocus;

  /// 自动更正 [TextField.autocorrect]
  final bool autocorrect;

  /// 最大长度
  final int maxLength;

  ///
  final MaxLengthEnforcement? maxLengthEnforcement;

  /// 变更回调 [TextField.onChanged]
  final ValueChanged<String>? onChanged;

  /// 完成回调 [TextField.onSubmitted]
  final ValueChanged<String>? onSubmitted;

  /// 输入格式化 [TextField.inputFormatters]
  final List<TextInputFormatter>? inputFormatters;

  /// 是否开启 [TextField.enabled]
  final bool enabled;

  /// 自动填充提示 [TextField.autofillHints]
  final Iterable<String>? autofillHints;

  /// 是否开启复制粘贴 [TextField.enableInteractiveSelection]
  final bool enableInteractiveSelection;

  @override
  _DSPasswordInputState createState() => _DSPasswordInputState();
}

class _DSPasswordInputState extends State<DSPasswordInput>
    with SingleTickerProviderStateMixin {
  /// 用户所看到的真实文本
  String _text = "";

  /// 控制器
  TextEditingController? _controller;

  /// 光标动画控制器
  AnimationController? _cursorFadeOpacityController;

  /// 光标通知
  final ValueNotifier<bool> _cursorVisibilityNotifier =
      ValueNotifier<bool>(true);

  /// 光标画笔
  _DSPasswordInputPainter? _painter;

  /// 光标计数器
  Timer? _cursorTimer;

  /// 光标是否显示
  bool _targetCursorVisibility = false;

  /// 光标颜色
  Color _cursorColor = Colors.transparent;

  /// 控制器
  TextEditingController? get _effectiveController =>
      widget.controller ?? (_controller ??= TextEditingController());

  /// 文本变更
  void _textChanged() {
    setState(() => _updateText());
  }

  /// 聚焦节点
  FocusNode? _focusNode;

  /// 聚焦节点
  FocusNode get _effectiveFocusNode =>
      widget.focusNode ?? (_focusNode ??= FocusNode());

  DSPasswordInputThemeData get _themeData => DSPasswordInputTheme.of(context);

  double get _gutter => widget.gutter ?? 0;

  DSPasswordInputDecoration get _decoration {
    late DSPasswordInputDecoration decoration;
    if (widget.decoration != null) {
      decoration = widget.decoration!;
    }
    final mask = widget.mask ? DSPasswordInputMask(showMaskText: true) : null;
    if (widget.decoration == null) {
      if (_gutter > 0) {
        decoration = DSPasswordInputBoxLooseDecoration(
          textStyle: _themeData.textStyle,
          strokeWidth: _themeData.borderWidth!,
          radius: Radius.circular(_themeData.borderRadius!),
          colorBuilder:
              DSPasswordInputFixedColorBuilder(_themeData.borderColor!),
          backgroundColorBuilder:
              DSPasswordInputFixedColorBuilder(_themeData.backgroundColor!),
          space: _gutter,
          mask: mask,
        );
      } else {
        decoration = DSPasswordInputBoxTightDecoration(
          textStyle: _themeData.textStyle,
          strokeWidth: _themeData.borderWidth!,
          radius: Radius.circular(_themeData.borderRadius!),
          colorBuilder:
              DSPasswordInputFixedColorBuilder(_themeData.borderColor!),
          backgroundColorBuilder:
              DSPasswordInputFixedColorBuilder(_themeData.backgroundColor!),
          mask: mask,
        );
      }
    }
    assert(decoration.hintText == null ||
        decoration.hintText!.length == widget.maxLength);
    assert(decoration is! DSPasswordInputSupportSpace ||
        (decoration is DSPasswordInputSupportSpace &&
                (decoration as DSPasswordInputSupportSpace).getSpaces == null ||
            (decoration as DSPasswordInputSupportSpace).getSpaces!.length ==
                widget.maxLength - 1));
    return decoration;
  }

  DSPasswordInputCursor get _cursor =>
      widget.cursor ??
      DSPasswordInputCursor(
        color: _themeData.cursorColor!,
        width: _themeData.cursorWidth!,
        height: _themeData.cursorHeight,
        fadeInDuration: _themeData.cursorFadeInDuration!,
        fadeOutDuration: _themeData.cursorFadeOutDuration!,
        fadeWaitForStartDuration: _themeData.cursorFadeWaitForStarDuration!,
        enabled: true,
      );

  /// 更新文本
  void _updateText() {
    if (_effectiveController!.text.runes.length > widget.maxLength) {
      _text = String.fromCharCodes(
          _effectiveController!.text.runes.take(widget.maxLength));
    } else {
      _text = _effectiveController!.text;
    }

    _decoration.notifyChange(_text);
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // 初始化
    if (mounted && _cursorFadeOpacityController == null) {
      _cursorFadeOpacityController =
          AnimationController(vsync: this, duration: _cursor.fadeOutDuration);
      _cursorFadeOpacityController!.addListener(_onCursorColorTick);
      _cursorVisibilityNotifier.value = _cursor.enabled;
      _effectiveFocusNode.addListener(_handleFocusChanged);
      _effectiveController!.addListener(_textChanged);
      _updateText();
      _startOrStopCursorTimerIfNeeded();
    }
  }

  @override
  void didUpdateWidget(DSPasswordInput oldWidget) {
    super.didUpdateWidget(oldWidget);

    // 控制器改变
    if (widget.controller != oldWidget.controller) {
      oldWidget.controller!.removeListener(_textChanged);
      widget.controller!.addListener(_textChanged);
      if (_text != widget.controller!.text) {
        _textChanged();
      }
    }

    // 聚焦改变
    if (widget.focusNode != oldWidget.focusNode) {
      oldWidget.focusNode?.removeListener(_handleFocusChanged);
      _effectiveFocusNode.addListener(_handleFocusChanged);
    }

    // 长度改变
    if (oldWidget.maxLength > widget.maxLength &&
        _text.runes.length > widget.maxLength) {
      setState(() {
        _text = _text.substring(0, widget.maxLength);
        _effectiveController!.text = _text;
        _effectiveController!.selection =
            TextSelection.collapsed(offset: _text.runes.length);
      });
    }

    _decoration.notifyChange(_text);
  }

  @override
  void dispose() {
    _effectiveController!.removeListener(_textChanged);
    _controller?.dispose();
    _controller = null;
    _cursorFadeOpacityController!.removeListener(_onCursorColorTick);
    _cursorFadeOpacityController = null;
    _effectiveFocusNode.removeListener(_handleFocusChanged);
    _focusNode?.dispose();
    _focusNode = null;
    _stopCursorTimer();
    super.dispose();
  }

  void _onCursorColorTick() {
    if (_cursor.enabled && _cursorFadeOpacityController != null) {
      _cursorColor =
          _cursor.color.withOpacity(_cursorFadeOpacityController!.value);
      _cursorVisibilityNotifier.value = _cursorFadeOpacityController!.value > 0;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    _painter = _DSPasswordInputPainter(
      text: _text,
      maxLength: widget.maxLength,
      decoration: _decoration,
      themeData: Theme.of(context),
      cursor: _cursor.copyWith(color: _cursorColor),
    );
    return CustomPaint(
      size: Size.fromHeight(_themeData.height!),
      foregroundPainter: _painter,
      child: TextField(
        controller: _effectiveController,
        focusNode: _effectiveFocusNode,
        decoration: InputDecoration(
          counterText: '',
          errorText: _decoration.errorText,
          errorStyle: _decoration.errorTextStyle,
          enabled: false,
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          focusedErrorBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
        ),
        keyboardType: widget.keyboardType,
        textInputAction: widget.textInputAction,
        textCapitalization: widget.textCapitalization,
        style: TextStyle(
          color: Colors.transparent,
          fontSize: platformMiniFontSize(),
        ),
        // strutStyle: widget.strutStyle,
        textAlign: TextAlign.center,
        // textAlignVertical: widget.TextAlignVertical,
        // textDirection: widget.textDirection,
        // readOnly: widget.readOnly,
        toolbarOptions: widget.toolbarOptions,
        showCursor: false,
        autofocus: widget.autoFocus,
        // obscuringCharacter: widget.obscuringCharacter,
        // obscureText: widget.obscureText,
        autocorrect: widget.autocorrect,
        // smartDashesType: widget.smartDashesType,
        // smartQuotesType: widget.smartQuotesType,
        // enableSuggestions: widget.enableSuggestions,
        // maxLines: widget.maxLines,
        // minLines: widget.minLines,
        // expands: widget.expands,
        maxLength: widget.maxLength,
        maxLengthEnforcement: widget.maxLengthEnforcement,
        onChanged: widget.onChanged,
        // onEditingComplete: widget.onEditingComplete,
        onSubmitted: widget.onSubmitted,
        // onAppPrivateCommand: widget.onAppPrivateCommand,
        inputFormatters: widget.inputFormatters,
        enabled: widget.enabled,
        // cursorWidth: widget.cursorWidth,
        // cursorHeight: widget.cursorHeight,
        // cursorRadius: widget.cursorRadius,
        // cursorColor: widget.cursorColor,
        // selectionHeightStyle: widget.selectionHeightStyle,
        // selectionWidthStyle: widget.selectionWidthStyle,
        // keyboardAppearance: widget.keyboardAppearance,
        // scrollPadding: widget.scrollPadding,
        // dragStartBehavior: widget.dragStartBehavior,
        enableInteractiveSelection: widget.enableInteractiveSelection,
        // selectionControls: widget.selectionControls,
        // onTap: widget.onTap,
        // mouseCursor: widget.mouseCursor,
        // buildCounter: widget.buildCounter,
        // scrollController: widget.scrollController,
        // scrollPhysics: widget.scrollPhysics,
        autofillHints: widget.autofillHints,
        // clipBehavior: widget.clipBehavior,
        // restorationId: widget.restorationId,
        // enableIMEPersonalizedLearning:
        //     widget.enableIMEPersonalizedLearning,
      ),
    );
  }

  void _cursorTick(Timer timer) {
    _targetCursorVisibility = !_targetCursorVisibility;
    final double targetOpacity = _targetCursorVisibility ? 1.0 : 0.0;
    _cursorFadeOpacityController?.animateTo(targetOpacity,
        curve: Curves.easeOut);
  }

  void _cursorWaitForStart(Timer timer) {
    assert(_cursor.fadeInDuration > _cursor.fadeOutDuration);
    _cursorTimer?.cancel();
    _cursorTimer = Timer.periodic(_cursor.fadeInDuration, _cursorTick);
  }

  void _startCursorTimer() {
    _targetCursorVisibility = true;
    _cursorFadeOpacityController?.value = 1.0;
    _cursorTimer =
        Timer.periodic(_cursor.fadeWaitForStartDuration, _cursorWaitForStart);
  }

  void _stopCursorTimer() {
    _cursorTimer?.cancel();
    _cursorTimer = null;
    _targetCursorVisibility = false;
    _cursorFadeOpacityController?.value = 0.0;
    if (EditableText.debugDeterministicCursor) {
      return;
    }
    _cursorFadeOpacityController?.stop();
    _cursorFadeOpacityController?.value = 0.0;
  }

  void _startOrStopCursorTimerIfNeeded() {
    if (_cursorTimer == null && _hasFocus && _value.selection.isCollapsed) {
      _startCursorTimer();
    } else if (_cursorTimer != null &&
        (!_hasFocus || !_value.selection.isCollapsed)) {
      _stopCursorTimer();
    }
  }

  bool get _hasFocus => _effectiveFocusNode.hasFocus;

  TextEditingValue get _value => _effectiveController!.value;

  void _handleFocusChanged() {
    _startOrStopCursorTimerIfNeeded();
  }
}

/// 密码输入 + 表单
class DSPasswordInputForm extends FormField<String> {
  /// 构造
  DSPasswordInputForm({
    Key? key,
    this.controller,
    String? initialValue,
    this.maxLength = 6,
    ValueChanged<String>? onSubmitted,
    DSPasswordInputDecoration decoration =
        const DSPasswordInputBoxLooseDecoration(
      colorBuilder: DSPasswordInputFixedColorBuilder(Colors.blue),
      backgroundColorBuilder: DSPasswordInputFixedColorBuilder(Colors.white),
    ),
    List<TextInputFormatter>? inputFormatters,
    TextInputType keyboardType = TextInputType.phone,
    FocusNode? focusNode,
    bool autoFocus = false,
    TextInputAction textInputAction = TextInputAction.done,
    bool enabled = true,
    AutovalidateMode autovalidateMode = AutovalidateMode.disabled,
    ValueChanged<String>? onChanged,
    TextCapitalization textCapitalization = TextCapitalization.none,
    bool autocorrect = false,
    bool enableInteractiveSelection = false,
    ToolbarOptions? toolbarOptions,
    Iterable<String>? autofillHints,
    DSPasswordInputCursor? cursor,

    /// 表单
    FormFieldSetter<String>? onSaved,
    FormFieldValidator<String>? validator,
  })  : assert(initialValue == null || controller == null),
        super(
            key: key,
            initialValue:
                controller != null ? controller.text : (initialValue ?? ''),
            onSaved: onSaved,
            validator: validator,
            autovalidateMode: autovalidateMode,
            enabled: enabled,
            builder: (FormFieldState<String> field) {
              return DSPasswordInput(
                maxLength: maxLength,
                onSubmitted: onSubmitted,
                decoration: decoration.copyWith(errorText: field.errorText),
                inputFormatters: inputFormatters,
                keyboardType: keyboardType,
                controller:
                    (field as _DSPasswordInputFormState)._effectiveController,
                focusNode: focusNode,
                autoFocus: autoFocus,
                textInputAction: textInputAction,
                enabled: enabled,
                onChanged: onChanged,
                textCapitalization: textCapitalization,
                enableInteractiveSelection: enableInteractiveSelection,
                autocorrect: autocorrect,
                toolbarOptions: toolbarOptions,
                autofillHints: autofillHints,
                cursor: cursor,
              );
            });

  /// 控制器
  final TextEditingController? controller;

  /// 最大长度
  final int maxLength;

  @override
  _DSPasswordInputFormState createState() => _DSPasswordInputFormState();
}

class _DSPasswordInputFormState extends FormFieldState<String> {
  TextEditingController? _controller;

  TextEditingController? get _effectiveController =>
      widget.controller ?? _controller;

  @override
  DSPasswordInputForm get widget => super.widget as DSPasswordInputForm;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _controller = TextEditingController(text: widget.initialValue);
    }
    _effectiveController!.addListener(_handleControllerChanged);
  }

  @override
  void didUpdateWidget(DSPasswordInputForm oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.controller == null && oldWidget.controller != null) {
      oldWidget.controller!.removeListener(_handleControllerChanged);
      _controller =
          TextEditingController.fromValue(oldWidget.controller!.value);
      _controller!.addListener(_handleControllerChanged);
    } else if (widget.controller != null && oldWidget.controller == null) {
      _controller!.removeListener(_handleControllerChanged);
      _controller = null;
      widget.controller!.addListener(_handleControllerChanged);
      if (value != widget.controller!.text) {
        _handleControllerChanged();
      }
    } else if (widget.controller != oldWidget.controller) {
      oldWidget.controller!.removeListener(_handleControllerChanged);
      widget.controller!.addListener(_handleControllerChanged);
    }

    if (oldWidget.maxLength > widget.maxLength &&
        value!.runes.length > widget.maxLength) {
      setState(() {
        setValue(value!.substring(0, widget.maxLength));
        _effectiveController!.text = value!;
        _effectiveController!.selection = TextSelection.collapsed(
          offset: value!.runes.length,
        );
      });
    }
  }

  @override
  void dispose() {
    _effectiveController!.removeListener(_handleControllerChanged);
    super.dispose();
  }

  @override
  void reset() {
    super.reset();
    setState(() {
      _effectiveController!.text = widget.initialValue!;
    });
  }

  @override
  void didChange(String? value) {
    if (value!.runes.length > widget.maxLength) {
      super.didChange(String.fromCharCodes(
        value.runes.take(widget.maxLength),
      ));
    } else {
      super.didChange(value);
    }
  }

  void _handleControllerChanged() {
    if (_effectiveController!.text != value) {
      didChange(_effectiveController!.text);
    }
  }
}

class _DSPasswordInputPainter extends CustomPainter {
  final String text;
  final int maxLength;
  final DSPasswordInputDecorationType type;
  final DSPasswordInputDecoration decoration;
  final ThemeData themeData;
  DSPasswordInputCursor? cursor;

  _DSPasswordInputPainter({
    required this.text,
    required this.maxLength,
    required DSPasswordInputDecoration decoration,
    this.type = DSPasswordInputDecorationType.boxTight,
    required this.themeData,
    this.cursor,
  }) : decoration = decoration.copyWith(
          textStyle: decoration.textStyle ?? themeData.textTheme.headline5,
          errorTextStyle: decoration.errorTextStyle ??
              themeData.textTheme.caption
                  ?.copyWith(color: themeData.errorColor),
          hintTextStyle: decoration.hintTextStyle ??
              themeData.textTheme.headline5
                  ?.copyWith(color: themeData.hintColor),
        );

  @override
  bool shouldRepaint(_DSPasswordInputPainter oldDelegate) =>
      oldDelegate != this;

  @override
  void paint(Canvas canvas, Size size) {
    decoration.draw(canvas, size, text, maxLength, cursor);
  }

  _DSPasswordInputPainter copyWith({
    String? text,
    int? maxLength,
    DSPasswordInputDecoration? decoration,
    DSPasswordInputDecorationType? type,
    ThemeData? themeData,
    DSPasswordInputCursor? cursor,
  }) =>
      _DSPasswordInputPainter(
        text: text ?? this.text,
        maxLength: maxLength ?? this.maxLength,
        decoration: decoration ?? this.decoration,
        type: type ?? this.type,
        themeData: themeData ?? this.themeData,
        cursor: cursor ?? this.cursor,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _DSPasswordInputPainter &&
          runtimeType == other.runtimeType &&
          text == other.text &&
          maxLength == other.maxLength &&
          type == other.type &&
          decoration == other.decoration &&
          themeData == other.themeData &&
          cursor == other.cursor;

  @override
  int get hashCode =>
      text.hashCode ^
      maxLength.hashCode ^
      type.hashCode ^
      decoration.hashCode ^
      themeData.hashCode ^
      cursor.hashCode;
}
