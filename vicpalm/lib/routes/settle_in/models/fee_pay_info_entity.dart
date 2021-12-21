import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

///资费详情
class FeePayInfoEntity with JsonConvert<FeePayInfoEntity> {
  FeePayInfoPayDetail? payDetail;
  dynamic payServices;
  List<FeePayInfoServices>? services;
  @JSONField(name: "list")
  List<FeePayInfoList>? xList;
  int? online;
  int? offline;
  String? merchantType;
  String? type;
  dynamic errorMessage;
  String? url;
  String? protocol;
  dynamic agreement;
  String? promoterCode;
  int? merchant;
  int? channel;
  int? ultimate;
  int? stepOnlineOnce;
  int? stepOnlineMore;
  int? stepOfflineOnce;
  int? stepDeposit;
  int? fee;
  int? stepFee;
  String? mainStoreCode;
  String? text;
  String? ticketErrorCode;
}

class FeePayInfoPayDetail with JsonConvert<FeePayInfoPayDetail> {
  String? json;
  String? merchantType;
  String? url;
  String? img;
  String? imgBtn;
  dynamic protocol;
  dynamic agreement;
  String? roleName;
  String? labelPay;
  String? name;
  String? type;
  String? typeName;
  String? typeText;
  String? typeTime;
  int? timeField;
  int? typeOff;
  int? feeRaw;
  int? fee;
  int? feeValue;
  int? feeValid;
  int? settle;
  String? promoterSettleIncomeId;
  String? promoterCode;
  String? ticketCode;
  String? ticketErrorCode;
  bool? ticketError;
  String? mainStoreCode;
  String? title;
  String? groupName;
  String? description;
  String? groupIcon;
  String? imgItem;
  int? merchant;
  int? ultimate;
  int? channel;
}

class FeePayInfoServices with JsonConvert<FeePayInfoServices> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  int? hidden;
  String? type;
  String? code;
  String? name;
  int? sort;
  String? fee;
  int? feep;
  int? timeField;
  int? timeValue;
  String? timeType;
  String? timeTypeName;
  String? timeText;
  String? title;
  String? description;
  String? ticketCode;
  dynamic products;
  String? promoterSettleIncomeId;
  int? timeCheck;
  dynamic parent;
  dynamic parentName;
  int? level;
  List<dynamic>? nodes;
  dynamic optional;
  bool? choose;
}

class FeePayInfoList with JsonConvert<FeePayInfoList> {
  String? code;
  String? name;
  String? fee;
  int? feeRaw;
  String? text;
  String? timeType;
  String? timeTypeName;
  int? timeValue;
  int? timeField;
  String? promoterCode;
  String? ticketCode;
  bool? choose;
}
