import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 省
class ProvinceClassifyData with JsonConvert<ProvinceClassifyData> {
  String? id;
  String? code;
  dynamic? pcode;
  String? name;
  String? cityCode;
  double? lng;
  double? lat;
  int? sort;
  String? txCode;
  List<CityClassifyData>? children;
  String? pcodeStr;
}

/// 市
class CityClassifyData with JsonConvert<CityClassifyData> {
  String? id;
  String? code;
  dynamic? pcode;
  String? name;
  String? cityCode;
  double? lng;
  double? lat;
  int? sort;
  String? txCode;
  List<CountyOrAreaClassifyData>? children;
  String? pcodeStr;
}

/// 县或区
class CountyOrAreaClassifyData with JsonConvert<CountyOrAreaClassifyData> {
  String? id;
  String? code;
  dynamic? pcode;
  String? name;
  String? cityCode;
  double? lng;
  double? lat;
  int? sort;
  String? txCode;
  dynamic? children;
  String? pcodeStr;
}
