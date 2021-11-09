library screen_adapter;

import 'dart:async';
import 'dart:collection';
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

part 'screen_adapter_binding.dart';

part 'screen_adapter_util.dart';

/// 设计稿尺寸类
class ScreenAdapterDesign {
  /// 构造
  const ScreenAdapterDesign({
    this.width = 375.0,
    this.height = 812.0,
    this.devicePixelRatio = 3.0,
  });

  /// 设计稿宽度(pt/dp)
  final double width;

  /// 设计稿高度(pt/dp)
  final double height;

  /// 设计稿像素密度
  final double devicePixelRatio;

  /// 拷贝
  ScreenAdapterDesign copyWith(
    double? width,
    double? height,
    double? pixelRatio,
  ) {
    return ScreenAdapterDesign(
      width: width ?? this.width,
      height: height ?? this.height,
      devicePixelRatio: pixelRatio ?? this.devicePixelRatio,
    );
  }

  /// 拷贝
  ScreenAdapterDesign merge(ScreenAdapterDesign? other) {
    return copyWith(
      other?.width,
      other?.height,
      other?.devicePixelRatio,
    );
  }
}

/// 屏幕适配器
class ScreenAdapterWidget extends StatelessWidget {
  /// 构造
  const ScreenAdapterWidget({
    Key? key,
    this.autoTextSize = true,
    this.designSize,
    required this.child,
  }) : super(key: key);

  /// 是否随系统字体大小
  final bool autoTextSize;

  /// 设计稿尺寸(pt/dp)
  final ScreenAdapterDesign? designSize;

  /// 渲染
  final Widget child;

  /// 渲染，监听设备尺寸、方向变化
  @override
  Widget build(_) {
    /// 布局监听
    return LayoutBuilder(builder: (_, BoxConstraints constraints) {
      /// 屏幕方向监听
      return OrientationBuilder(
        builder: (context, Orientation orientation) {
          if (constraints.maxWidth != 0) {
            // 初始化
            final _screenAdapter = ScreenAdapter.init(
              constraints,
              orientation,
              designSize: designSize,
            );

            EdgeInsets viewInsets = MediaQuery.of(context).viewInsets;
            EdgeInsets padding = MediaQuery.of(context).padding;
            EdgeInsets viewPadding = MediaQuery.of(context).viewPadding;
            final adapterSize = ScreenAdapter().adaptScreenSize;
            final adapterDevicePixelRatio =
                ScreenAdapter().adaptScreenDevicePixelRatio;
            // 这里如果设置 textScaleFactor = 1.0 ，就不会随着系统字体大小去改变了
            final adapterTextScaleFactor =
                autoTextSize ? MediaQuery.of(context).textScaleFactor : 1.0;
            final adapterViewInsets = EdgeInsets.fromLTRB(
              viewInsets.left,
              _screenAdapter.getRealSize(viewInsets.top),
              viewInsets.right,
              _screenAdapter.getRealSize(viewInsets.bottom),
            );
            final adapterPadding = EdgeInsets.fromLTRB(
              padding.left,
              _screenAdapter.getRealSize(padding.top),
              padding.right,
              _screenAdapter.getRealSize(padding.bottom),
            );
            final adapterViewPadding = EdgeInsets.fromLTRB(
              viewPadding.left,
              _screenAdapter.getRealSize(viewPadding.top),
              viewPadding.right,
              _screenAdapter.getRealSize(viewPadding.bottom),
            );
            // return child;
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(
                size: adapterSize,
                devicePixelRatio: adapterDevicePixelRatio,
                textScaleFactor: adapterTextScaleFactor,
                viewInsets: adapterViewInsets,
                padding: adapterPadding,
                viewPadding: adapterViewPadding,
              ),
              child: child,
            );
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
  ScreenAdapterDesign design = const ScreenAdapterDesign();

  /// 屏幕方向
  late Orientation _orientation;

  /// 文字缩放系数
  late double _textScaleFactor;

  /// 屏幕像素比例
  late double _screenDevicePixelRatio;

  /// 屏幕宽度
  late double _screenWidth;

  /// 屏幕高度
  late double _screenHeight;

  /// 配置
  static ScreenAdapter init(
    BoxConstraints constraints,
    Orientation orientation, {
    ScreenAdapterDesign? designSize,
  }) {
    _instance = ScreenAdapter._()
      ..design = designSize ?? const ScreenAdapterDesign()
      .._orientation = orientation
      .._screenWidth = constraints.maxWidth
      .._screenHeight = constraints.maxHeight;
    final window = WidgetsBinding.instance?.window ?? ui.window;
    _instance._screenDevicePixelRatio = window.devicePixelRatio;
    _instance._textScaleFactor = window.textScaleFactor;
    return _instance;
  }

  /// 字体缩放比例
  double get textScaleFactor => _textScaleFactor;

  /// 屏幕方向
  Orientation get orientation => _orientation;

  /// 获取原设备像素密度
  double get screenDevicePixelRatio => _screenDevicePixelRatio;

  /// 获取原设配尺寸
  Size get screenSize => Size(_screenWidth, _screenHeight);

  /// 获取原设配宽度
  double get screenWidth => _screenWidth;

  /// 获取原设配高度
  double get screenHeight => _screenHeight;

  /// 获取适配尺寸因子
  Size get adaptSize => ui.window.physicalSize / ui.window.devicePixelRatio;

  /// 获取适配设备像素密度
  double get adaptScreenDevicePixelRatio {
    if (adaptSize.height > adaptSize.width) {
      // 竖屏
      return ui.window.physicalSize.width / design.width;
    }
    // 横屏
    return ui.window.physicalSize.height / design.width;
  }

  /// 获取适配尺寸 [Size]
  /// 根据设置的 宽度 来得到对应的高度
  Size get adaptScreenSize {
    if (adaptSize.height > adaptSize.width) {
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

  // /// 设备宽度与设计稿宽度比例
  // double get scaleWidth => _screenWidth / screenAdapterDesignSize.width;

  // /// 设备高度与设计稿高度比例
  // double get scaleHeight => _screenHeight / screenAdapterDesignSize.height;

  // /// 宽度、高度比例中的最小值
  // double get scaleMinimum => min(scaleWidth, scaleHeight);

  // /// 根据宽度比例缩放
  // double scaleByWidth(num value) => value * scaleWidth;

  // /// 根据高度比例缩放
  // double scaleByHeight(num value) => value * scaleHeight;

  // /// 根据宽度、高度比例中的最小值缩放
  // double scaleByMinimum(num value) => value * scaleMinimum;

  // /// 字体大小按像素比例自定义适配
  // double customFontSize(num value) {
  //   // 像素比例差值
  //   final diffPixelRatio =
  //       _screenPixelRatio - screenAdapterDesignSize.pixelRatio;
  //   return value + diffPixelRatio * 2;
  // }
}
