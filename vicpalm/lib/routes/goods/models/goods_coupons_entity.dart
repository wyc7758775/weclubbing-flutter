import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 商品优惠券
class GoodsCouponsEntity with JsonConvert<GoodsCouponsEntity> {
  String? id;
  double? createdTime;
  double? modifiedTime;
  double? status;
  String? code;
  String? userCode;
  String? userNickname;
  String? eventCode;
  String? productCode;
  String? storeCode;
  String? customerOrderCode;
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
  String? batchCode;
  String? cartCode;
  String? type;
  double? valueYuan;
  String? typeCodeName;
  String? typeCodeEnum;
  String? operationEnum;
  String? statusStr;
}
