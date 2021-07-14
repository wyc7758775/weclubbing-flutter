import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///
class GetGoodsSpecListResponseData
    with JsonConvert<GetGoodsSpecListResponseData> {
  ///
  String? id;

  ///
  String? code;

  ///
  int? status;

  ///
  String? name;

  ///
  String? valueType;

  ///
  // dynamic? rangeArea;

  ///
  List<GetGoodsSpecListResponseDataProductSpecs>? productSpecs;
}

///
class GetGoodsSpecListResponseDataProductSpecs
    with JsonConvert<GetGoodsSpecListResponseDataProductSpecs> {
  ///
  String? id;

  ///
  int? createdTime;

  ///
  int? modifiedTime;

  ///
  int? status;

  ///
  String? code;

  ///
  String? productCode;

  ///
  String? specCode;

  ///
  String? value;
}
