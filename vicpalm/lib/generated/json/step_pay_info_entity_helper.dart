import 'package:com_weclubbing_vicpalm/routes/settle_in/models/step_pay_info_entity.dart';

stepPayInfoEntityFromJson(StepPayInfoEntity data, Map<String, dynamic> json) {
  if (json['feeUnpay'] != null) {
    data.feeUnpay = json['feeUnpay'] is String
        ? int.tryParse(json['feeUnpay'])
        : json['feeUnpay'].toInt();
  }
  if (json['stepType'] != null) {
    data.stepType = json['stepType'].toString();
  }
  if (json['fee'] != null) {
    data.fee =
        json['fee'] is String ? int.tryParse(json['fee']) : json['fee'].toInt();
  }
  if (json['stepList'] != null) {
    data.stepList = (json['stepList'] as List)
        .map((v) => StepPayInfoStepList().fromJson(v))
        .toList();
  }
  if (json['list'] != null) {
    data.xList = (json['list'] as List)
        .map((v) => StepPayInfoList().fromJson(v))
        .toList();
  }
  if (json['steps'] != null) {
    data.steps = json['steps'].toString();
  }
  if (json['feePay'] != null) {
    data.feePay = json['feePay'] is String
        ? int.tryParse(json['feePay'])
        : json['feePay'].toInt();
  }
  if (json['stepTypeName'] != null) {
    data.stepTypeName = json['stepTypeName'].toString();
  }
  if (json['stepIndex'] != null) {
    data.stepIndex = json['stepIndex'] is String
        ? int.tryParse(json['stepIndex'])
        : json['stepIndex'].toInt();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['step'] != null) {
    data.step = json['step'].toString();
  }
  if (json['text'] != null) {
    data.text = json['text'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  return data;
}

Map<String, dynamic> stepPayInfoEntityToJson(StepPayInfoEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['feeUnpay'] = entity.feeUnpay;
  data['stepType'] = entity.stepType;
  data['fee'] = entity.fee;
  data['stepList'] = entity.stepList?.map((v) => v.toJson())?.toList();
  data['list'] = entity.xList?.map((v) => v.toJson())?.toList();
  data['steps'] = entity.steps;
  data['feePay'] = entity.feePay;
  data['stepTypeName'] = entity.stepTypeName;
  data['stepIndex'] = entity.stepIndex;
  data['createdTime'] = entity.createdTime;
  data['step'] = entity.step;
  data['text'] = entity.text;
  data['status'] = entity.status;
  return data;
}

stepPayInfoStepListFromJson(
    StepPayInfoStepList data, Map<String, dynamic> json) {
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['batchCode'] != null) {
    data.batchCode = json['batchCode'].toString();
  }
  if (json['fee'] != null) {
    data.fee = json['fee'].toString();
  }
  if (json['memo'] != null) {
    data.memo = json['memo'].toString();
  }
  if (json['steps'] != null) {
    data.steps = json['steps'] is String
        ? int.tryParse(json['steps'])
        : json['steps'].toInt();
  }
  if (json['payType'] != null) {
    data.payType = json['payType'].toString();
  }
  if (json['settles'] != null) {
    data.settles = (json['settles'] as List)
        .map((v) => StepPayInfoStepListSettles().fromJson(v))
        .toList();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['json'] != null) {
    data.json = json['json'].toString();
  }
  if (json['online'] != null) {
    data.online = json['online'] is String
        ? int.tryParse(json['online'])
        : json['online'].toInt();
  }
  if (json['step'] != null) {
    data.step = json['step'].toString();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  return data;
}

Map<String, dynamic> stepPayInfoStepListToJson(StepPayInfoStepList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['modifiedTime'] = entity.modifiedTime;
  data['merchantCode'] = entity.merchantCode;
  data['code'] = entity.code;
  data['batchCode'] = entity.batchCode;
  data['fee'] = entity.fee;
  data['memo'] = entity.memo;
  data['steps'] = entity.steps;
  data['payType'] = entity.payType;
  data['settles'] = entity.settles?.map((v) => v.toJson())?.toList();
  data['createdTime'] = entity.createdTime;
  data['json'] = entity.json;
  data['online'] = entity.online;
  data['step'] = entity.step;
  data['id'] = entity.id;
  data['merchantType'] = entity.merchantType;
  data['status'] = entity.status;
  return data;
}

stepPayInfoStepListSettlesFromJson(
    StepPayInfoStepListSettles data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['fee'] != null) {
    data.fee =
        json['fee'] is String ? int.tryParse(json['fee']) : json['fee'].toInt();
  }
  if (json['settleType'] != null) {
    data.settleType = json['settleType'].toString();
  }
  return data;
}

Map<String, dynamic> stepPayInfoStepListSettlesToJson(
    StepPayInfoStepListSettles entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['fee'] = entity.fee;
  data['settleType'] = entity.settleType;
  return data;
}

stepPayInfoListFromJson(StepPayInfoList data, Map<String, dynamic> json) {
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['fee'] != null) {
    data.fee =
        json['fee'] is String ? int.tryParse(json['fee']) : json['fee'].toInt();
  }
  if (json['timeField'] != null) {
    data.timeField = json['timeField'] is String
        ? int.tryParse(json['timeField'])
        : json['timeField'].toInt();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['timeType'] != null) {
    data.timeType = json['timeType'].toString();
  }
  if (json['timeTypeName'] != null) {
    data.timeTypeName = json['timeTypeName'].toString();
  }
  if (json['text'] != null) {
    data.text = json['text'].toString();
  }
  if (json['timeValue'] != null) {
    data.timeValue = json['timeValue'] is String
        ? int.tryParse(json['timeValue'])
        : json['timeValue'].toInt();
  }
  if (json['ticketCode'] != null) {
    data.ticketCode = json['ticketCode'].toString();
  }
  if (json['feeRaw'] != null) {
    data.feeRaw = json['feeRaw'] is String
        ? int.tryParse(json['feeRaw'])
        : json['feeRaw'].toInt();
  }
  if (json['promoterCode'] != null) {
    data.promoterCode = json['promoterCode'].toString();
  }
  return data;
}

Map<String, dynamic> stepPayInfoListToJson(StepPayInfoList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['code'] = entity.code;
  data['fee'] = entity.fee;
  data['timeField'] = entity.timeField;
  data['name'] = entity.name;
  data['timeType'] = entity.timeType;
  data['timeTypeName'] = entity.timeTypeName;
  data['text'] = entity.text;
  data['timeValue'] = entity.timeValue;
  data['ticketCode'] = entity.ticketCode;
  data['feeRaw'] = entity.feeRaw;
  data['promoterCode'] = entity.promoterCode;
  return data;
}
