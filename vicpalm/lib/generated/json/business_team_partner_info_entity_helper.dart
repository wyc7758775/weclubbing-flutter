import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_partner_info_entity.dart';

businessTeamPartnerInfoEntityFromJson(BusinessTeamPartnerInfoEntity data, Map<String, dynamic> json) {
	if (json['role'] != null) {
		data.role = json['role'] is String
				? int.tryParse(json['role'])
				: json['role'].toInt();
	}
	if (json['selfData'] != null) {
		data.selfData = BusinessTeamPartnerInfoSelfData().fromJson(json['selfData']);
	}
	if (json['subData'] != null) {
		data.subData = BusinessTeamPartnerInfoSubData().fromJson(json['subData']);
	}
	if (json['headImg'] != null) {
		data.headImg = json['headImg'].toString();
	}
	if (json['name'] != null) {
		data.name = json['name'].toString();
	}
	if (json['clerkId'] != null) {
		data.clerkId = json['clerkId'].toString();
	}
	if (json['userId'] != null) {
		data.userId = json['userId'].toString();
	}
	if (json['subNum'] != null) {
		data.subNum = json['subNum'] is String
				? int.tryParse(json['subNum'])
				: json['subNum'].toInt();
	}
	return data;
}

Map<String, dynamic> businessTeamPartnerInfoEntityToJson(BusinessTeamPartnerInfoEntity entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['role'] = entity.role;
	data['selfData'] = entity.selfData?.toJson();
	data['subData'] = entity.subData?.toJson();
	data['headImg'] = entity.headImg;
	data['name'] = entity.name;
	data['clerkId'] = entity.clerkId;
	data['userId'] = entity.userId;
	data['subNum'] = entity.subNum;
	return data;
}

businessTeamPartnerInfoSelfDataFromJson(BusinessTeamPartnerInfoSelfData data, Map<String, dynamic> json) {
	if (json['brokerage'] != null) {
		data.brokerage = json['brokerage'] is String
				? int.tryParse(json['brokerage'])
				: json['brokerage'].toInt();
	}
	if (json['orderAmount'] != null) {
		data.orderAmount = json['orderAmount'] is String
				? int.tryParse(json['orderAmount'])
				: json['orderAmount'].toInt();
	}
	if (json['orderCount'] != null) {
		data.orderCount = json['orderCount'] is String
				? int.tryParse(json['orderCount'])
				: json['orderCount'].toInt();
	}
	return data;
}

Map<String, dynamic> businessTeamPartnerInfoSelfDataToJson(BusinessTeamPartnerInfoSelfData entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['brokerage'] = entity.brokerage;
	data['orderAmount'] = entity.orderAmount;
	data['orderCount'] = entity.orderCount;
	return data;
}

businessTeamPartnerInfoSubDataFromJson(BusinessTeamPartnerInfoSubData data, Map<String, dynamic> json) {
	if (json['brokerage'] != null) {
		data.brokerage = json['brokerage'] is String
				? int.tryParse(json['brokerage'])
				: json['brokerage'].toInt();
	}
	if (json['orderAmount'] != null) {
		data.orderAmount = json['orderAmount'] is String
				? int.tryParse(json['orderAmount'])
				: json['orderAmount'].toInt();
	}
	if (json['orderCount'] != null) {
		data.orderCount = json['orderCount'] is String
				? int.tryParse(json['orderCount'])
				: json['orderCount'].toInt();
	}
	return data;
}

Map<String, dynamic> businessTeamPartnerInfoSubDataToJson(BusinessTeamPartnerInfoSubData entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['brokerage'] = entity.brokerage;
	data['orderAmount'] = entity.orderAmount;
	data['orderCount'] = entity.orderCount;
	return data;
}