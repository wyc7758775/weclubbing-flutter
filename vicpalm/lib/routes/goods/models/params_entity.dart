import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///销售数据实体
class ParamsEntity with JsonConvert<ParamsEntity> {
  ///
  late int agentNum;

  ///
  late int receiveTime;

  ///
  late int trackingTime;

  ///
  late int orderNum;
}
