import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class EventTypesEntity with JsonConvert<EventTypesEntity> {
  late List<EventTypesTypeList> typeList;
  int? otherCount;
  int? allCount;
}

class EventTypesTypeList with JsonConvert<EventTypesTypeList> {
  String? code;
  String? name;
  int? count;
}
