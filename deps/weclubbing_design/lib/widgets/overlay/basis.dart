part of 'overlay.dart';

///
typedef DSOverlayFutureFunc = Future<void> Function();

///
typedef DSOverlayPopTestFunc = bool Function();

///
typedef DSOverlayBuilder = Widget Function(DSOverlayFutureFunc onCancel);

///
typedef DSOverlayWrapWidget = Widget Function(
    DSOverlayFutureFunc onCancel, Widget widget);

///
typedef DSOverlayWrapAnimation = Widget Function(AnimationController controller,
    DSOverlayFutureFunc onCancel, Widget widget);

///
class DSOverlayTickerProviderImpl extends TickerProvider {
  @override
  Ticker createTicker(TickerCallback onTick) {
    return Ticker(onTick);
  }
}

/// 此枚举会决定 [DSOverlay] 对于物理返回键的处理方式
enum DSOverlayBackButtonBehavior {
  /// 不做任何处理
  none,

  /// 拦截此次点击事件
  ignore,

  /// 拦截此次点击事件,并把 [DSOverlay] 关闭
  close
}

/// 请不要调整顺序!!
/// 前面是主方向,后面是对齐比如
/// topLeft,就是希望在上面,并且左对齐目标
enum DSOverlayPreferDirection {
  ///
  topLeft,

  ///
  topCenter,

  ///
  topRight,

  ///
  bottomLeft,

  ///
  bottomCenter,

  ///
  bottomRight,

  ///
  leftTop,

  ///
  leftCenter,

  ///
  leftBottom,

  ///
  rightTop,

  ///
  rightCenter,

  ///
  rightBottom,
}

///
class DSOverlayDialogAction extends CupertinoDialogAction {
  ///
  DSOverlayDialogAction({
    Key? key,
    this.onPress,
    this.isDefault = false,
    this.isDestructive = false,
    required this.text,
  }) : super(
          key: key,
          onPressed: onPress,
          isDefaultAction: isDefault,
          isDestructiveAction: isDestructive,
          child: Text(text),
        );

  ///
  final VoidCallback? onPress;

  ///
  final bool isDefault;

  ///
  final bool isDestructive;

  ///
  final String text;

  /// 复制
  DSOverlayDialogAction copyWith({
    VoidCallback? onPress,
    bool? isDefault = false,
    bool? isDestructive = false,
    String? text,
  }) {
    return DSOverlayDialogAction(
      onPress: onPress ?? this.onPress,
      isDefault: isDefault ?? this.isDefault,
      isDestructive: isDestructive ?? this.isDestructive,
      text: text ?? this.text,
    );
  }

  /// 合并
  DSOverlayDialogAction merge(DSOverlayDialogAction? other) {
    return copyWith(
      onPress: other?.onPress,
      isDefault: other?.isDefault,
      isDestructive: other?.isDestructive,
      text: other?.text,
    );
  }
}
