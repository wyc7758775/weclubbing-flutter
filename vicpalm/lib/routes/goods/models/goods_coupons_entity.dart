import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 商品优惠券
class GoodsCouponsEntity with JsonConvert<GoodsCouponsEntity> {
  String? id;
  double? createdTime;
  double? modifiedTime;
  double? status;
  String? code;
  String? userCode;
  dynamic userNickname;
  String? eventCode;
  String? productCode;
  String? storeCode;
  dynamic customerOrderCode;
  double? isVisible;
  String? name;
  String? typeCode;
  double? startTime;
  double? endTime;
  double? value;
  String? operation;
  double? minPrice;
  double? typeCount;
  String? skuProperties;
  String? onshelfCode;
  dynamic batchCode;
  dynamic cartCode;
  dynamic type;
  double? valueYuan;
  String? typeCodeName;
  String? typeCodeEnum;
  String? operationEnum;
  String? statusStr;
}
