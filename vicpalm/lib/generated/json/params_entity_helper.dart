import 'package:com_weclubbing_vicpalm/routes/goods/models/params_entity.dart';

paramsEntityFromJson(ParamsEntity data, Map<String, dynamic> json) {
	if (json['agentNum'] != null) {
		data.agentNum = json['agentNum'] is String
				? int.tryParse(json['agentNum'])
				: json['agentNum'].toInt();
	}
	if (json['receiveTime'] != null) {
		data.receiveTime = json['receiveTime'] is String
				? int.tryParse(json['receiveTime'])
				: json['receiveTime'].toInt();
	}
	if (json['trackingTime'] != null) {
		data.trackingTime = json['trackingTime'] is String
				? int.tryParse(json['trackingTime'])
				: json['trackingTime'].toInt();
	}
	if (json['orderNum'] != null) {
		data.orderNum = json['orderNum'] is String
				? int.tryParse(json['orderNum'])
				: json['orderNum'].toInt();
	}
	return data;
}

Map<String, dynamic> paramsEntityToJson(ParamsEntity entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['agentNum'] = entity.agentNum;
	data['receiveTime'] = entity.receiveTime;
	data['trackingTime'] = entity.trackingTime;
	data['orderNum'] = entity.orderNum;
	return data;
}