/// 隐藏文本
class DSPasswordInputMask {
  /// 换行符
  static const _wrapLine = '\n';

  /// 构造
  DSPasswordInputMask({
    this.showMaskText = false,
    this.maskText = '•',
  })  : assert(maskText.isNotEmpty),
        assert(!maskText.contains(_wrapLine));

  /// 是否隐藏文本
  final bool showMaskText;

  /// 隐藏文本内容
  final String maskText;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DSPasswordInputMask &&
          runtimeType == other.runtimeType &&
          showMaskText == other.showMaskText &&
          maskText == other.maskText;

  @override
  int get hashCode => showMaskText.hashCode ^ maskText.hashCode;

  @override
  String toString() {
    return 'mask{isTextObscure: $showMaskText, obscureText: $maskText}';
  }
}
