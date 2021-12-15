import 'package:com_weclubbing_vicpalm/routes/user/models/management_sas_reponse_entity.dart';

managementSasReponseEntityFromJson(
    ManagementSasReponseEntity data, Map<String, dynamic> json) {
  if (json['agent'] != null) {
    data.agent = json['agent'] is String
        ? int.tryParse(json['agent'])
        : json['agent'].toInt();
  }
  if (json['role_0_count'] != null) {
    data.role0Count = json['role_0_count'] is String
        ? int.tryParse(json['role_0_count'])
        : json['role_0_count'].toInt();
  }
  if (json['role_1_count'] != null) {
    data.role1Count = json['role_1_count'] is String
        ? int.tryParse(json['role_1_count'])
        : json['role_1_count'].toInt();
  }
  return data;
}

Map<String, dynamic> managementSasReponseEntityToJson(
    ManagementSasReponseEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['agent'] = entity.agent;
  data['role_0_count'] = entity.role0Count;
  data['role_1_count'] = entity.role1Count;
  return data;
}
