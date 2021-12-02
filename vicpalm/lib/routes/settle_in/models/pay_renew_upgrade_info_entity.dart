import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

///续费实体
class PayRenewUpgradeInfoEntity with JsonConvert<PayRenewUpgradeInfoEntity> {
  int? fee;
  int? channel;
  dynamic ticketErrorCode;
  dynamic mainStoreCode;
  String? type;
  int? offline;
  String? protocol;
  int? stepDeposit;
  String? text;
  String? merchantType;
  dynamic agreement;
  int? ultimate;
  dynamic errorMessage;
  int? merchant;
  List<PayRenewUpgradeInfoServices>? services;
  @JSONField(name: "list")
  List<PayRenewUpgradeInfoList>? xList;
  int? stepOnlineOnce;
  String? url;
  dynamic payServices;
  int? stepOfflineOnce;
  int? stepFee;
  int? stepOnlineMore;
  int? online;
  PayRenewUpgradeInfoPayDetail? payDetail;
  String? promoterCode;
}

class PayRenewUpgradeInfoServices
    with JsonConvert<PayRenewUpgradeInfoServices> {
  int? modifiedTime;
  dynamic parent;
  String? code;
  int? hidden;
  int? feep;
  int? fee;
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
  dynamic ticketCode;
  int? timeCheck;
  int? level;
  int? timeField;
  dynamic optional;
  int? sort;
  dynamic parentName;
  List<dynamic>? nodes;
  String? timeText;
  String? name;
}

class PayRenewUpgradeInfoList with JsonConvert<PayRenewUpgradeInfoList> {
  String? code;
  int? fee;
  int? timeField;
  String? name;
  String? timeType;
  String? timeTypeName;
  String? text;
  int? timeValue;
  String? ticketCode;
  int? feeRaw;
  String? promoterCode;
  bool? choose;
}

class PayRenewUpgradeInfoPayDetail
    with JsonConvert<PayRenewUpgradeInfoPayDetail> {
  String? img;
  bool? ticketError;
  String? imgBtn;
  int? feeValid;
  int? fee;
  int? channel;
  String? promoterSettleIncomeId;
  int? settle;
  String? typeName;
  String? description;
  dynamic ticketErrorCode;
  String? imgItem;
  dynamic mainStoreCode;
  String? title;
  String? type;
  int? feeRaw;
  String? groupIcon;
  String? protocol;
  String? typeTime;
  dynamic json;
  int? feeValue;
  String? merchantType;
  dynamic ticketCode;
  dynamic agreement;
  String? labelPay;
  int? ultimate;
  int? timeField;
  int? merchant;
  String? url;
  String? groupName;
  int? typeOff;
  String? typeText;
  String? name;
  String? roleName;
  String? promoterCode;
}
