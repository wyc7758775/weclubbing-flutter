import 'package:com_weclubbing_vicpalm/routes/customer_data/models/customer_data_agent_list_entity.dart';

customerDataAgentListDataEntityFromJson(CustomerDataAgentListDataEntity data, Map<String, dynamic> json) {
	if (json['nextDisable'] != null) {
		data.nextDisable = json['nextDisable'];
	}
	if (json['count'] != null) {
		data.count = json['count'] is String
				? int.tryParse(json['count'])
				: json['count'].toInt();
	}
	if (json['index'] != null) {
		data.index = json['index'] is String
				? int.tryParse(json['index'])
				: json['index'].toInt();
	}
	if (json['list'] != null) {
		data.xList = (json['list'] as List).map((v) => CustomerDataAgentListItem().fromJson(v)).toList();
	}
	if (json['condition'] != null) {
		data.condition = json['condition'].toString();
	}
	if (json['jumpEnable'] != null) {
		data.jumpEnable = json['jumpEnable'];
	}
	if (json['prevDisable'] != null) {
		data.prevDisable = json['prevDisable'];
	}
	if (json['limit'] != null) {
		data.limit = json['limit'] is String
				? int.tryParse(json['limit'])
				: json['limit'].toInt();
	}
	if (json['jumpDisable'] != null) {
		data.jumpDisable = json['jumpDisable'];
	}
	if (json['page'] != null) {
		data.page = json['page'] is String
				? int.tryParse(json['page'])
				: json['page'].toInt();
	}
	if (json['firstDisable'] != null) {
		data.firstDisable = json['firstDisable'];
	}
	if (json['lastDisable'] != null) {
		data.lastDisable = json['lastDisable'];
	}
	return data;
}

Map<String, dynamic> customerDataAgentListDataEntityToJson(CustomerDataAgentListDataEntity entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['nextDisable'] = entity.nextDisable;
	data['count'] = entity.count;
	data['index'] = entity.index;
	data['list'] =  entity.xList?.map((v) => v.toJson())?.toList();
	data['condition'] = entity.condition;
	data['jumpEnable'] = entity.jumpEnable;
	data['prevDisable'] = entity.prevDisable;
	data['limit'] = entity.limit;
	data['jumpDisable'] = entity.jumpDisable;
	data['page'] = entity.page;
	data['firstDisable'] = entity.firstDisable;
	data['lastDisable'] = entity.lastDisable;
	return data;
}

customerDataAgentListItemFromJson(CustomerDataAgentListItem data, Map<String, dynamic> json) {
	if (json['amount'] != null) {
		data.amount = json['amount'] is String
				? int.tryParse(json['amount'])
				: json['amount'].toInt();
	}
	if (json['address'] != null) {
		data.address = json['address'].toString();
	}
	if (json['headImg'] != null) {
		data.headImg = json['headImg'].toString();
	}
	if (json['lng'] != null) {
		data.lng = json['lng'].toString();
	}
	if (json['agentProductCount'] != null) {
		data.agentProductCount = json['agentProductCount'] is String
				? int.tryParse(json['agentProductCount'])
				: json['agentProductCount'].toInt();
	}
	if (json['orderCount'] != null) {
		data.orderCount = json['orderCount'] is String
				? int.tryParse(json['orderCount'])
				: json['orderCount'].toInt();
	}
	if (json['type'] != null) {
		data.type = json['type'].toString();
	}
	if (json['userName'] != null) {
		data.userName = json['userName'].toString();
	}
	if (json['userId'] != null) {
		data.userId = json['userId'].toString();
	}
	if (json['merchantName'] != null) {
		data.merchantName = json['merchantName'].toString();
	}
	if (json['storeIncome'] != null) {
		data.storeIncome = json['storeIncome'] is String
				? int.tryParse(json['storeIncome'])
				: json['storeIncome'].toInt();
	}
	if (json['slaveMerchant'] != null) {
		data.slaveMerchant = json['slaveMerchant'].toString();
	}
	if (json['userCount'] != null) {
		data.userCount = json['userCount'] is String
				? int.tryParse(json['userCount'])
				: json['userCount'].toInt();
	}
	if (json['phone'] != null) {
		data.phone = json['phone'].toString();
	}
	if (json['masterMerchant'] != null) {
		data.masterMerchant = json['masterMerchant'].toString();
	}
	if (json['time'] != null) {
		data.time = json['time'] is String
				? int.tryParse(json['time'])
				: json['time'].toInt();
	}
	if (json['lat'] != null) {
		data.lat = json['lat'].toString();
	}
	return data;
}

Map<String, dynamic> customerDataAgentListItemToJson(CustomerDataAgentListItem entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['amount'] = entity.amount;
	data['address'] = entity.address;
	data['headImg'] = entity.headImg;
	data['lng'] = entity.lng;
	data['agentProductCount'] = entity.agentProductCount;
	data['orderCount'] = entity.orderCount;
	data['type'] = entity.type;
	data['userName'] = entity.userName;
	data['userId'] = entity.userId;
	data['merchantName'] = entity.merchantName;
	data['storeIncome'] = entity.storeIncome;
	data['slaveMerchant'] = entity.slaveMerchant;
	data['userCount'] = entity.userCount;
	data['phone'] = entity.phone;
	data['masterMerchant'] = entity.masterMerchant;
	data['time'] = entity.time;
	data['lat'] = entity.lat;
	return data;
}