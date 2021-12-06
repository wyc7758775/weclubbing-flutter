part of 'weclubbing_theme.dart';

/// 屏幕适配类
class WBAdapter with Diagnosticable {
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
  double _textScaleFactor = window.textScaleFactor;

  /// 屏幕像素比例
  double _screenDevicePixelRatio = window.devicePixelRatio;

  /// 屏幕宽度
  double _screenWidth = window.physicalSize.width / window.devicePixelRatio;

  /// 屏幕高度
  double _screenHeight = window.physicalSize.height / window.devicePixelRatio;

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
      .._screenDevicePixelRatio = window.devicePixelRatio
      .._screenWidth = window.physicalSize.width / window.devicePixelRatio
      .._screenHeight = window.physicalSize.height / window.devicePixelRatio;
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
  Size get _adaptSize => window.physicalSize / window.devicePixelRatio;

  /// 获取适配设备像素密度
  double get adaptScreenDevicePixelRatio {
    if (_adaptSize.height > _adaptSize.width) {
      // 竖屏
      return window.physicalSize.width / design.width;
    }
    // 横屏
    return window.physicalSize.height / design.width;
  }

  /// 获取适配尺寸 [Size]
  /// 根据设置的 宽度 来得到对应的高度
  Size get adaptScreenSize {
    if (_adaptSize.height > _adaptSize.width) {
      // 竖屏
      return Size(design.width,
          window.physicalSize.height / adaptScreenDevicePixelRatio);
    }
    // 横屏
    return Size(
        window.physicalSize.width / adaptScreenDevicePixelRatio, design.width);
  }

  /// 设备宽度(pt/dp)
  double get adaptScreenWidth => adaptScreenSize.width;

  /// 设备高度(pt/dp)
  double get adaptScreenHeight => adaptScreenSize.height;

  /// 转换比例
  double get scaleRatio => design.devicePixelRatio / _screenDevicePixelRatio;

  /// 获取真正的大小，比如 kToolbarHeight kBottomNavigationBarHeight
  double getRealSize(double size) => size / scaleRatio;

  /// 字体大小按像素比例适配
  double adaptFontSize(num value) {
    double _value = value * 1.0;
    // 像素密度，设计=适配/设备=适配，不做适配
    // 3=3=3
    // 3>2=2
    if (design.devicePixelRatio == adaptScreenDevicePixelRatio ||
        adaptScreenDevicePixelRatio == _screenDevicePixelRatio) {
      return _value;
    }
    // 像素密度，设计=设备，x+设备-适配
    if (design.devicePixelRatio == _screenDevicePixelRatio) {
      // 3=3>2.88
      if (adaptScreenDevicePixelRatio < _screenDevicePixelRatio) {
        _value = _value + adaptScreenDevicePixelRatio / _screenDevicePixelRatio;
      }
      // 3=3>3.424
      else {
        _value = _value - _screenDevicePixelRatio / adaptScreenDevicePixelRatio;
      }
    }
    // 像素密度，适配>设计>设备
    if (adaptScreenDevicePixelRatio > design.devicePixelRatio &&
        design.devicePixelRatio > _screenDevicePixelRatio) {
      // 5.867>3>2.625
      // 4.32>3>2
      if (adaptScreenDevicePixelRatio / _screenDevicePixelRatio > 1.5) {
        _value = _value * design.devicePixelRatio / adaptScreenDevicePixelRatio;
      }
      // 3.06>3>2.625
      else {
        _value = _value * adaptScreenDevicePixelRatio / design.devicePixelRatio;
      }
    }
    // 像素密度，适配>设备>设计
    // 3.84>3.5>3
    if (adaptScreenDevicePixelRatio > _screenDevicePixelRatio &&
        _screenDevicePixelRatio > design.devicePixelRatio) {
      _value = _value * adaptScreenDevicePixelRatio / _screenDevicePixelRatio;
    }
    // 像素密度，适配<设计<设备
    // 2.88<3<3.375
    if (adaptScreenDevicePixelRatio < design.devicePixelRatio &&
        design.devicePixelRatio < _screenDevicePixelRatio) {
      _value = _value * design.devicePixelRatio / adaptScreenDevicePixelRatio;
    }
    // 像素密度，适配<设备<设计
    // 1.28<1.5<3.0
    if (adaptScreenDevicePixelRatio < _screenDevicePixelRatio &&
        _screenDevicePixelRatio < design.devicePixelRatio) {
      _value = _value * _screenDevicePixelRatio / adaptScreenDevicePixelRatio;
    }
    // 像素密度，设计>适配>设备
    // 3.0>2.88>2.75
    // 3.0>1.92>1.5
    if (design.devicePixelRatio > adaptScreenDevicePixelRatio &&
        adaptScreenDevicePixelRatio > _screenDevicePixelRatio) {
      // _value = _value * design.devicePixelRatio / _screenDevicePixelRatio;
      // _value = _value * adaptScreenDevicePixelRatio / _screenDevicePixelRatio;
      _value = _value * _screenDevicePixelRatio / adaptScreenDevicePixelRatio;
    }
    // 像素密度，设备>适配>设计
    if (_screenDevicePixelRatio > adaptScreenDevicePixelRatio &&
        adaptScreenDevicePixelRatio > design.devicePixelRatio) {
      _value = _value * adaptScreenDevicePixelRatio / design.devicePixelRatio;
    }
    return _toDoubleAsFixed2(_value);
  }

  double _toDoubleAsFixed2(num value) {
    return (value * 1000).round() / 1000;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is WBAdapter &&
        design == other.design &&
        textScaleFactor == other.textScaleFactor &&
        screenDevicePixelRatio == other.screenDevicePixelRatio &&
        adaptScreenDevicePixelRatio == other.adaptScreenDevicePixelRatio;
  }

  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      design,
      textScaleFactor,
      screenDevicePixelRatio,
      adaptScreenDevicePixelRatio,
    ];
    return hashList(values);
  }
}
