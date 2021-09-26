import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class RecordListEntity with JsonConvert<RecordListEntity> {
	String? id;
	String? createdTime;
	String? modifiedTime;
	String? code;
	String? vipStoreCode;
	String? userCode;
	String? status;
	String? sex;
	String? profession;
	String? birthday;
	String? address;
	String? statusName;
	int? growthValue;
	int? integral;
	int? balance;
	dynamic vipLevelInfo;
	String? nickname;
	String? phone;
	String? headimg;
	String? userId;
	dynamic tips;
	dynamic historyPage;
	List<RecordListHistoryPageForClient>? historyPageForClient;
	int? historyPageForClientCount;
	int? historyPageForClientCurrentCount;
	List<RecordListHistorySourceTypes>? historySourceTypes;
	String? statusEnum;
}

class RecordListHistoryPageForClient with JsonConvert<RecordListHistoryPageForClient> {
	String? keyName;
	List<RecordListHistoryPageForClientValue>? value;
}

class RecordListHistoryPageForClientValue with JsonConvert<RecordListHistoryPageForClientValue> {
	String? id;
	String? createdTime;
	String? modifiedTime;
	String? code;
	String? vipUserCode;
	int? value;
	String? valueStr;
	String? operation;
	String? type;
	String? remarks;
	String? historySource;
	String? historySourceName;
	String? status;
	String? statusName;
	String? iconUrl;
	String? historySourceEnum;
	String? typeEnum;
	String? operationEnum;
	String? statusEnum;
}

class RecordListHistorySourceTypes with JsonConvert<RecordListHistorySourceTypes> {
	String? keyName;
	String? value;
}
