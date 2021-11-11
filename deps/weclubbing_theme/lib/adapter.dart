part of 'weclubbing_theme.dart';

/// 屏幕适配类
class WBAdapter {
  /// 默认
  static const _defalutDesign = WBDesign();

  /// 单例
  static WBAdapter? _instance;

  /// 单例
  factory WBAdapter() {
    _instance ??= WBAdapter._();
    return _instance!;
  }

  /// 单例
  factory WBAdapter.latest({
    WBDesign? design,
    Orientation? orientation,
    double? textScaleFactor,
    double? screenDevicePixelRatio,
    double? screenWidth,
    double? screenHeight,
  }) {
    final _instance = WBAdapter._();
    return _instance
      ..design = design ?? const WBDesign()
      .._orientation = orientation ?? _instance.orientation
      .._textScaleFactor = textScaleFactor ?? _instance.textScaleFactor
      .._screenDevicePixelRatio =
          screenDevicePixelRatio ?? _instance.screenDevicePixelRatio
      .._screenWidth = screenWidth ?? _instance.screenWidth
      .._screenHeight = screenHeight ?? _instance.screenHeight;
  }

  WBAdapter._();

  /// 设计稿尺寸
  WBDesign design = _defalutDesign;

  /// 屏幕方向
  Orientation _orientation = Orientation.portrait;

  /// 文字缩放系数
  double _textScaleFactor = ui.window.textScaleFactor;

  /// 屏幕像素比例
  double _screenDevicePixelRatio = ui.window.devicePixelRatio;

  /// 屏幕宽度
  double _screenWidth =
      ui.window.physicalSize.width / ui.window.devicePixelRatio;

  /// 屏幕高度
  double _screenHeight =
      ui.window.physicalSize.height / ui.window.devicePixelRatio;

  /// 配置
  static WBAdapter init(
    BuildContext context,
    Orientation orientation, {
    WBDesign? design,
  }) {
    final _query = MediaQuery.of(context);
    _instance = WBAdapter._()
      ..design = design ?? const WBDesign()
      .._orientation = orientation
      .._textScaleFactor = _query.textScaleFactor
      .._screenDevicePixelRatio = _query.devicePixelRatio
      .._screenWidth = _query.size.width
      .._screenHeight = _query.size.height;
    return _instance!;
  }

  /// 屏幕方向
  Orientation get orientation => _orientation;

  /// 字体缩放比例
  double get textScaleFactor => _textScaleFactor;

  /// 获取原设备像素密度
  double get screenDevicePixelRatio => _screenDevicePixelRatio;

  /// 获取原设配尺寸
  Size get screenSize => Size(_screenWidth, _screenHeight);

  /// 获取原设配宽度
  double get screenWidth => _screenWidth;

  /// 获取原设配高度
  double get screenHeight => _screenHeight;

  ///
  Size get _adaptSize => ui.window.physicalSize / ui.window.devicePixelRatio;

  /// 获取适配设备像素密度
  double get adaptScreenDevicePixelRatio {
    if (_adaptSize.height > _adaptSize.width) {
      // 竖屏
      return ui.window.physicalSize.width / design.width;
    }
    // 横屏
    return ui.window.physicalSize.height / design.width;
  }

  /// 获取适配尺寸 [Size]
  /// 根据设置的 宽度 来得到对应的高度
  Size get adaptScreenSize {
    if (_adaptSize.height > _adaptSize.width) {
      // 竖屏
      return Size(design.width,
          ui.window.physicalSize.height / adaptScreenDevicePixelRatio);
    }
    // 横屏
    return Size(ui.window.physicalSize.width / adaptScreenDevicePixelRatio,
        design.width);
  }

  /// 设备宽度(pt/dp)
  double get adaptScreenWidth => adaptScreenSize.width;

  /// 设备高度(pt/dp)
  double get adaptScreenHeight => adaptScreenSize.height;

  /// 获取真正的大小，比如 kToolbarHeight kBottomNavigationBarHeight
  double getRealSize(double size) =>
      size / (design.devicePixelRatio / _screenDevicePixelRatio);

  /// 字体大小按像素比例适配
  double adaptFontSize(num value) {
    double _factor = 1.0;
    // 设计、设备、适配像素密度任二相等不做适配
    if (design.devicePixelRatio == adaptScreenDevicePixelRatio ||
        design.devicePixelRatio == _screenDevicePixelRatio ||
        adaptScreenDevicePixelRatio == _screenDevicePixelRatio) {
      return value * _factor;
    }
    final _min = min(adaptScreenDevicePixelRatio, _screenDevicePixelRatio);
    final _max = max(adaptScreenDevicePixelRatio, _screenDevicePixelRatio);
    // 若像素密度（设计 > 设备，缩小，否则放大）
    if (design.devicePixelRatio > _screenDevicePixelRatio) {
      // 缩小
      _factor = _min / _max;
    } else {
      // 放大
      _factor = _max / _min;
    }
    return (value * _factor * 10).truncateToDouble() / 10;
  }
}
