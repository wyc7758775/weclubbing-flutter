part of 'weclubbing_theme.dart';

/// 屏幕适配器
class WBAdapterWidget extends StatelessWidget {
  /// 构造
  const WBAdapterWidget({
    Key? key,
    this.design,
    this.autoTextSize = true,
    required this.child,
  }) : super(key: key);

  /// 设计稿尺寸(pt/dp)
  final WBDesign? design;

  /// 是否随系统字体大小
  final bool autoTextSize;

  /// 渲染
  final Widget child;

  /// 渲染，监听设备尺寸、方向变化
  @override
  Widget build(_) {
    /// 屏幕方向监听
    return LayoutBuilder(builder: (_, __) {
      return OrientationBuilder(
        builder: (context, orientation) {
          final _adapter = WBAdapter.init(
            context,
            orientation,
            design: design,
          );

          EdgeInsets viewInsets = MediaQuery.of(context).viewInsets;
          EdgeInsets padding = MediaQuery.of(context).padding;
          EdgeInsets viewPadding = MediaQuery.of(context).viewPadding;
          final adapterTextScaleFactor =
              autoTextSize ? MediaQuery.of(context).textScaleFactor : 1.0;
          final adapterViewInsets = EdgeInsets.fromLTRB(
            viewInsets.left,
            _adapter.getRealSize(viewInsets.top),
            viewInsets.right,
            _adapter.getRealSize(viewInsets.bottom),
          );
          final adapterPadding = EdgeInsets.fromLTRB(
            padding.left,
            _adapter.getRealSize(padding.top),
            padding.right,
            _adapter.getRealSize(padding.bottom),
          );
          final adapterViewPadding = EdgeInsets.fromLTRB(
            viewPadding.left,
            _adapter.getRealSize(viewPadding.top),
            viewPadding.right,
            _adapter.getRealSize(viewPadding.bottom),
          );
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              size: WBAdapter().adaptScreenSize,
              devicePixelRatio: WBAdapter().adaptScreenDevicePixelRatio,
              textScaleFactor: adapterTextScaleFactor,
              viewInsets: adapterViewInsets,
              padding: adapterPadding,
              viewPadding: adapterViewPadding,
            ),
            child: child,
          );
        },
      );
    });
  }
}
