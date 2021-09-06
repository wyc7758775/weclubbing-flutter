import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class ManagementSasReponseEntity with JsonConvert<ManagementSasReponseEntity> {
  int? agent;
  @JSONField(name: "role_0_count")
  int? role0Count;
  @JSONField(name: "role_1_count")
  int? role1Count;
}
