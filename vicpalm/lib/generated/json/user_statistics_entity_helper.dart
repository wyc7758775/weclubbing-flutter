import 'package:com_weclubbing_vicpalm/routes/user/models/user_statistics_entity.dart';

userStatisticsEntityFromJson(
    UserStatisticsEntity data, Map<String, dynamic> json) {
  if (json['vipCardCount'] != null) {
    data.vipCardCount = json['vipCardCount'] is String
        ? int.tryParse(json['vipCardCount'])
        : json['vipCardCount'].toInt();
  }
  if (json['cartCount'] != null) {
    data.cartCount = json['cartCount'] is String
        ? int.tryParse(json['cartCount'])
        : json['cartCount'].toInt();
  }
  if (json['favoritesCount'] != null) {
    data.favoritesCount = json['favoritesCount'] is String
        ? int.tryParse(json['favoritesCount'])
        : json['favoritesCount'].toInt();
  }
  if (json['browRecordCount'] != null) {
    data.browRecordCount = json['browRecordCount'] is String
        ? int.tryParse(json['browRecordCount'])
        : json['browRecordCount'].toInt();
  }
  return data;
}

Map<String, dynamic> userStatisticsEntityToJson(UserStatisticsEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['vipCardCount'] = entity.vipCardCount;
  data['cartCount'] = entity.cartCount;
  data['favoritesCount'] = entity.favoritesCount;
  data['browRecordCount'] = entity.browRecordCount;
  return data;
}
