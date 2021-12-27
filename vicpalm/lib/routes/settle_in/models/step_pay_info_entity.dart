import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

///分布支付实体
class StepPayInfoEntity with JsonConvert<StepPayInfoEntity> {
  int? feeUnpay;
  String? stepType;
  int? fee;
  List<StepPayInfoStepList>? stepList;
  @JSONField(name: "list")
  List<StepPayInfoList>? xList;
  String? steps;
  int? feePay;
  String? stepTypeName;
  int? stepIndex;
  int? createdTime;
  String? step;
  String? text;
  int? status;
}

class StepPayInfoStepList with JsonConvert<StepPayInfoStepList> {
  int? modifiedTime;
  String? merchantCode;
  String? code;
  String? batchCode;
  String? fee;
  String? memo;
  int? steps;
  String? payType;
  List<StepPayInfoStepListSettles>? settles;
  int? createdTime;
  String? json;
  int? online;
  String? step;
  String? id;
  String? merchantType;
  int? status;
}

class StepPayInfoStepListSettles with JsonConvert<StepPayInfoStepListSettles> {
  String? code;
  int? fee;
  String? settleType;
}

class StepPayInfoList with JsonConvert<StepPayInfoList> {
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
}

// class StepPayInfoStep with JsonConvert<StepPayInfoStep> {
//   @JSONField(name: "$ref")
//   String? stepInfo;
// }
