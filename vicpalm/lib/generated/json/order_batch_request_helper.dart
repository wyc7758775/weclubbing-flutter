import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/order_batch_request.dart';

orderBatchRequestFromJson(OrderBatchRequest data, Map<String, dynamic> json) {
	if (json['orderCodes'] != null) {
		data.orderCodes = json['orderCodes'].toString();
	}
	if (json['frpCode'] != null) {
		data.frpCode = json['frpCode'].toString();
	}
	return data;
}

Map<String, dynamic> orderBatchRequestToJson(OrderBatchRequest entity) {
	final Map<String, dynamic> data = new Map<String, dynamic>();
	data['orderCodes'] = entity.orderCodes;
	data['frpCode'] = entity.frpCode;
	return data;
}