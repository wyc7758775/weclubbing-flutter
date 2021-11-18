import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class OrderGetTrackingEntity with JsonConvert<OrderGetTrackingEntity> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? num;
  String? status;
  String? msg;
  @JSONField(name: "list")
  List<dynamic>? xList;
  String? com;
  bool? apiSuccess;
  String? comName;
}
