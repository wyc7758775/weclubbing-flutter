import 'package:military_training/routes/user/model/user_info.dart';

userInfoFromJson(UserInfo data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id =
        json['id'] is String ? int.tryParse(json['id']) : json['id'].toInt();
  }
  return data;
}

Map<String, dynamic> userInfoToJson(UserInfo entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  return data;
}
