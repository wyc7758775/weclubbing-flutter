import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

///物流实体
class LogisticsEntity with JsonConvert<LogisticsEntity> {
  late String id;
  late int createdTime;
  late int modifiedTime;
  late String num;
  late String status;
  late String msg;
  @JSONField(name: "list")
  late List<LogisticsList> xList;
  late String com;
  late bool apiSuccess;
  late String comName;
}

///物流节点
class LogisticsList with JsonConvert<LogisticsList> {
  late String id;
  late String infoId;
  late String time;
  late String description;
}
