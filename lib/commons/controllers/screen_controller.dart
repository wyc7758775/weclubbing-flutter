import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:weclubbing/commons/get_x/get_x.dart';

/// 控制器
class ScreenController extends GetxController {
  /// 本地缓存实例
  final Size _designSize;

  /// 初始化
  ScreenController(this._designSize);

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化
  Future<void> init() async {
    ScreenUtil().setWidth(_designSize.width);
    ScreenUtil().setHeight(_designSize.height);
    screenSize(_designSize);
  }

  /// 设计稿尺寸
  final screenSize = const Size(415, 896).obs;

  /// 刷新
  Future<void> flush() async {
    screenSize(Size.copy(_designSize));
  }
}
