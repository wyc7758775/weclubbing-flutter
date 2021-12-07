import 'package:com_weclubbing_vicpalm/routes/settle_in/models/pay_renew_upgrade_info_entity.dart';

payRenewUpgradeInfoEntityFromJson(PayRenewUpgradeInfoEntity data, Map<String, dynamic> json) {
	if (json['fee'] != null) {
		data.fee = json['fee'] is String
				? int.tryParse(json['fee'])
				: json['fee'].toInt();
	}
	if (json['channel'] != null) {
		data.channel = json['channel'] is String
				? int.tryParse(json['channel'])
				: json['channel'].toInt();
	}
	if (json['ticketErrorCode'] != null) {
		data.ticketErrorCode = json['ticketErrorCode'];
	}
	if (json['mainStoreCode'] != null) {
		data.mainStoreCode = json['mainStoreCode'];
	}
	if (json['type'] != null) {
		data.type = json['type'].toString();
	}
	if (json['offline'] != null) {
		data.offline = json['offline'] is String
				? int.tryParse(json['offline'])
				: json['offline'].toInt();
	}
	if (json['protocol'] != null) {
		data.protocol = json['protocol'].toString();
	}
	if (json['stepDeposit'] != null) {
		data.stepDeposit = json['stepDeposit'] is String
				? int.tryParse(json['stepDeposit'])
				: json['stepDeposit'].toInt();
	}
	if (json['text'] != null) {
		data.text = json['text'].toString();
	}
	if (json['merchantType'] != null) {
		data.merchantType = json['merchantType'].toString();
	}
	if (json['agreement'] != null) {
		data.agreement = json['agreement'];
	}
	if (json['ultimate'] != null) {
		data.ultimate = json['ultimate'] is String
				? int.tryParse(json['ultimate'])
				: json['ultimate'].toInt();
	}
	if (json['errorMessage'] != null) {
		data.errorMessage = json['errorMessage'];
	}
	if (json['merchant'] != null) {
		data.merchant = json['merchant'] is String
				? int.tryParse(json['merchant'])
				: json['merchant'].toInt();
	}
	if (json['services'] != null) {
		data.services = (json['services'] as List).map((v) => PayRenewUpgradeInfoServices().fromJson(v)).toList();
	}
	if (json['list'] != null) {
		data.xList = (json['list'] as List).map((v) => PayRenewUpgradeInfoList().fromJson(v)).toList();
	}
	if (json['stepOnlineOnce'] != null) {
		data.stepOnlineOnce = json['stepOnlineOnce'] is String
				? int.tryParse(json['stepOnlineOnce'])
				: json['stepOnlineOnce'].toInt();
	}
	if (json['url'] != null) {
		data.url = json['url'].toString();
	}
	if (json['payServices'] != null) {
		data.payServices = json['payServices'];
	}
	if (json['stepOfflineOnce'] != null) {
		data.stepOfflineOnce = json['stepOfflineOnce'] is String
				? int.tryParse(json['stepOfflineOnce'])
				: json['stepOfflineOnce'].toInt();
	}
	if (json['stepFee'] != null) {
		data.stepFee = json['stepFee'] is String
				? int.tryParse(json['stepFee'])
				: json['stepFee'].toInt();
	}
	if (json['stepOnlineMore'] != null) {
		data.stepOnlineMore = json['stepOnlineMore'] is String
				? int.tryParse(json['stepOnlineMore'])
				: json['stepOnlineMore'].toInt();
	}
	if (json['online'] != null) {
		data.online = json['online'] is String
				? int.tryParse(json['online'])
				: json['online'].toInt();
	}
	if (json['payDetail'] != null) {
		data.payDetail = PayRenewUpgradeInfoPayDetail().fromJson(json['payDetail']);
	}
	if (json['promoterCode'] != null) {
		data.promoterCode = json['promoterCode'].toString();
	}
	return data;
}

Map<String, dynamic> payRenewUpgradeInfoEntityToJson(PayRenewUpgradeInfoEntity entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['fee'] = entity.fee;
	data['channel'] = entity.channel;
	data['ticketErrorCode'] = entity.ticketErrorCode;
	data['mainStoreCode'] = entity.mainStoreCode;
	data['type'] = entity.type;
	data['offline'] = entity.offline;
	data['protocol'] = entity.protocol;
	data['stepDeposit'] = entity.stepDeposit;
	data['text'] = entity.text;
	data['merchantType'] = entity.merchantType;
	data['agreement'] = entity.agreement;
	data['ultimate'] = entity.ultimate;
	data['errorMessage'] = entity.errorMessage;
	data['merchant'] = entity.merchant;
	data['services'] =  entity.services?.map((v) => v.toJson())?.toList();
	data['list'] =  entity.xList?.map((v) => v.toJson())?.toList();
	data['stepOnlineOnce'] = entity.stepOnlineOnce;
	data['url'] = entity.url;
	data['payServices'] = entity.payServices;
	data['stepOfflineOnce'] = entity.stepOfflineOnce;
	data['stepFee'] = entity.stepFee;
	data['stepOnlineMore'] = entity.stepOnlineMore;
	data['online'] = entity.online;
	data['payDetail'] = entity.payDetail?.toJson();
	data['promoterCode'] = entity.promoterCode;
	return data;
}

payRenewUpgradeInfoServicesFromJson(PayRenewUpgradeInfoServices data, Map<String, dynamic> json) {
	if (json['modifiedTime'] != null) {
		data.modifiedTime = json['modifiedTime'] is String
				? int.tryParse(json['modifiedTime'])
				: json['modifiedTime'].toInt();
	}
	if (json['parent'] != null) {
		data.parent = json['parent'];
	}
	if (json['code'] != null) {
		data.code = json['code'].toString();
	}
	if (json['hidden'] != null) {
		data.hidden = json['hidden'] is String
				? int.tryParse(json['hidden'])
				: json['hidden'].toInt();
	}
	if (json['feep'] != null) {
		data.feep = json['feep'] is String
				? int.tryParse(json['feep'])
				: json['feep'].toInt();
	}
	if (json['fee'] != null) {
		data.fee = json['fee'] is String
				? int.tryParse(json['fee'])
				: json['fee'].toInt();
	}
	if (json['promoterSettleIncomeId'] != null) {
		data.promoterSettleIncomeId = json['promoterSettleIncomeId'].toString();
	}
	if (json['description'] != null) {
		data.description = json['description'].toString();
	}
	if (json['timeType'] != null) {
		data.timeType = json['timeType'].toString();
	}
	if (json['timeTypeName'] != null) {
		data.timeTypeName = json['timeTypeName'].toString();
	}
	if (json['timeValue'] != null) {
		data.timeValue = json['timeValue'] is String
				? int.tryParse(json['timeValue'])
				: json['timeValue'].toInt();
	}
	if (json['title'] != null) {
		data.title = json['title'].toString();
	}
	if (json['type'] != null) {
		data.type = json['type'].toString();
	}
	if (json['products'] != null) {
		data.products = json['products'];
	}
	if (json['createdTime'] != null) {
		data.createdTime = json['createdTime'] is String
				? int.tryParse(json['createdTime'])
				: json['createdTime'].toInt();
	}
	if (json['id'] != null) {
		data.id = json['id'].toString();
	}
	if (json['ticketCode'] != null) {
		data.ticketCode = json['ticketCode'];
	}
	if (json['timeCheck'] != null) {
		data.timeCheck = json['timeCheck'] is String
				? int.tryParse(json['timeCheck'])
				: json['timeCheck'].toInt();
	}
	if (json['level'] != null) {
		data.level = json['level'] is String
				? int.tryParse(json['level'])
				: json['level'].toInt();
	}
	if (json['timeField'] != null) {
		data.timeField = json['timeField'] is String
				? int.tryParse(json['timeField'])
				: json['timeField'].toInt();
	}
	if (json['optional'] != null) {
		data.optional = json['optional'];
	}
	if (json['sort'] != null) {
		data.sort = json['sort'] is String
				? int.tryParse(json['sort'])
				: json['sort'].toInt();
	}
	if (json['parentName'] != null) {
		data.parentName = json['parentName'];
	}
	if (json['nodes'] != null) {
		data.nodes = (json['nodes'] as List).map((v) => v).toList().cast<dynamic>();
	}
	if (json['timeText'] != null) {
		data.timeText = json['timeText'].toString();
	}
	if (json['name'] != null) {
		data.name = json['name'].toString();
	}
	return data;
}

Map<String, dynamic> payRenewUpgradeInfoServicesToJson(PayRenewUpgradeInfoServices entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['modifiedTime'] = entity.modifiedTime;
	data['parent'] = entity.parent;
	data['code'] = entity.code;
	data['hidden'] = entity.hidden;
	data['feep'] = entity.feep;
	data['fee'] = entity.fee;
	data['promoterSettleIncomeId'] = entity.promoterSettleIncomeId;
	data['description'] = entity.description;
	data['timeType'] = entity.timeType;
	data['timeTypeName'] = entity.timeTypeName;
	data['timeValue'] = entity.timeValue;
	data['title'] = entity.title;
	data['type'] = entity.type;
	data['products'] = entity.products;
	data['createdTime'] = entity.createdTime;
	data['id'] = entity.id;
	data['ticketCode'] = entity.ticketCode;
	data['timeCheck'] = entity.timeCheck;
	data['level'] = entity.level;
	data['timeField'] = entity.timeField;
	data['optional'] = entity.optional;
	data['sort'] = entity.sort;
	data['parentName'] = entity.parentName;
	data['nodes'] = entity.nodes;
	data['timeText'] = entity.timeText;
	data['name'] = entity.name;
	return data;
}

<<<<<<< HEAD
payRenewUpgradeInfoListFromJson(PayRenewUpgradeInfoList data, Map<String, dynamic> json) {
	if (json['code'] != null) {
		data.code = json['code'].toString();
	}
	if (json['fee'] != null) {
		data.fee = json['fee'] is String
				? int.tryParse(json['fee'])
				: json['fee'].toInt();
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
		data.ticketCode = json['ticketCode'];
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

Map<String, dynamic> payRenewUpgradeInfoListToJson(PayRenewUpgradeInfoList entity) {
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
=======
payRenewUpgradeInfoListFromJson(
    PayRenewUpgradeInfoList data, Map<String, dynamic> json) {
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
  if (json['choose'] != null) {
    data.choose = json['choose'];
  }
  return data;
}

Map<String, dynamic> payRenewUpgradeInfoListToJson(
    PayRenewUpgradeInfoList entity) {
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
  data['choose'] = entity.choose;
  return data;
>>>>>>> 698a6b84ef706f7cc4d7c6aeea19574b3add0964
}

payRenewUpgradeInfoPayDetailFromJson(PayRenewUpgradeInfoPayDetail data, Map<String, dynamic> json) {
	if (json['img'] != null) {
		data.img = json['img'].toString();
	}
	if (json['ticketError'] != null) {
		data.ticketError = json['ticketError'];
	}
	if (json['imgBtn'] != null) {
		data.imgBtn = json['imgBtn'].toString();
	}
	if (json['feeValid'] != null) {
		data.feeValid = json['feeValid'] is String
				? int.tryParse(json['feeValid'])
				: json['feeValid'].toInt();
	}
	if (json['fee'] != null) {
		data.fee = json['fee'] is String
				? int.tryParse(json['fee'])
				: json['fee'].toInt();
	}
	if (json['channel'] != null) {
		data.channel = json['channel'] is String
				? int.tryParse(json['channel'])
				: json['channel'].toInt();
	}
	if (json['promoterSettleIncomeId'] != null) {
		data.promoterSettleIncomeId = json['promoterSettleIncomeId'].toString();
	}
	if (json['settle'] != null) {
		data.settle = json['settle'] is String
				? int.tryParse(json['settle'])
				: json['settle'].toInt();
	}
	if (json['typeName'] != null) {
		data.typeName = json['typeName'].toString();
	}
	if (json['description'] != null) {
		data.description = json['description'].toString();
	}
	if (json['ticketErrorCode'] != null) {
		data.ticketErrorCode = json['ticketErrorCode'];
	}
	if (json['imgItem'] != null) {
		data.imgItem = json['imgItem'].toString();
	}
	if (json['mainStoreCode'] != null) {
		data.mainStoreCode = json['mainStoreCode'];
	}
	if (json['title'] != null) {
		data.title = json['title'].toString();
	}
	if (json['type'] != null) {
		data.type = json['type'].toString();
	}
	if (json['feeRaw'] != null) {
		data.feeRaw = json['feeRaw'] is String
				? int.tryParse(json['feeRaw'])
				: json['feeRaw'].toInt();
	}
	if (json['groupIcon'] != null) {
		data.groupIcon = json['groupIcon'].toString();
	}
	if (json['protocol'] != null) {
		data.protocol = json['protocol'].toString();
	}
	if (json['typeTime'] != null) {
		data.typeTime = json['typeTime'].toString();
	}
	if (json['json'] != null) {
		data.json = json['json'];
	}
	if (json['feeValue'] != null) {
		data.feeValue = json['feeValue'] is String
				? int.tryParse(json['feeValue'])
				: json['feeValue'].toInt();
	}
	if (json['merchantType'] != null) {
		data.merchantType = json['merchantType'].toString();
	}
	if (json['ticketCode'] != null) {
		data.ticketCode = json['ticketCode'];
	}
	if (json['agreement'] != null) {
		data.agreement = json['agreement'];
	}
	if (json['labelPay'] != null) {
		data.labelPay = json['labelPay'].toString();
	}
	if (json['ultimate'] != null) {
		data.ultimate = json['ultimate'] is String
				? int.tryParse(json['ultimate'])
				: json['ultimate'].toInt();
	}
	if (json['timeField'] != null) {
		data.timeField = json['timeField'] is String
				? int.tryParse(json['timeField'])
				: json['timeField'].toInt();
	}
	if (json['merchant'] != null) {
		data.merchant = json['merchant'] is String
				? int.tryParse(json['merchant'])
				: json['merchant'].toInt();
	}
	if (json['url'] != null) {
		data.url = json['url'].toString();
	}
	if (json['groupName'] != null) {
		data.groupName = json['groupName'].toString();
	}
	if (json['typeOff'] != null) {
		data.typeOff = json['typeOff'] is String
				? int.tryParse(json['typeOff'])
				: json['typeOff'].toInt();
	}
	if (json['typeText'] != null) {
		data.typeText = json['typeText'].toString();
	}
	if (json['name'] != null) {
		data.name = json['name'].toString();
	}
	if (json['roleName'] != null) {
		data.roleName = json['roleName'].toString();
	}
	if (json['promoterCode'] != null) {
		data.promoterCode = json['promoterCode'].toString();
	}
	return data;
}

Map<String, dynamic> payRenewUpgradeInfoPayDetailToJson(PayRenewUpgradeInfoPayDetail entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['img'] = entity.img;
	data['ticketError'] = entity.ticketError;
	data['imgBtn'] = entity.imgBtn;
	data['feeValid'] = entity.feeValid;
	data['fee'] = entity.fee;
	data['channel'] = entity.channel;
	data['promoterSettleIncomeId'] = entity.promoterSettleIncomeId;
	data['settle'] = entity.settle;
	data['typeName'] = entity.typeName;
	data['description'] = entity.description;
	data['ticketErrorCode'] = entity.ticketErrorCode;
	data['imgItem'] = entity.imgItem;
	data['mainStoreCode'] = entity.mainStoreCode;
	data['title'] = entity.title;
	data['type'] = entity.type;
	data['feeRaw'] = entity.feeRaw;
	data['groupIcon'] = entity.groupIcon;
	data['protocol'] = entity.protocol;
	data['typeTime'] = entity.typeTime;
	data['json'] = entity.json;
	data['feeValue'] = entity.feeValue;
	data['merchantType'] = entity.merchantType;
	data['ticketCode'] = entity.ticketCode;
	data['agreement'] = entity.agreement;
	data['labelPay'] = entity.labelPay;
	data['ultimate'] = entity.ultimate;
	data['timeField'] = entity.timeField;
	data['merchant'] = entity.merchant;
	data['url'] = entity.url;
	data['groupName'] = entity.groupName;
	data['typeOff'] = entity.typeOff;
	data['typeText'] = entity.typeText;
	data['name'] = entity.name;
	data['roleName'] = entity.roleName;
	data['promoterCode'] = entity.promoterCode;
	return data;
}