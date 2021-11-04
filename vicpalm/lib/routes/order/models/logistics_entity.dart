import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

///物流实体
class LogisticsEntity with JsonConvert<LogisticsEntity> {
  ///id
  String? id;

  ///创建时间
  int? createdTime;

  ///修改时间
  int? modifiedTime;

  ///订单号
  String? num;

  ///状态
  String? status;

  ///信息
  String? msg;

  ///物流节点列表
  @JSONField(name: "list")
  late List<LogisticsList> xList = [];

  ///物流代码
  String? com;

  ///成功？
  bool? apiSuccess;

  ///物流名称
  String? comName;
}

///物流节点
class LogisticsList with JsonConvert<LogisticsList> {
  ///id
  String? id;

  ///id
  String? infoId;

  ///时间
  String? time;

  ///物流msg
  String? description;
}
