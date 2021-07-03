library screen_adapter;

import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// 设计稿尺寸类
class ScreenAdapterDesignSize {
  /// 构造
  const ScreenAdapterDesignSize({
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
  ScreenAdapterDesignSize copyWith(
    double? width,
    double? height,
    double? pixelRatio,
  ) {
    return ScreenAdapterDesignSize(
      width: width ?? this.width,
      height: height ?? this.height,
      pixelRatio: pixelRatio ?? this.pixelRatio,
    );
  }

  /// 拷贝
  ScreenAdapterDesignSize merge(ScreenAdapterDesignSize? other) {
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
    required this.screenAdapterDesignSize,
  }) : super(key: key);

  /// 渲染
  final Widget Function(
    BuildContext context,
    BoxConstraints constraints,
    Orientation orientation,
  ) builder;

  /// 设计稿尺寸(pt/dp)
  final ScreenAdapterDesignSize screenAdapterDesignSize;

  /// 渲染，监听设备尺寸、方向变化
  @override
  Widget build(_) {
    /// 布局监听
    return LayoutBuilder(builder: (_, BoxConstraints constraints) {
      /// 屏幕方向监听
      return OrientationBuilder(
        builder: (_, Orientation orientation) {
          if (constraints.maxWidth != 0) {
            /// 初始化
            ScreenAdapter.init(
              constraints,
              orientation,
              screenAdapterDesignSize,
            );
            return builder(_, constraints, orientation);
          }
          return SizedBox.shrink();
        },
      );
    });
  }
}

/// 屏幕适配类
class ScreenAdapter {
  /// 单例
  static late ScreenAdapter _instance;

  /// 单例
  factory ScreenAdapter() {
    return _instance;
  }

  ScreenAdapter._();

  /// 设计稿尺寸
  ScreenAdapterDesignSize screenAdapterDesignSize =
      const ScreenAdapterDesignSize();

  /// 屏幕方向
  late Orientation _orientation;

  /// 屏幕宽度
  late double _screenWidth;

  /// 屏幕高度
  late double _screenHeight;

  /// 屏幕像素比例
  late double _screenPixelRatio;

  /// 文字缩放系数
  late double _textScaleFactor;

  /// 状态栏高度，顶部安全区域高度
  late double _statusBarHeight;

  /// 操作栏栏高度，底部安全区域高度
  late double _bottomBarHeight;

  /// 配置
  static void init(
    BoxConstraints constraints,
    Orientation orientation,
    ScreenAdapterDesignSize screenAdapterDesignSize,
  ) {
    _instance = ScreenAdapter._()
      ..screenAdapterDesignSize = screenAdapterDesignSize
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
  double get scaleWidth => _screenWidth / screenAdapterDesignSize.width;

  /// 设备高度与设计稿高度比例
  double get scaleHeight => _screenHeight / screenAdapterDesignSize.height;

  /// 宽度、高度比例中的最小值
  double get scaleMinimum => min(scaleWidth, scaleHeight);

  /// 根据宽度比例缩放
  double scaleByWidth(num value) => value * scaleWidth;

  /// 根据高度比例缩放
  double scaleByHeight(num value) => value * scaleHeight;

  /// 根据宽度、高度比例中的最小值缩放
  double scaleByMinimum(num value) => value * scaleMinimum;

  /// 字体大小按像素比例自定义适配
  double customFontSize(num value) {
    // 像素比例差值
    final diffPixelRatio =
        _screenPixelRatio - screenAdapterDesignSize.pixelRatio;
    return value + diffPixelRatio * 2;
  }
}
