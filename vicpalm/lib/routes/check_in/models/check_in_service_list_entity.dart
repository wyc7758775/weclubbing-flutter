import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class CheckInServiceListEntity with JsonConvert<CheckInServiceListEntity> {
	///
	String? id;
	///
	int? createdTime;
	///
	int? modifiedTime;
	///
	int? hidden;
	///
	String? type;
	/// merchant.public.flow：公域流量， merchant.live.record：录播功能包，
	String? code;
	///增值服务名称
	String? name;
	///
	int? sort;
	///费用
	int? fee;
	///推广员费用
	int? feep;
	///
	int? timeField;
	///
	int? timeValue;
	///
	String? timeType;
	///
	String? timeTypeName;
	///
	String? timeText;
	///
	String? title;
	///
	String? description;
	///
	String? ticketCode;
	///
	// dynamic products;
	///
	String? promoterSettleIncomeId;
	///
	int? timeCheck;
}
