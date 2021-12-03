import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///续费实体
class FeePayRenewEntity with JsonConvert<FeePayRenewEntity> {
  String? img;
  dynamic agreement;
  String? imgBtn;
  int? ultimate;
  int? fee;
  int? channel;
  String? typeName;
  FeePayRenewDefaultSelect? defaultSelect;
  String? description;
  int? merchant;
  String? imgItem;
  String? title;
  String? type;
  int? feeRaw;
  String? groupIcon;
  String? url;
  int? offline;
  String? groupName;
  String? protocol;
  String? name;
  String? roleName;
  int? online;
  String? text;
  String? merchantType;
}

class FeePayRenewDefaultSelect with JsonConvert<FeePayRenewDefaultSelect> {
  int? modifiedTime;
  dynamic parent;
  String? code;
  int? hidden;
  int? feep;
  String? fee;
  String? promoterSettleIncomeId;
  String? description;
  String? timeType;
  String? timeTypeName;
  int? timeValue;
  String? title;
  String? type;
  dynamic products;
  int? createdTime;
  String? id;
  String? ticketCode;
  int? timeCheck;
  int? level;
  int? timeField;
  dynamic optional;
  int? sort;
  dynamic parentName;
  dynamic nodes;
  String? timeText;
  String? name;
  bool? choose;
}
