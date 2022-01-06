import 'package:com_weclubbing_vicpalm/routes/customer_data/models/customer_data_statistics_of_line_chart_entity.dart';

customerDataStatisticsOfLineChartEntityFromJson(CustomerDataStatisticsOfLineChartEntity data, Map<String, dynamic> json) {
	if (json['firstAndRepeatStatus'] != null) {
		data.firstAndRepeatStatus = json['firstAndRepeatStatus'];
	}
	if (json['attract'] != null) {
		data.attract = (json['attract'] as List).map((v) => CustomerDataStatisticsOfLineChartAttract().fromJson(v)).toList();
	}
	if (json['order'] != null) {
		data.order = (json['order'] as List).map((v) => CustomerDataStatisticsOfLineChartOrder().fromJson(v)).toList();
	}
	return data;
}

Map<String, dynamic> customerDataStatisticsOfLineChartEntityToJson(CustomerDataStatisticsOfLineChartEntity entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['firstAndRepeatStatus'] = entity.firstAndRepeatStatus;
	data['attract'] =  entity.attract?.map((v) => v.toJson())?.toList();
	data['order'] =  entity.order?.map((v) => v.toJson())?.toList();
	return data;
}

customerDataStatisticsOfLineChartAttractFromJson(CustomerDataStatisticsOfLineChartAttract data, Map<String, dynamic> json) {
	if (json['date'] != null) {
		data.date = json['date'].toString();
	}
	if (json['firstBuy_count'] != null) {
		data.firstbuyCount = json['firstBuy_count'] is String
				? int.tryParse(json['firstBuy_count'])
				: json['firstBuy_count'].toInt();
	}
	if (json['repeatBuy_count'] != null) {
		data.repeatbuyCount = json['repeatBuy_count'] is String
				? int.tryParse(json['repeatBuy_count'])
				: json['repeatBuy_count'].toInt();
	}
	return data;
}

Map<String, dynamic> customerDataStatisticsOfLineChartAttractToJson(CustomerDataStatisticsOfLineChartAttract entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['date'] = entity.date;
	data['firstBuy_count'] = entity.firstbuyCount;
	data['repeatBuy_count'] = entity.repeatbuyCount;
	return data;
}

customerDataStatisticsOfLineChartOrderFromJson(CustomerDataStatisticsOfLineChartOrder data, Map<String, dynamic> json) {
	if (json['date'] != null) {
		data.date = json['date'].toString();
	}
	if (json['pay_count'] != null) {
		data.payCount = json['pay_count'] is String
				? int.tryParse(json['pay_count'])
				: json['pay_count'].toInt();
	}
	if (json['down_count'] != null) {
		data.downCount = json['down_count'] is String
				? int.tryParse(json['down_count'])
				: json['down_count'].toInt();
	}
	return data;
}

Map<String, dynamic> customerDataStatisticsOfLineChartOrderToJson(CustomerDataStatisticsOfLineChartOrder entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['date'] = entity.date;
	data['pay_count'] = entity.payCount;
	data['down_count'] = entity.downCount;
	return data;
}