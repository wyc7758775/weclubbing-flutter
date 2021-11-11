part of 'screen_adapter.dart';

///
class ScreenAdapterUtil {
  static double _devicePixelRatio = 3.0;

  static double _screenWidth = 375.0;

  static double _screenHeight = 812.0;

  static double _screenStandard = 375.0;

  static bool _autoTextSize = true;

  /// 如果是横屏 就以高度为基准
  /// 如果是竖屏 就以宽度为基准
  /// 是否随着系统的文字大小而改变，默认是改变
  static void setStandard(double standard, {bool isAutoTextSize = true}) {
    _screenStandard = standard;
    _autoTextSize = isAutoTextSize;
  }

  /// 根据设置的 宽度 来得到 devicePixelRatio
  static double getDevicePixelRatio() {
    final originalSize = ui.window.physicalSize / ui.window.devicePixelRatio;
    final originalWidth = originalSize.width;
    final originalHeight = originalSize.height;
    if (originalHeight > originalWidth) {
      // 竖屏
      _devicePixelRatio =
          ui.window.physicalSize.width / ScreenAdapterUtil._screenStandard;
    } else {
      // 横屏
      _devicePixelRatio =
          ui.window.physicalSize.height / ScreenAdapterUtil._screenStandard;
    }
    return _devicePixelRatio;
  }

  // static double getSystemDevicePixelRatio() {
  //   return getRealSize(getDevicePixelRatio());
  // }

  /// 根据设置的 宽度 来得到对应的高度
  static Size getScreenSize() {
    // 如果是横屏就已宽度为基准
    final originalSize = ui.window.physicalSize / ui.window.devicePixelRatio;
    final originalWidth = originalSize.width;
    final originalHeight = originalSize.height;
    if (originalHeight > originalWidth) {
      // 竖屏
      _screenHeight = ui.window.physicalSize.height / getDevicePixelRatio();
      _screenWidth = _screenStandard;
      return Size(_screenStandard, _screenHeight);
    } else {
      // 横屏
      _screenWidth = ui.window.physicalSize.width / getDevicePixelRatio();
      _screenHeight = _screenStandard;
      return Size(_screenWidth, _screenStandard);
    }
  }

  /// 获取设计尺寸
  static Size getDesignSize() {
    final _size = getScreenSize();
    return Size(getRealSize(_size.width), getRealSize(_size.height));
  }

  /// 获取真正的大小，比如 kToolbarHeight kBottomNavigationBarHeight
  static double getRealSize(double size) {
    return size / (_devicePixelRatio / ui.window.devicePixelRatio);
  }

  /// 获取原始尺寸
  // static Size getSystemSize() {
  //   final _size = getScreenSize();
  //   return Size(getRealSize(_size.width), getRealSize(_size.height));
  // }

  static Theme _adapterTheme(BuildContext context, Widget? widget) {
    return Theme(
      data: Theme.of(context).copyWith(),
      child: widget!,
    );
  }

  ///
  static Widget appBuilder(BuildContext context, Widget? widget) {
    EdgeInsets viewInsets = MediaQuery.of(context).viewInsets;
    EdgeInsets padding = MediaQuery.of(context).padding;
    EdgeInsets viewPadding = MediaQuery.of(context).viewPadding;
    final adapterSize =
        Size(ScreenAdapterUtil._screenWidth, ScreenAdapterUtil._screenHeight);
    final adapterDevicePixelRatio = ScreenAdapterUtil._devicePixelRatio;
    // 这里如果设置 textScaleFactor = 1.0 ，就不会随着系统字体大小去改变了
    final adapterTextScaleFactor =
        _autoTextSize ? MediaQuery.of(context).textScaleFactor : 1.0;
    final adapterViewInsets = EdgeInsets.fromLTRB(
      viewInsets.left,
      getRealSize(viewInsets.top),
      viewInsets.right,
      getRealSize(viewInsets.bottom),
    );
    final adapterPadding = EdgeInsets.fromLTRB(
      padding.left,
      getRealSize(padding.top),
      padding.right,
      getRealSize(padding.bottom),
    );
    final adapterViewPadding = EdgeInsets.fromLTRB(
      viewPadding.left,
      getRealSize(viewPadding.top),
      viewPadding.right,
      getRealSize(viewPadding.bottom),
    );
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        size: adapterSize,
        devicePixelRatio: adapterDevicePixelRatio,
        textScaleFactor: adapterTextScaleFactor,
        viewInsets: adapterViewInsets,
        padding: adapterPadding,
        viewPadding: adapterViewPadding,
      ),
      child: _adapterTheme(context, widget),
    );
  }
}
