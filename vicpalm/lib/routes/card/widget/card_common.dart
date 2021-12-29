import 'package:flutter/material.dart';
import 'dart:math';

/// 公共数据
class CardCommon {
  /// 交换名片
  static const String imgUrlOne =
      'http://pic1.win4000.com/pic/c/cf/cdc983699c.jpg';

  /// 交换名片
  static const String imgUrlTwo =
      'https://flutter.github.io/assets-for-api-docs/assets/widgets/puffin.jpg';

  /// git
  static const String imgGifUrlOne =
      'https://wpimg.wallstcn.com/f778738c-e4f8-4870-b634-56703b4acafe.gif';

  /// 方形
  static const String squareImage =
      "https://c-ssl.duitang.com/uploads/item/201711/13/20171113162858_YAcjV.thumb.1000_0.jpeg";

  /// 长形
  static const String longImage =
      "https://c-ssl.duitang.com/uploads/item/201410/11/20141011092234_YAmMZ.jpeg";

  /// 微信
  static const String wxIcon = "assets/images/share/wfriend@3x.png";

  /// 朋友圈
  static const String pyqIcon = "assets/images/share/pengyouquan@3x.png";

  /// 海报
  static const String hpIcon = "assets/images/share/share_link@3x.png";

  /// logo
  static const String logo = "assets/images/logo/logo.png";

  /// 随机生成颜色
  static Color randomColor({
    int limitA = 120,
    int limitR = 0,
    int limitG = 0,
    int limitB = 0,
  }) {
    ///
    Random random = Random();
    var a = limitA + random.nextInt(256 - limitA); //透明度值
    var r = limitR + random.nextInt(256 - limitR); //红值
    var g = limitG + random.nextInt(256 - limitG); //绿值
    var b = limitB + random.nextInt(256 - limitB); //蓝值
    return Color.fromARGB(a, r, g, b); //生成argb模式的颜色
  }
}
