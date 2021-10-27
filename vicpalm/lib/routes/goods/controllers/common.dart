import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 常用工具类
class Commons {
  /// 常用文字
  static DSText getText(
      {required String text, Color? color, double? size, FontWeight? weight}) {
    return DSText(
      data: text,
      style: TextStyle(color: color, fontSize: size, fontWeight: weight),
    );
  }

  ///获取图片地址
  static List<dynamic> getGoodsImg(String? jsonStr,
      {String $mapName = 'illustration'}) {
    List<dynamic> _result = <dynamic>[];
    if (jsonStr == null || jsonStr.isEmpty) {
      return _result;
    }
    try {
      final map = json.decode(jsonStr) as Map<String, dynamic>;
      _result = map[$mapName] as List<dynamic>;
    } catch (e) {
      Logger().debug("json转换异常${e.toString()}");
    }
    return _result;
  }

  /// 获取商品图片的封面
  static String getGoodsPoster(String? jsonStr) {
    String result = "";
    if (jsonStr == null || jsonStr.isEmpty) {
      return result;
    }
    final List images = getGoodsImg(jsonStr);
    for (final dynamic temp in images) {
      if (!temp.toString().endsWith("mp4")) {
        result = temp.toString();
        break;
      }
    }
    return result;
  }
}
