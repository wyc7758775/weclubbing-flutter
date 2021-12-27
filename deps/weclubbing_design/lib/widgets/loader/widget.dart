part of 'loader.dart';

/// 数据加载组件-视图组件
class DSLoaderWidget extends StatelessWidget {
  /// 构造
  const DSLoaderWidget({
    Key? key,
    this.loading = false,
    this.asset,
    this.text,
    this.reloadText,
    this.textStyle,
    this.reloadTextStyle,
    this.padding,
    this.onReload,
    this.builder,
  }) : super(key: key);

  /// 离线视图
  const DSLoaderWidget.offline({
    Key? key,
    String? asset,
    String? text,
    String? reloadText,
    this.textStyle,
    this.reloadTextStyle,
    this.padding,
    this.onReload,
  })  : loading = false,
        asset = asset ?? 'assets/images/loader_offline.png',
        text = text ?? '网络飞到外太空了',
        reloadText = reloadText ?? '重新加载',
        builder = null,
        super(key: key);

  /// 加载视图
  const DSLoaderWidget.loading({
    Key? key,
    this.builder,
  })  : loading = true,
        asset = null,
        text = null,
        reloadText = null,
        textStyle = null,
        reloadTextStyle = null,
        padding = null,
        onReload = null,
        super(key: key);

  /// 空视图
  const DSLoaderWidget.empty({
    Key? key,
    String? asset,
    String? text,
    String? reloadText,
    this.textStyle,
    this.reloadTextStyle,
    this.padding,
    this.onReload,
  })  : loading = false,
        asset = asset ?? 'assets/images/loader_empty.png',
        text = text ?? '空空如也',
        reloadText = reloadText ?? '重新加载',
        builder = null,
        super(key: key);

  /// 错误视图
  const DSLoaderWidget.error({
    Key? key,
    String? asset,
    String? text,
    String? reloadText,
    this.textStyle,
    this.reloadTextStyle,
    this.padding,
    this.onReload,
  })  : loading = false,
        asset = asset ?? 'assets/images/loader_error.png',
        text = text ?? '出错了',
        reloadText = reloadText ?? '重新加载',
        builder = null,
        super(key: key);

  /// 是否加载中
  final bool loading;

  /// 静态图片路径
  final String? asset;

  /// 文字
  final String? text;

  /// 重新加载文字
  final String? reloadText;

  /// 文字样式
  final TextStyle? textStyle;

  /// 重新加载文字样式
  final TextStyle? reloadTextStyle;

  /// 内边距
  final EdgeInsetsGeometry? padding;

  /// 重新加载回调
  final VoidCallback? onReload;

  /// 构建器
  final WidgetBuilder? builder;

  bool get _hasAsset => asset != null && asset!.isNotEmpty;

  bool get _hasText => text != null && text!.isNotEmpty;

  bool get _hasContent => _hasAsset || _hasText;

  bool get _hasBuilder => builder != null;

  @override
  Widget build(BuildContext context) {
    assert(loading || _hasContent || _hasBuilder);
    final _loader = DSLoader.of(context);
    final _textStyle = const TextStyle(color: Color(0xff323232), fontSize: 13)
        .merge(_loader?.parent.textStyle)
        .merge(textStyle)
        .adaptTextStyle;
    final _reloadTextStyle =
        const TextStyle(color: Color(0xFF2E6DFF), fontSize: 13)
            .merge(_loader?.parent.reloadTextStyle)
            .merge(reloadTextStyle)
            .adaptTextStyle;
    Widget? _widget;
    if (loading) {
      _widget = _loading;
    }
    if (_hasBuilder) {
      _widget = builder!(context);
    }
    return DefaultTextStyle(
      style: _textStyle,
      child: Container(
        padding: padding ?? const EdgeInsets.symmetric(vertical: 50),
        color: _loader?.parent.backgroundColor ?? Colors.transparent,
        alignment: Alignment.center,
        child: _widget ??
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_hasAsset)
                  DSImage.asset(
                    asset!,
                    width: 180,
                    height: 180,
                    package: 'weclubbing_design',
                  ),
                if (_hasContent) const SizedBox(height: 88),
                if (_hasText) Text(text!, style: _textStyle),
                const SizedBox(height: 10),
                if (reloadText != null)
                  GestureDetector(
                    onTap: () => _reload(context),
                    child: Text(reloadText!, style: _reloadTextStyle),
                  )
              ],
            ),
      ),
    );
  }

  Widget get _loading => const DSLoading(size: 24);

  /// 刷新
  void _reload(BuildContext context) {
    if (onReload != null) {
      onReload!();
      return;
    }
    DSLoader.of(context)?.state._reset();
  }
}
