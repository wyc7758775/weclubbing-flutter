import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

part 'auto_hide_keyboard_touch.dart';

void _hideKeyBoard() => FocusManager.instance.primaryFocus?.unfocus();

///
enum AutoHideKeyboardType {
  /// 全局监听点击事件
  global,

  /// 适合一个页面中只有一个输入框的情况
  single,

  /// 适合一个页面中有多个输入框的情况
  multi,
}

/// 点击空白处自动隐藏键盘
class AutoHideKeyboard extends StatefulWidget {
  ///
  const AutoHideKeyboard._(
    this._type, {
    required this.child,
    this.tag,
    Key? key,
  }) : super(key: key);

  ///
  factory AutoHideKeyboard({
    required Widget child,
    String tag = 'default',
  }) =>
      AutoHideKeyboard.multi(
        tag: tag,
        child: child,
      );

  /// 包裹住整个页面
  ///
  /// 此模式有一个缺陷，当点击输入框时会先收起键盘，然后重新唤起焦点
  ///
  /// 推荐使用[AutoHideKeyboard.single]或[AutoHideKeyboard.multi]
  factory AutoHideKeyboard.global({required Widget child}) =>
      AutoHideKeyboard._(
        AutoHideKeyboardType.global,
        child: child,
      );

  /// 包裹住输入框
  ///
  /// 适合一个页面中只有一个输入框的情况
  factory AutoHideKeyboard.single({required Widget child}) =>
      AutoHideKeyboard._(
        AutoHideKeyboardType.single,
        child: child,
      );

  /// 包裹住输入框
  ///
  /// 适合一个页面中有多个输入框的情况
  factory AutoHideKeyboard.multi(
          {required Widget child, String tag = 'default'}) =>
      AutoHideKeyboard._(
        AutoHideKeyboardType.multi,
        tag: tag,
        child: child,
      );

  ///
  final AutoHideKeyboardType _type;

  ///
  final Widget child;

  ///
  final String? tag;

  ///
  static final Map<String, List<BuildContext>> _multiInputContext = {};

  ///
  static void setInputContext(String tag, BuildContext context) {
    if (_multiInputContext[tag] == null) {
      _multiInputContext[tag] = [];
    }
    _multiInputContext[tag]!.add(context);
  }

  ///
  static void removeInputContext(String tag, BuildContext context) {
    _multiInputContext[tag]!.remove(context);
    if (_multiInputContext[tag]!.isEmpty) {
      _multiInputContext.remove(tag);
    }
  }

  ///
  static bool shouldHideKeyboard(
    BuildContext context,
    String tag,
    PointerEvent event,
  ) {
    bool tapInside(BuildContext context, PointerEvent event) {
      final renderObject = context.findRenderObject();
      if (renderObject is RenderBox) {
        final box = renderObject;
        final target = box.localToGlobal(Offset.zero) & box.size;
        return target.contains(event.position);
      }
      return false;
    }

    final _multiInputContexts = _multiInputContext[tag]!;
    return !_multiInputContexts.any((e) => e != context && tapInside(e, event));
  }

  @override
  State<AutoHideKeyboard> createState() => _AutoHideKeyboardState();
}

class _AutoHideKeyboardState extends State<AutoHideKeyboard> {
  @override
  void initState() {
    super.initState();
    if (widget._type == AutoHideKeyboardType.multi) {
      AutoHideKeyboard.setInputContext(widget.tag!, context);
    }
  }

  @override
  void dispose() {
    if (widget._type == AutoHideKeyboardType.multi) {
      AutoHideKeyboard.removeInputContext(widget.tag!, context);
    }
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant AutoHideKeyboard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget._type == AutoHideKeyboardType.multi) {
      AutoHideKeyboard.removeInputContext(oldWidget.tag!, context);
    }
    if (widget._type == AutoHideKeyboardType.multi) {
      AutoHideKeyboard.setInputContext(widget.tag!, context);
    }
  }

  @override
  Widget build(BuildContext context) {
    switch (widget._type) {
      case AutoHideKeyboardType.global:
        return AutoHideKeyboardTouch(
          onPanDown: (_, __) => _hideKeyBoard(),
          child: widget.child,
        );
      case AutoHideKeyboardType.single:
        return AutoHideKeyboardTouch(
          onPanDown: (_, inSide) {
            if (!inSide) _hideKeyBoard();
          },
          child: widget.child,
        );
      case AutoHideKeyboardType.multi:
        return AutoHideKeyboardTouch(
          onPanDown: (event, inSide) {
            if (!inSide &&
                AutoHideKeyboard.shouldHideKeyboard(
                  context,
                  widget.tag!,
                  event,
                )) {
              _hideKeyBoard();
            }
          },
          child: widget.child,
        );
      default:
        return widget.child;
    }
  }
}
