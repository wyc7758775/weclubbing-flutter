import 'dart:convert';
import 'dart:math';

import 'package:com_weclubbing_vicpalm/commons/helpers/location_manager.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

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

  /// 获取经纬度距离
  static String getDistance({
    required double lat1,
    required double lng1,
    required double lat2,
    required double lng2,
  }) {
    /// 单位：米
    /// def ：地球半径

    double def = 6378137.0;
    double radLat1 = _rad(lat1);
    double radLat2 = _rad(lat2);
    double a = radLat1 - radLat2;
    double b = _rad(lng1) - _rad(lng2);
    double s = 2 *
        asin(sqrt(pow(sin(a / 2), 2) +
            cos(radLat1) * cos(radLat2) * pow(sin(b / 2), 2)));
    return (s * def).roundToDouble().toString() + "m";
  }

  /// 获取定位距离
  static String getLocationDistance({double? lat, double? lng}) {
    /// 单位：米
    /// def ：地球半径

    if (LocationManager.locationInfo["city"] == null ||
        (lat ?? 0) <= 0 ||
        (lng ?? 0) <= 0) {
      return "";
    }
    double lat2 = LocationManager.locationInfo["latitude"] as double;
    double lng2 = LocationManager.locationInfo["longitude"] as double;

    return getDistance(lat1: lat!, lng1: lng!, lat2: lat2, lng2: lng2);
  }

  static double _rad(double d) {
    return d * pi / 180.0;
  }

  /// 获取业务时间
  static String getBusinessTime(int? dataTime) {
    final _timeNow = DateTime.now();
    final _timeService =
        DateTime.fromMillisecondsSinceEpoch(dataTime ?? 0).toLocal();
    final difference = _timeNow.difference(_timeService);

    String _time = "";
    if (difference.inDays == 0) {
      _time = _timeService.format(format: "HH:mm");
    } else if (difference.inDays == 1) {
      _time = "昨天${_timeService.format(format: "HH:mm")}";
    } else if (difference.inDays == 2) {
      _time = "前天${_timeService.format(format: "HH:mm")}";
    } else if (difference.inDays > 2) {
      if (_timeNow.year != _timeService.year) {
        _time = _timeService.format(format: "yyyy年MM月dd日HH:mm");
      } else {
        _time = _timeService.format(format: "MM月dd日HH:mm");
      }
    }
    return _time;
  }
}
