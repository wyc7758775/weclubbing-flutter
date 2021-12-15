import 'package:com_weclubbing_vicpalm/routes/card/models/daily_poster/daily_poster_list_entity.dart';

dailyPosterListEntityFromJson(
    DailyPosterListEntity data, Map<String, dynamic> json) {
  if (json['date'] != null) {
    data.date = json['date'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['background'] != null) {
    data.background = json['background'].toString();
  }
  if (json['example'] != null) {
    data.example = json['example'].toString();
  }
  return data;
}

Map<String, dynamic> dailyPosterListEntityToJson(DailyPosterListEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['date'] = entity.date;
  data['code'] = entity.code;
  data['background'] = entity.background;
  data['example'] = entity.example;
  return data;
}
