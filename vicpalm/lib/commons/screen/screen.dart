import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// 设计稿尺寸类
class ScreenDesignSize {
  /// 构造
  const ScreenDesignSize({
    this.width = 375.0,
    this.height = 667.0,
    this.pixelRatio = 2.0,
  });

  /// 设计稿宽度(pt/dp)
  final double width;

  /// 设计稿高度(pt/dp)
  final double height;

  /// 设计稿像素密度
  final double pixelRatio;

  /// 拷贝
  ScreenDesignSize copyWith(
    double? width,
    double? height,
    double? pixelRatio,
  ) {
    return ScreenDesignSize(
      width: width ?? this.width,
      height: height ?? this.height,
      pixelRatio: pixelRatio ?? this.pixelRatio,
    );
  }

  /// 拷贝
  ScreenDesignSize merge(ScreenDesignSize? other) {
    return copyWith(
      other?.width,
      other?.height,
      other?.pixelRatio,
    );
  }
}

/// 屏幕适配器
class ScreenAdapterWidget extends StatelessWidget {
  /// 构造
  const ScreenAdapterWidget({
    Key? key,
    required this.builder,
    required this.screenDesignSize,
  }) : super(key: key);

  /// 渲染
  final Widget Function(
    BuildContext context,
    BoxConstraints constraints,
    Orientation orientation,
  ) builder;

  /// 设计稿尺寸(pt/dp)
  final ScreenDesignSize screenDesignSize;

  /// 渲染，监听设备尺寸、方向变化
  @override
  Widget build(_) {
    return LayoutBuilder(builder: (_, BoxConstraints constraints) {
      return OrientationBuilder(
        builder: (_, Orientation orientation) {
          if (constraints.maxWidth != 0) {
            ScreenAdapter.init(
              constraints,
              orientation,
              screenDesignSize,
            );
            return builder(_, constraints, orientation);
          }
          return Container();
        },
      );
    });
  }
}

/// 屏幕适配类
class ScreenAdapter {
  /// 实例
  factory ScreenAdapter() {
    return _instance;
  }

  /// 实例
  static late ScreenAdapter _instance;

  /// 设计稿尺寸
  ScreenDesignSize screenDesignSize = const ScreenDesignSize();

  /// 屏幕方向
  late Orientation _orientation;

  late double _screenWidth;
  late double _screenHeight;
  late double _screenPixelRatio;
  late double _textScaleFactor;
  late double _statusBarHeight;
  late double _bottomBarHeight;

  ScreenAdapter._();

  /// 配置
  static void init(
    BoxConstraints constraints,
    Orientation orientation,
    ScreenDesignSize screenDesignSize,
  ) {
    _instance = ScreenAdapter._()
      ..screenDesignSize = screenDesignSize
      .._orientation = orientation
      .._screenWidth = constraints.maxWidth
      .._screenHeight = constraints.maxHeight;
    final window = WidgetsBinding.instance?.window ?? ui.window;
    _instance._screenPixelRatio = window.devicePixelRatio;
    _instance._statusBarHeight = window.padding.top;
    _instance._bottomBarHeight = window.padding.bottom;
    _instance._textScaleFactor = window.textScaleFactor;
  }

  /// 屏幕方向
  Orientation get orientation => _orientation;

  /// 设备宽度(pt/dp)
  double get screenWidth => _screenWidth;

  /// 设备高度(pt/dp)
  double get screenHeight => _screenHeight;

  /// 设备像素密度
  double get screenPixelRatio => _screenPixelRatio;

  /// 字体缩放比例
  double get textScaleFactor => _textScaleFactor;

  /// 状态栏高度(pt/dp)
  double get statusBarHeight => _statusBarHeight / _screenPixelRatio;

  /// 底部安全区高度(pt/dp)
  double get bottomBarHeight => _bottomBarHeight / _screenPixelRatio;

  /// 设备宽度与设计稿宽度比例
  double get scaleWidth => _screenWidth / screenDesignSize.width;

  /// 设备高度与设计稿高度比例
  double get scaleHeight => _screenHeight / screenDesignSize.height;

  /// 宽度、高度比例中的最小值
  double get scaleMinimum => min(scaleWidth, scaleHeight);

  /// 根据宽度比例缩放
  double scaleByWidth(num value) => value * scaleWidth;

  /// 根据高度比例缩放
  double scaleByHeight(num value) => value * scaleHeight;

  /// 根据宽度、高度比例中的最小值缩放
  double scaleByMinimum(num value) => value * scaleMinimum;

  /// 字体大小按像素比例适配
  double fontSizeByPixelRatio(num value) {
    // 设计稿像素
    final designPX = value * screenDesignSize.pixelRatio;
    // 设备像素
    final screenPX = value * _screenPixelRatio;
    // pt/dp差值
    final diffPT = (screenPX - designPX) / _screenPixelRatio;
    return value + diffPT;
  }

  /// 字体大小按像素比例自定义适配
  double customFontSize(num value) {
    // 像素比例差值
    final diffPixelRatio = _screenPixelRatio - screenDesignSize.pixelRatio;
    return value + diffPixelRatio * 2;
  }
}
