import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_opt_entity.dart';

customerOptEntityFromJson(CustomerOptEntity data, Map<String, dynamic> json) {
	if (json['merchant_shares'] != null) {
		data.merchantShares = json['merchant_shares'] is String
				? int.tryParse(json['merchant_shares'])
				: json['merchant_shares'].toInt();
	}
	if (json['merchant_views'] != null) {
		data.merchantViews = json['merchant_views'] is String
				? int.tryParse(json['merchant_views'])
				: json['merchant_views'].toInt();
	}
	if (json['clerk_views'] != null) {
		data.clerkViews = json['clerk_views'] is String
				? int.tryParse(json['clerk_views'])
				: json['clerk_views'].toInt();
	}
	if (json['clerk_shares'] != null) {
		data.clerkShares = json['clerk_shares'] is String
				? int.tryParse(json['clerk_shares'])
				: json['clerk_shares'].toInt();
	}
	if (json['order_shares'] != null) {
		data.orderShares = json['order_shares'] is String
				? int.tryParse(json['order_shares'])
				: json['order_shares'].toInt();
	}
	if (json['order_views'] != null) {
		data.orderViews = json['order_views'] is String
				? int.tryParse(json['order_views'])
				: json['order_views'].toInt();
	}
	return data;
}

Map<String, dynamic> customerOptEntityToJson(CustomerOptEntity entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['merchant_shares'] = entity.merchantShares;
	data['merchant_views'] = entity.merchantViews;
	data['clerk_views'] = entity.clerkViews;
	data['clerk_shares'] = entity.clerkShares;
	data['order_shares'] = entity.orderShares;
	data['order_views'] = entity.orderViews;
	return data;
}