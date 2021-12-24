import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

part 'auto_hide_keyboard_commons.dart';
part 'auto_hide_keyboard_touch.dart';

const _defaultAutoHideKeyboardTag = 'defaultAutoHideKeyboardTag';

/// 隐藏键盘
void _hideKeyboard() => FocusManager.instance.primaryFocus?.unfocus();

/// 模式类型
enum _AutoHideKeyboardType {
  /// 全局监听点击事件
  global,

  /// 适合一个页面中只有一个输入框的情况
  single,

  /// 适合一个页面中有多个输入框的情况
  multi,
}

/// 点击空白处自动隐藏键盘
class AutoHideKeyboard extends StatefulWidget {
  /// 构造
  const AutoHideKeyboard._(
    this._type, {
    Key? key,
    bool? enabled,
    String? tag,
    required this.child,
  })  : tag = tag ?? _defaultAutoHideKeyboardTag,
        enabled = enabled ?? true,
        super(key: key);

  /// 包裹输入框
  ///
  /// 默认为 [AutoHideKeyboard.multi]
  ///
  factory AutoHideKeyboard({
    Key? key,
    bool? enabled,
    String? tag,
    required Widget child,
  }) =>
      AutoHideKeyboard.multi(
        key: key,
        enabled: enabled,
        tag: tag,
        child: child,
      );

  /// 包裹整个页面
  ///
  /// 注意
  ///
  /// 点击输入框时会先收起键盘，然后重新唤起焦点
  /// 如非必要，不适用该模式
  /// 推荐使用[AutoHideKeyboard.single] 或 [AutoHideKeyboard.multi]
  ///
  factory AutoHideKeyboard.global({
    Key? key,
    bool? enabled,
    required Widget child,
  }) =>
      AutoHideKeyboard._(
        _AutoHideKeyboardType.global,
        key: key,
        enabled: enabled,
        child: child,
      );

  /// 包裹输入框
  ///
  /// 适合一个页面中只有一个输入框的情况
  ///
  factory AutoHideKeyboard.single({
    Key? key,
    bool? enabled,
    required Widget child,
  }) =>
      AutoHideKeyboard._(
        _AutoHideKeyboardType.single,
        key: key,
        enabled: enabled,
        child: child,
      );

  /// 包裹输入框
  ///
  /// 适合一个页面中有多个输入框的情况
  ///
  factory AutoHideKeyboard.multi({
    Key? key,
    bool? enabled,
    String? tag,
    required Widget child,
  }) =>
      AutoHideKeyboard._(
        _AutoHideKeyboardType.multi,
        key: key,
        enabled: enabled,
        tag: tag,
        child: child,
      );

  /// 类型
  final _AutoHideKeyboardType _type;

  /// 是否开启
  final bool enabled;

  /// 标记
  final String tag;

  /// 子组件
  final Widget child;

  /// 上下文
  static final Map<String, List<BuildContext>?> _multiInputContext = {};

  /// 设置上下文
  static void setInputContext(String tag, BuildContext context) {
    if (_multiInputContext[tag] == null) {
      _multiInputContext[tag] = [];
    }
    _multiInputContext[tag]!.add(context);
  }

  /// 移除上下文
  static void removeInputContext(String tag, BuildContext context) {
    if (_multiInputContext[tag] == null) {
      return;
    }
    _multiInputContext[tag]!.remove(context);
    if (_multiInputContext[tag]!.isEmpty) {
      _multiInputContext.remove(tag);
    }
  }

  /// 返回是否需要隐藏键盘
  static bool shouldHideKeyboard(
    BuildContext context,
    String tag,
    PointerEvent event,
  ) {
    if (_multiInputContext[tag] == null) {
      return true;
    }
    final _multiInputContexts = _multiInputContext[tag]!;
    return !_multiInputContexts
        .any((e) => e != context && _tapInside(e, event));
  }

  ///
  static bool _tapInside(BuildContext context, PointerEvent event) {
    final renderObject = context.findRenderObject();
    if (renderObject is RenderBox) {
      final box = renderObject;
      final target = box.localToGlobal(Offset.zero) & box.size;
      return target.contains(event.position);
    }
    return false;
  }

  @override
  State<AutoHideKeyboard> createState() => _AutoHideKeyboardState();
}

class _AutoHideKeyboardState extends State<AutoHideKeyboard> {
  /// 是否开启
  bool get enabled => widget.enabled;

  /// 是否多输入框
  bool get isMulti => widget._type == _AutoHideKeyboardType.multi;

  @override
  void initState() {
    // 多输入框注册上下文
    if (enabled && isMulti) {
      AutoHideKeyboard.setInputContext(widget.tag, context);
    }
    super.initState();
  }

  @override
  void didUpdateWidget(covariant AutoHideKeyboard oldWidget) {
    super.didUpdateWidget(oldWidget);
    // 多输入框移除上下文
    if (oldWidget._type == _AutoHideKeyboardType.multi) {
      AutoHideKeyboard.removeInputContext(oldWidget.tag, context);
    }
    // 多输入框注册上下文
    if (enabled && isMulti) {
      AutoHideKeyboard.setInputContext(widget.tag, context);
    }
  }

  @override
  void dispose() {
    // 多输入框移除上下文
    if (isMulti) {
      AutoHideKeyboard.removeInputContext(widget.tag, context);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (enabled) {
      switch (widget._type) {
        case _AutoHideKeyboardType.global:
          return AutoHideKeyboardTouch(
            // 全局点击抬起时隐藏
            onPanDown: (_, __) => _hideKeyboard(),
            child: widget.child,
          );
        case _AutoHideKeyboardType.single:
          return AutoHideKeyboardTouch(
            // 单输入框点击非当前区域抬起时隐藏
            onPanDown: (_, inSide) {
              if (!inSide) _hideKeyboard();
            },
            child: widget.child,
          );
        case _AutoHideKeyboardType.multi:
          // 多输入框点击非当前区域抬起时隐藏
          return AutoHideKeyboardTouch(
            onPanDown: (event, inSide) {
              final _shouldHideKeyboard = !inSide &&
                  AutoHideKeyboard.shouldHideKeyboard(
                      context, widget.tag, event);
              if (_shouldHideKeyboard) {
                _hideKeyboard();
              }
            },
            child: widget.child,
          );
      }
    }
    return widget.child;
  }
}
