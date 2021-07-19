import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 城市列表
class CityEntity with JsonConvert<CityEntity> {
	late String id;
	late String code;
	late dynamic pcode;
	late String name;
	late String cityCode;
	late double lng;
	late double lat;
	late int sort;
	late String txCode;
	late dynamic children;
	late String pcodeStr;
}
