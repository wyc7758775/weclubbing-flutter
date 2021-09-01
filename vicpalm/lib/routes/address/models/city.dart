import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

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

  ///
  bool isSelect = true;
}
