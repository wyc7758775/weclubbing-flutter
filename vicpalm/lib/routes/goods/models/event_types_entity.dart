import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class EventTypesEntity with JsonConvert<EventTypesEntity> {
  late List<EventTypesTypeList> typeList;
  late int otherCount;
  late int allCount;
}

class EventTypesTypeList with JsonConvert<EventTypesTypeList> {
  late String code;
  late String name;
  late int count;
}
