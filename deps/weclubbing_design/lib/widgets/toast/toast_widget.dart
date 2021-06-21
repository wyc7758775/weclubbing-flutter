part of 'toast.dart';

/// 轻提示
class DSToastWidget extends StatelessWidget {
  /// 构造
  const DSToastWidget({
    Key? key,
    required this.cancel,
    this.type = DSToastType.text,
    this.text,
    this.icon,
    this.loadingBuilder,
    this.padding,
    this.textStyle,
    this.toastThemeData,
  }) : super(key: key);

  /// 取消
  final DSOverlayFutureFunc cancel;

  /// 类型
  final DSToastType? type;

  /// 文本
  final String? text;

  /// 图标
  final IconData? icon;

  /// 加载构建
  final DSOverlayBuilder? loadingBuilder;

  /// 内边距
  final EdgeInsetsGeometry? padding;

  /// 文本样式
  final TextStyle? textStyle;

  /// 主题
  final DSToastThemeData? toastThemeData;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final _themeData = DSTheme.of(context);
        final _toastThemeData = DSToastTheme.of(context).merge(toastThemeData);
        final _textStyle = (_themeData.textThemeData.body ?? const TextStyle())
            .copyWith(
                fontSize: _toastThemeData.textFontSize,
                color: _toastThemeData.textColor)
            .merge(textStyle);
        final isIconType = type != DSToastType.text || icon != null;
        IconData? _icon = icon;
        Widget? _iconWidget;
        if (isIconType && _icon == null) {
          switch (type!) {
            case DSToastType.text:
              break;
            case DSToastType.loading:
              if (loadingBuilder != null) {
                _iconWidget = loadingBuilder!(cancel);
              } else {
                _iconWidget = DSLoadingTheme(
                  data: DSLoadingThemeData(
                    loadingSize: _toastThemeData.iconSize,
                    loadingColor: _toastThemeData.iconColor,
                  ),
                  child: const DSLoading(type: DSLoadingType.circular),
                );
              }
              break;
            case DSToastType.success:
              _icon = Icons.check_circle_outline;
              break;
            case DSToastType.error:
              _icon = Icons.remove_circle_outline;
              break;
            case DSToastType.warn:
              _icon = Icons.error_outline;
              break;
            case DSToastType.network:
              _icon = Icons.wifi;
              break;
          }
        }
        if (_icon != null) {
          _iconWidget = DSIcon(
            _icon,
            size: _toastThemeData.iconSize,
            color: _toastThemeData.iconColor,
          );
        }
        return Container(
          width: isIconType ? _toastThemeData.iconTypeWidth : null,
          height: isIconType ? _toastThemeData.iconTypeHeight : null,
          constraints: !isIconType
              ? constraints.copyWith(
                  minWidth: _toastThemeData.textTypeMinWidth,
                  minHeight: _toastThemeData.textTypeMinHeight,
                  maxWidth: constraints.biggest.width *
                      (_toastThemeData.textTypeMaxWidthRatio ?? 1),
                )
              : null,
          padding: padding ??
              (isIconType
                  ? _toastThemeData.iconTypePadding
                  : _toastThemeData.textTypePadding),
          decoration: BoxDecoration(
            color: _toastThemeData.backgroundColor,
            borderRadius:
                BorderRadius.circular(_toastThemeData.borderRadius ?? 0),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_iconWidget != null) _iconWidget,
              if (_iconWidget != null)
                SizedBox(height: _toastThemeData.iconTextSpacer),
              DSText(
                data: text,
                style: _textStyle,
                textAlign: TextAlign.center,
                maxLines: isIconType ? 2 : 1,
                overflow: TextOverflow.clip,
              ),
            ],
          ),
        );
      },
    );
  }
}
