import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class BalanceRecordListEntity with JsonConvert<BalanceRecordListEntity> {
	dynamic orderKey;
	dynamic orderSort;
	String? condition;
	dynamic filterKey;
	dynamic filter;
	dynamic extend;
	int? count;
	@JSONField(name: "list")
	List<BalanceRecordListList>? xList;
}

class BalanceRecordListList with JsonConvert<BalanceRecordListList> {
	int? recharge;
	int? expend;
	String? keyName;
	List<BalanceRecordListListValue>? value;
}

class BalanceRecordListListValue with JsonConvert<BalanceRecordListListValue> {
	int? id;
	String? nickname;
	String? userCode;
	String? headImg;
	int? phone;
	int? merchantCode;
	String? merchantName;
	int? amount;
	String? type;
	int? time;
	String? remark;
	int? relationCode;
	dynamic couponCode;
	dynamic couponName;

}
