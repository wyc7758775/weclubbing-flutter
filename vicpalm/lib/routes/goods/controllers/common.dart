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

  /// 获取商品视频
  static String getGoodsVideo(String? jsonStr) {
    String result = "";
    if (jsonStr == null) {
      return result;
    }
    try {
      final map = json.decode(jsonStr) as Map<String, dynamic>;
      final list = map["illustration"] as List<dynamic>;

      for (final temp in list) {
        if (temp.toString().endsWith(".mp4") ||
            temp.toString().endsWith(".3gp") ||
            temp.toString().endsWith(".avi") ||
            temp.toString().endsWith(".mpeg") ||
            temp.toString().endsWith(".mov") ||
            temp.toString().endsWith(".m4v") ||
            temp.toString().endsWith(".flv") ||
            temp.toString().endsWith(".MP4") ||
            temp.toString().endsWith(".3GP") ||
            temp.toString().endsWith(".AVI") ||
            temp.toString().endsWith(".MPEG") ||
            temp.toString().endsWith(".MOV") ||
            temp.toString().endsWith(".M4V") ||
            temp.toString().endsWith(".FLV")) {
          result = temp.toString();
        }
      }
    } catch (e) {
      Logger().debug("json转换异常${e.toString()}");
    }

    return result;
  }

  /// 剔除非图片链接
  static List<String> checkGoodsImages(List<dynamic> list) {
    List<String> result = [];
    for (var temp in list) {
      if (temp.toString().endsWith(".jpg") ||
          temp.toString().endsWith(".bmp") ||
          temp.toString().endsWith(".jpeg") ||
          temp.toString().endsWith(".png") ||
          temp.toString().endsWith(".JPG") ||
          temp.toString().endsWith(".BMP") ||
          temp.toString().endsWith(".JPEG") ||
          temp.toString().endsWith(".PNG") ||
          temp.toString().endsWith(".gif") ||
          temp.toString().endsWith(".GIF")) {
        result.add(temp.toString());
      }
    }
    return result;
  }
}
