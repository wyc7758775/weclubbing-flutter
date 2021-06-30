// ignore_for_file: public_member_api_docs
// ignore_for_file: unnecessary_this
import 'package:flutter/material.dart';
import 'package:com_weclubbing_vicpalm/commons/screen/screen.dart';

/// 设计稿适配
extension ScreenExtension on num {
  /// <<<<<< 帮助函数 <<<<<<

  /// 是否在给定范围
  bool _isClamp(num lower, num upper) {
    return this >= lower && this <= upper;
  }

  /// 是否适配给定屏幕(dp)宽高
  bool _dpMatch(double w, double h) {
    return (ScreenAdapter().screenWidth == w &&
            ScreenAdapter().screenHeight == h) ||
        (ScreenAdapter().screenWidth == h && ScreenAdapter().screenHeight == w);
  }

  /// 是否适配给定屏幕宽(dp)范围
  bool _dpMatchWidthInterval(
    num lower,
    num upper,
  ) {
    if ((ScreenAdapter().orientation == Orientation.portrait &&
            ScreenAdapter().screenWidth._isClamp(lower, upper)) ||
        (ScreenAdapter().orientation == Orientation.landscape &&
            ScreenAdapter().screenHeight._isClamp(lower, upper))) {
      return true;
    }
    return false;
  }

  /// 是否适配给定屏幕高(dp)范围
  bool _dpMatchHeightInterval(num lower, num upper) {
    if ((ScreenAdapter().orientation == Orientation.portrait &&
            ScreenAdapter().screenHeight._isClamp(lower, upper)) ||
        (ScreenAdapter().orientation == Orientation.landscape &&
            ScreenAdapter().screenWidth._isClamp(lower, upper))) {
      return true;
    }
    return false;
  }

  /// >>>>>> 帮助函数 >>>>>>

  /// <<<<<< 适配固定宽, 高, 字体大小 <<<<<<

  /// 宽度适配
  /// [ScreenAdapter.scaleByWidth]
  double get sw => ScreenAdapter().scaleByWidth(this);

  /// 高度适配
  /// [ScreenAdapter.scaleByHeight]
  double get sh => ScreenAdapter().scaleByHeight(this);

  /// 宽高适配
  /// [ScreenAdapter.scaleByMinimum]
  double get sm => ScreenAdapter().scaleByMinimum(this);

  /// 字体大小按像素比例适配
  /// [ScreenAdapter.fontSizeByPixelRatio]
  double get sfsbpr => ScreenAdapter().fontSizeByPixelRatio(this);

  /// 字体大小按像素比例自定义适配
  /// [ScreenAdapter.customFontSize]
  double get scfs => ScreenAdapter().customFontSize(this);

  /// >>>>>> 适配固定宽, 高, 字体大小 >>>>>>

  /// <<<<<< 适配屏幕宽高(dp)范围 <<<<<<

  /// 适配给定屏幕宽(dp)范围时，则返回给定数值
  double dpWClampValue(
    num lower,
    num upper,
    num value,
  ) {
    if (_dpMatchWidthInterval(lower, upper)) {
      return value.toDouble();
    }
    return this.toDouble();
  }

  /// 适配给定屏幕高(dp)范围时，则返回给定数值
  double dpHClampValue(
    num lower,
    num upper,
    num value,
  ) {
    if (_dpMatchHeightInterval(lower, upper)) {
      return value.toDouble();
    }
    return this.toDouble();
  }

  /// 适配给定屏幕宽(dp)范围时，则乘以给定系数
  double dpWClampFactor(
    num lower,
    num upper,
    num factor,
  ) {
    if (_dpMatchWidthInterval(lower, upper)) {
      return (this * factor).toDouble();
    }
    return this.toDouble();
  }

  /// 适配给定屏幕高(dp)范围时，则乘以给定系数
  double dpHClampFactor(
    num lower,
    num upper,
    num factor,
  ) {
    if (_dpMatchHeightInterval(lower, upper)) {
      return (this * factor).toDouble();
    }
    return this.toDouble();
  }

  /// >>>>>> 适配屏幕宽高(dp)范围 >>>>>>

  /// <<<<<< 适配屏幕宽高(dp) <<<<<<

  /// 平板
  double dp1024x1336(num a) {
    if (_dpMatch(1024, 1336)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp900x1280(num a) {
    if (_dpMatch(900, 1280)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp834x1294(num a) {
    if (_dpMatch(834, 1294)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp834x1112(num a) {
    if (_dpMatch(834, 1112)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp810x1080(num a) {
    if (_dpMatch(810, 1080)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp768x1024(num a) {
    if (_dpMatch(768, 1024)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp720x1080(num a) {
    if (_dpMatch(720, 1080)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  /// 手机
  double dp480x853(num a) {
    if (_dpMatch(480, 853)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp414x896(num a) {
    if (_dpMatch(414, 896)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp414x736(num a) {
    if (_dpMatch(414, 736)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp411x731(num a) {
    if (_dpMatch(411, 731)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp392x800(num a) {
    if (_dpMatch(392, 800)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp375x812(num a) {
    if (_dpMatch(375, 812)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp375x667(num a) {
    if (_dpMatch(375, 667)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp360x820(num a) {
    if (_dpMatch(360, 820)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp360x800(num a) {
    if (_dpMatch(360, 800)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp360x780(num a) {
    if (_dpMatch(360, 780)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp360x772(num a) {
    if (_dpMatch(360, 772)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp360x771(num a) {
    if (_dpMatch(360, 771)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp360x770(num a) {
    if (_dpMatch(360, 770)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp360x760(num a) {
    if (_dpMatch(360, 760)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp360x757(num a) {
    if (_dpMatch(360, 757)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp360x749(num a) {
    if (_dpMatch(360, 749)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp360x748(num a) {
    if (_dpMatch(360, 748)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp360x740(num a) {
    if (_dpMatch(360, 740)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp360x720(num a) {
    if (_dpMatch(360, 720)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp360x680(num a) {
    if (_dpMatch(360, 680)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp360x640(num a) {
    if (_dpMatch(360, 640)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp320x569(num a) {
    if (_dpMatch(320, 569)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  double dp320x568(num a) {
    if (_dpMatch(320, 568)) {
      return a.toDouble();
    }
    return this.toDouble();
  }

  /// >>>>>> 适配屏幕宽高(dp) >>>>>>
}
