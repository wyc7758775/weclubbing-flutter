import 'package:com_weclubbing_vicpalm/routes/live/models/live_start_get_recording_template_list_entity.dart';

liveStartGetRecordingTemplateListEntityFromJson(
    LiveStartGetRecordingTemplateListEntity data, Map<String, dynamic> json) {
  if (json['templateId'] != null) {
    data.templateId = json['templateId'] is String
        ? int.tryParse(json['templateId'])
        : json['templateId'].toInt();
  }
  if (json['templateName'] != null) {
    data.templateName = json['templateName'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['duration'] != null) {
    data.duration = json['duration'] is String
        ? int.tryParse(json['duration'])
        : json['duration'].toInt();
  }
  return data;
}

Map<String, dynamic> liveStartGetRecordingTemplateListEntityToJson(
    LiveStartGetRecordingTemplateListEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['templateId'] = entity.templateId;
  data['templateName'] = entity.templateName;
  data['description'] = entity.description;
  data['duration'] = entity.duration;
  return data;
}
