import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:flutter/material.dart';

/// 城市
class City with JsonConvert<City> {
  ///
  String? id;

  ///
  String? code;

  ///
  // dynamic? pcode;

  ///
  String? name;

  ///
  String? cityCode;

  ///
  double? lng;

  ///
  double? lat;

  ///
  double? sort;

  ///
  String? txCode;

  ///
  // dynamic? children;

  ///
  String? pcodeStr;

  /// 是否选择  运费模板使用
  bool isSelect = true;

  ///  是否到付0/1
  int? isArrival = 0;

  ///  基础数量
  double? proBasicNum = 0;

  ///  基础价格
  double? basicPrice = 0;

  ///  递增数量
  double? increaseNum = 0;

  ///  递增价格
  double? increasePrice = 0;

  ///  满额包邮起始数量
  String? freePostageNum = '0';
}

///用户实体
class UserPay {
  ///  城市实体
  City? city;

  ///  基础数量控制器
  TextEditingController? basicNumController = TextEditingController();

  ///  基础价格控制器
  TextEditingController? basicPriceController = TextEditingController();

  ///  递增数量控制器
  TextEditingController? increaseNumController = TextEditingController();

  ///  递增价格控制器
  TextEditingController? increasePriceController = TextEditingController();

  ///  满额包邮起始数量控制器
  TextEditingController? freePostageNumController = TextEditingController();
}
