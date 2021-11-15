import 'package:com_weclubbing_vicpalm/routes/order/models/test_entity.dart';

testEntityFromJson(TestEntity data, Map<String, dynamic> json) {
	if (json['id'] != null) {
		data.id = json['id'].toString();
	}
	if (json['createdTime'] != null) {
		data.createdTime = json['createdTime'] is String
				? int.tryParse(json['createdTime'])
				: json['createdTime'].toInt();
	}
	if (json['modifiedTime'] != null) {
		data.modifiedTime = json['modifiedTime'] is String
				? int.tryParse(json['modifiedTime'])
				: json['modifiedTime'].toInt();
	}
	if (json['status'] != null) {
		data.status = json['status'] is String
				? int.tryParse(json['status'])
				: json['status'].toInt();
	}
	if (json['code'] != null) {
		data.code = json['code'].toString();
	}
	if (json['userCode'] != null) {
		data.userCode = json['userCode'].toString();
	}
	if (json['userNickname'] != null) {
		data.userNickname = json['userNickname'];
	}
	if (json['eventCode'] != null) {
		data.eventCode = json['eventCode'].toString();
	}
	if (json['productCode'] != null) {
		data.productCode = json['productCode'].toString();
	}
	if (json['storeCode'] != null) {
		data.storeCode = json['storeCode'].toString();
	}
	if (json['customerOrderCode'] != null) {
		data.customerOrderCode = json['customerOrderCode'].toString();
	}
	if (json['isVisible'] != null) {
		data.isVisible = json['isVisible'] is String
				? int.tryParse(json['isVisible'])
				: json['isVisible'].toInt();
	}
	if (json['name'] != null) {
		data.name = json['name'].toString();
	}
	if (json['typeCode'] != null) {
		data.typeCode = json['typeCode'].toString();
	}
	if (json['startTime'] != null) {
		data.startTime = json['startTime'] is String
				? int.tryParse(json['startTime'])
				: json['startTime'].toInt();
	}
	if (json['endTime'] != null) {
		data.endTime = json['endTime'] is String
				? int.tryParse(json['endTime'])
				: json['endTime'].toInt();
	}
	if (json['value'] != null) {
		data.value = json['value'] is String
				? int.tryParse(json['value'])
				: json['value'].toInt();
	}
	if (json['operation'] != null) {
		data.operation = json['operation'].toString();
	}
	if (json['minPrice'] != null) {
		data.minPrice = json['minPrice'] is String
				? int.tryParse(json['minPrice'])
				: json['minPrice'].toInt();
	}
	if (json['typeCount'] != null) {
		data.typeCount = json['typeCount'] is String
				? int.tryParse(json['typeCount'])
				: json['typeCount'].toInt();
	}
	if (json['skuProperties'] != null) {
		data.skuProperties = json['skuProperties'].toString();
	}
	if (json['onshelfCode'] != null) {
		data.onshelfCode = json['onshelfCode'].toString();
	}
	if (json['batchCode'] != null) {
		data.batchCode = json['batchCode'];
	}
	if (json['cartCode'] != null) {
		data.cartCode = json['cartCode'];
	}
	if (json['type'] != null) {
		data.type = json['type'];
	}
	if (json['typeCodeName'] != null) {
		data.typeCodeName = json['typeCodeName'].toString();
	}
	if (json['typeCodeEnum'] != null) {
		data.typeCodeEnum = json['typeCodeEnum'].toString();
	}
	if (json['operationEnum'] != null) {
		data.operationEnum = json['operationEnum'].toString();
	}
	if (json['valueYuan'] != null) {
		data.valueYuan = json['valueYuan'] is String
				? int.tryParse(json['valueYuan'])
				: json['valueYuan'].toInt();
	}
	if (json['statusStr'] != null) {
		data.statusStr = json['statusStr'].toString();
	}
	return data;
}

Map<String, dynamic> testEntityToJson(TestEntity entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['id'] = entity.id;
	data['createdTime'] = entity.createdTime;
	data['modifiedTime'] = entity.modifiedTime;
	data['status'] = entity.status;
	data['code'] = entity.code;
	data['userCode'] = entity.userCode;
	data['userNickname'] = entity.userNickname;
	data['eventCode'] = entity.eventCode;
	data['productCode'] = entity.productCode;
	data['storeCode'] = entity.storeCode;
	data['customerOrderCode'] = entity.customerOrderCode;
	data['isVisible'] = entity.isVisible;
	data['name'] = entity.name;
	data['typeCode'] = entity.typeCode;
	data['startTime'] = entity.startTime;
	data['endTime'] = entity.endTime;
	data['value'] = entity.value;
	data['operation'] = entity.operation;
	data['minPrice'] = entity.minPrice;
	data['typeCount'] = entity.typeCount;
	data['skuProperties'] = entity.skuProperties;
	data['onshelfCode'] = entity.onshelfCode;
	data['batchCode'] = entity.batchCode;
	data['cartCode'] = entity.cartCode;
	data['type'] = entity.type;
	data['typeCodeName'] = entity.typeCodeName;
	data['typeCodeEnum'] = entity.typeCodeEnum;
	data['operationEnum'] = entity.operationEnum;
	data['valueYuan'] = entity.valueYuan;
	data['statusStr'] = entity.statusStr;
	return data;
}