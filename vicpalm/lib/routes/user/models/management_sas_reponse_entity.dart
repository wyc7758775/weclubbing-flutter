import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class ManagementSasReponseEntity with JsonConvert<ManagementSasReponseEntity> {
  late int? agent;
  @JSONField(name: "role_0_count")
  late int? role0Count;
  @JSONField(name: "role_1_count")
  late int? role1Count;
}
