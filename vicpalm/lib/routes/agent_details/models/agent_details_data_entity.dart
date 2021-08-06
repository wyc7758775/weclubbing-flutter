import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class AgentDetailsDataEntity with JsonConvert<AgentDetailsDataEntity> {
	int? allViewCount;
	int? mangerCount;
	int? newsViewCount;
	String? headImg;
	int? orderViewCount;
	@JSONField(name: "incomeList_7")
	List<AgentDetailsDataIncomelist7>? incomelist7;
	int? indexViewCount;
	int? datumViewCount;
	String? merchantName;
	@JSONField(name: "count_list_7")
	List<AgentDetailsDataCountList7>? countList7;
	int? shareCount;
	int? liveViewCount;
	String? phone;
	int? clerkViewCount;
	String? addr;
}

class AgentDetailsDataIncomelist7 with JsonConvert<AgentDetailsDataIncomelist7> {
	String? year;
	String? month;
	String? day;
	int? income;
	String? dayTime;
}

class AgentDetailsDataCountList7 with JsonConvert<AgentDetailsDataCountList7> {
	String? year;
	String? month;
	String? day;
	int? count;
	String? dayTime;
}
