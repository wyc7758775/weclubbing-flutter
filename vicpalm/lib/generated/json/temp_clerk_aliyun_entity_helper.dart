import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/temp_clerk_aliyun_entity.dart';

tempClerkAliyunEntityFromJson(
    TempClerkAliyunEntity data, Map<String, dynamic> json) {
  if (json['cardsinfo'] != null) {
    data.cardsinfo = (json['cardsinfo'] as List)
        .map((v) => TempClerkAliyunCardsinfo().fromJson(v))
        .toList();
  }
  if (json['message'] != null) {
    data.message = TempClerkAliyunMessage().fromJson(json['message']);
  }
  return data;
}

Map<String, dynamic> tempClerkAliyunEntityToJson(TempClerkAliyunEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['cardsinfo'] = entity.cardsinfo?.map((v) => v.toJson())?.toList();
  data['message'] = entity.message?.toJson();
  return data;
}

tempClerkAliyunCardsinfoFromJson(
    TempClerkAliyunCardsinfo data, Map<String, dynamic> json) {
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['items'] != null) {
    data.items = (json['items'] as List)
        .map((v) => TempClerkAliyunCardsinfoItems().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> tempClerkAliyunCardsinfoToJson(
    TempClerkAliyunCardsinfo entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['type'] = entity.type;
  data['items'] = entity.items?.map((v) => v.toJson())?.toList();
  return data;
}

tempClerkAliyunCardsinfoItemsFromJson(
    TempClerkAliyunCardsinfoItems data, Map<String, dynamic> json) {
  if (json['nID'] != null) {
    data.nID = json['nID'].toString();
  }
  if (json['index'] != null) {
    data.index = json['index'].toString();
  }
  if (json['content'] != null) {
    data.content = json['content'].toString();
  }
  if (json['desc'] != null) {
    data.desc = json['desc'].toString();
  }
  return data;
}

Map<String, dynamic> tempClerkAliyunCardsinfoItemsToJson(
    TempClerkAliyunCardsinfoItems entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['nID'] = entity.nID;
  data['index'] = entity.index;
  data['content'] = entity.content;
  data['desc'] = entity.desc;
  return data;
}

tempClerkAliyunMessageFromJson(
    TempClerkAliyunMessage data, Map<String, dynamic> json) {
  if (json['value'] != null) {
    data.value = json['value'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  return data;
}

Map<String, dynamic> tempClerkAliyunMessageToJson(
    TempClerkAliyunMessage entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['value'] = entity.value;
  data['status'] = entity.status;
  return data;
}
