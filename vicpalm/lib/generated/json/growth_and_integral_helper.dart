import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/growth_and_integral.dart';

growthAndIntegralFromJson(GrowthAndIntegral data, Map<String, dynamic> json) {
	if (json['id'] != null) {
		data.id = json['id'].toString();
	}
	if (json['createdTime'] != null) {
		data.createdTime = json['createdTime'].toString();
	}
	if (json['modifiedTime'] != null) {
		data.modifiedTime = json['modifiedTime'].toString();
	}
	if (json['code'] != null) {
		data.code = json['code'].toString();
	}
	if (json['vipStoreCode'] != null) {
		data.vipStoreCode = json['vipStoreCode'].toString();
	}
	if (json['userCode'] != null) {
		data.userCode = json['userCode'].toString();
	}
	if (json['status'] != null) {
		data.status = json['status'].toString();
	}
	if (json['sex'] != null) {
		data.sex = json['sex'];
	}
	if (json['profession'] != null) {
		data.profession = json['profession'];
	}
	if (json['birthday'] != null) {
		data.birthday = json['birthday'];
	}
	if (json['address'] != null) {
		data.address = json['address'];
	}
	if (json['statusName'] != null) {
		data.statusName = json['statusName'].toString();
	}
	if (json['readyPhone'] != null) {
		data.readyPhone = json['readyPhone'];
	}
	if (json['readyBalance'] != null) {
		data.readyBalance = json['readyBalance'] is String
				? int.tryParse(json['readyBalance'])
				: json['readyBalance'].toInt();
	}
	if (json['growthValue'] != null) {
		data.growthValue = json['growthValue'] is String
				? int.tryParse(json['growthValue'])
				: json['growthValue'].toInt();
	}
	if (json['integral'] != null) {
		data.integral = json['integral'] is String
				? int.tryParse(json['integral'])
				: json['integral'].toInt();
	}
	if (json['balance'] != null) {
		data.balance = json['balance'] is String
				? int.tryParse(json['balance'])
				: json['balance'].toInt();
	}
	if (json['balanceYuan'] != null) {
		data.balanceYuan = json['balanceYuan'].toString();
	}
	if (json['vipLevelInfo'] != null) {
		data.vipLevelInfo = json['vipLevelInfo'];
	}
	if (json['nickname'] != null) {
		data.nickname = json['nickname'].toString();
	}
	if (json['phone'] != null) {
		data.phone = json['phone'].toString();
	}
	if (json['headimg'] != null) {
		data.headimg = json['headimg'].toString();
	}
	if (json['userId'] != null) {
		data.userId = json['userId'].toString();
	}
	if (json['tips'] != null) {
		data.tips = json['tips'];
	}
	if (json['historyPage'] != null) {
		data.historyPage = json['historyPage'];
	}
	if (json['historyPageForClient'] != null) {
		data.historyPageForClient = (json['historyPageForClient'] as List).map((v) => GrowthAndIntegralHistoryPageForClient().fromJson(v)).toList();
	}
	if (json['historyPageForClientCount'] != null) {
		data.historyPageForClientCount = json['historyPageForClientCount'] is String
				? int.tryParse(json['historyPageForClientCount'])
				: json['historyPageForClientCount'].toInt();
	}
	if (json['historyPageForClientCurrentCount'] != null) {
		data.historyPageForClientCurrentCount = json['historyPageForClientCurrentCount'] is String
				? int.tryParse(json['historyPageForClientCurrentCount'])
				: json['historyPageForClientCurrentCount'].toInt();
	}
	if (json['historySourceTypes'] != null) {
		data.historySourceTypes = (json['historySourceTypes'] as List).map((v) => GrowthAndIntegralHistorySourceTypes().fromJson(v)).toList();
	}
	if (json['physicalCardID'] != null) {
		data.physicalCardID = json['physicalCardID'];
	}
	if (json['vipType'] != null) {
		data.vipType = json['vipType'].toString();
	}
	if (json['vipTypeName'] != null) {
		data.vipTypeName = json['vipTypeName'].toString();
	}
	if (json['userStatus'] != null) {
		data.userStatus = json['userStatus'].toString();
	}
	if (json['userStatusName'] != null) {
		data.userStatusName = json['userStatusName'].toString();
	}
	if (json['statusEnum'] != null) {
		data.statusEnum = json['statusEnum'].toString();
	}
	return data;
}

Map<String, dynamic> growthAndIntegralToJson(GrowthAndIntegral entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['id'] = entity.id;
	data['createdTime'] = entity.createdTime;
	data['modifiedTime'] = entity.modifiedTime;
	data['code'] = entity.code;
	data['vipStoreCode'] = entity.vipStoreCode;
	data['userCode'] = entity.userCode;
	data['status'] = entity.status;
	data['sex'] = entity.sex;
	data['profession'] = entity.profession;
	data['birthday'] = entity.birthday;
	data['address'] = entity.address;
	data['statusName'] = entity.statusName;
	data['readyPhone'] = entity.readyPhone;
	data['readyBalance'] = entity.readyBalance;
	data['growthValue'] = entity.growthValue;
	data['integral'] = entity.integral;
	data['balance'] = entity.balance;
	data['balanceYuan'] = entity.balanceYuan;
	data['vipLevelInfo'] = entity.vipLevelInfo;
	data['nickname'] = entity.nickname;
	data['phone'] = entity.phone;
	data['headimg'] = entity.headimg;
	data['userId'] = entity.userId;
	data['tips'] = entity.tips;
	data['historyPage'] = entity.historyPage;
	data['historyPageForClient'] =  entity.historyPageForClient?.map((v) => v.toJson())?.toList();
	data['historyPageForClientCount'] = entity.historyPageForClientCount;
	data['historyPageForClientCurrentCount'] = entity.historyPageForClientCurrentCount;
	data['historySourceTypes'] =  entity.historySourceTypes?.map((v) => v.toJson())?.toList();
	data['physicalCardID'] = entity.physicalCardID;
	data['vipType'] = entity.vipType;
	data['vipTypeName'] = entity.vipTypeName;
	data['userStatus'] = entity.userStatus;
	data['userStatusName'] = entity.userStatusName;
	data['statusEnum'] = entity.statusEnum;
	return data;
}

growthAndIntegralHistoryPageForClientFromJson(GrowthAndIntegralHistoryPageForClient data, Map<String, dynamic> json) {
	if (json['keyName'] != null) {
		data.keyName = json['keyName'].toString();
	}
	if (json['value'] != null) {
		data.value = (json['value'] as List).map((v) => GrowthAndIntegralHistoryPageForClientValue().fromJson(v)).toList();
	}
	if (json['sortValue1'] != null) {
		data.sortValue1 = json['sortValue1'] is String
				? int.tryParse(json['sortValue1'])
				: json['sortValue1'].toInt();
	}
	if (json['sortValue2'] != null) {
		data.sortValue2 = json['sortValue2'] is String
				? int.tryParse(json['sortValue2'])
				: json['sortValue2'].toInt();
	}
	return data;
}

Map<String, dynamic> growthAndIntegralHistoryPageForClientToJson(GrowthAndIntegralHistoryPageForClient entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['keyName'] = entity.keyName;
	data['value'] =  entity.value?.map((v) => v.toJson())?.toList();
	data['sortValue1'] = entity.sortValue1;
	data['sortValue2'] = entity.sortValue2;
	return data;
}

growthAndIntegralHistoryPageForClientValueFromJson(GrowthAndIntegralHistoryPageForClientValue data, Map<String, dynamic> json) {
	if (json['id'] != null) {
		data.id = json['id'].toString();
	}
	if (json['createdTime'] != null) {
		data.createdTime = json['createdTime'].toString();
	}
	if (json['modifiedTime'] != null) {
		data.modifiedTime = json['modifiedTime'].toString();
	}
	if (json['code'] != null) {
		data.code = json['code'].toString();
	}
	if (json['vipUserCode'] != null) {
		data.vipUserCode = json['vipUserCode'].toString();
	}
	if (json['value'] != null) {
		data.value = json['value'] is String
				? int.tryParse(json['value'])
				: json['value'].toInt();
	}
	if (json['valueStr'] != null) {
		data.valueStr = json['valueStr'].toString();
	}
	if (json['operation'] != null) {
		data.operation = json['operation'].toString();
	}
	if (json['type'] != null) {
		data.type = json['type'].toString();
	}
	if (json['remarks'] != null) {
		data.remarks = json['remarks'].toString();
	}
	if (json['historySource'] != null) {
		data.historySource = json['historySource'].toString();
	}
	if (json['historySourceName'] != null) {
		data.historySourceName = json['historySourceName'].toString();
	}
	if (json['status'] != null) {
		data.status = json['status'].toString();
	}
	if (json['statusName'] != null) {
		data.statusName = json['statusName'].toString();
	}
	if (json['iconUrl'] != null) {
		data.iconUrl = json['iconUrl'].toString();
	}
	if (json['operationEnum'] != null) {
		data.operationEnum = json['operationEnum'].toString();
	}
	if (json['statusEnum'] != null) {
		data.statusEnum = json['statusEnum'].toString();
	}
	if (json['historySourceEnum'] != null) {
		data.historySourceEnum = json['historySourceEnum'].toString();
	}
	if (json['typeEnum'] != null) {
		data.typeEnum = json['typeEnum'].toString();
	}
	return data;
}

Map<String, dynamic> growthAndIntegralHistoryPageForClientValueToJson(GrowthAndIntegralHistoryPageForClientValue entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['id'] = entity.id;
	data['createdTime'] = entity.createdTime;
	data['modifiedTime'] = entity.modifiedTime;
	data['code'] = entity.code;
	data['vipUserCode'] = entity.vipUserCode;
	data['value'] = entity.value;
	data['valueStr'] = entity.valueStr;
	data['operation'] = entity.operation;
	data['type'] = entity.type;
	data['remarks'] = entity.remarks;
	data['historySource'] = entity.historySource;
	data['historySourceName'] = entity.historySourceName;
	data['status'] = entity.status;
	data['statusName'] = entity.statusName;
	data['iconUrl'] = entity.iconUrl;
	data['operationEnum'] = entity.operationEnum;
	data['statusEnum'] = entity.statusEnum;
	data['historySourceEnum'] = entity.historySourceEnum;
	data['typeEnum'] = entity.typeEnum;
	return data;
}

growthAndIntegralHistorySourceTypesFromJson(GrowthAndIntegralHistorySourceTypes data, Map<String, dynamic> json) {
	if (json['keyName'] != null) {
		data.keyName = json['keyName'].toString();
	}
	if (json['value'] != null) {
		data.value = json['value'].toString();
	}
	if (json['sortValue1'] != null) {
		data.sortValue1 = json['sortValue1'] is String
				? int.tryParse(json['sortValue1'])
				: json['sortValue1'].toInt();
	}
	if (json['sortValue2'] != null) {
		data.sortValue2 = json['sortValue2'] is String
				? int.tryParse(json['sortValue2'])
				: json['sortValue2'].toInt();
	}
	return data;
}

Map<String, dynamic> growthAndIntegralHistorySourceTypesToJson(GrowthAndIntegralHistorySourceTypes entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['keyName'] = entity.keyName;
	data['value'] = entity.value;
	data['sortValue1'] = entity.sortValue1;
	data['sortValue2'] = entity.sortValue2;
	return data;
}