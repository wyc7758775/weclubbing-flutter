import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class GiftHistoryEntity with JsonConvert<GiftHistoryEntity> {
  String? id;
  int? createdTime;
  int? modifiedTime;
  String? code;
  int? fromUserId;
  String? fromUserNickname;
  String? fromUserHeadimg;
  int? toUserId;
  String? toUserNickname;
  String? toUserHeadimg;
  String? giftCode;
  String? name;
  int? price;
  int? num;
  String? icon;
  int? isReaded;
  String? relationType;
  String? relationCode;
  int? cityId;
  String? payModeName;
  String? url;
}
