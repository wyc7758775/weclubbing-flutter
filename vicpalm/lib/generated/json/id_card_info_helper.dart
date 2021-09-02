import 'package:com_weclubbing_vicpalm/routes/user/models/profit/id_card_info.dart';

idCardInfoFromJson(IdCardInfo data, Map<String, dynamic> json) {
  if (json['address'] != null) {
    data.address = json['address'].toString();
  }
  if (json['angle'] != null) {
    data.angle = json['angle'] is String
        ? int.tryParse(json['angle'])
        : json['angle'].toInt();
  }
  if (json['birth'] != null) {
    data.birth = json['birth'].toString();
  }
  if (json['card_region'] != null) {
    data.cardRegion = (json['card_region'] as List)
        .map((v) => IdCardInfoCardRegion().fromJson(v))
        .toList();
  }
  if (json['config_str'] != null) {
    data.configStr = json['config_str'].toString();
  }
  if (json['face_rect'] != null) {
    data.faceRect = IdCardInfoFaceRect().fromJson(json['face_rect']);
  }
  if (json['face_rect_vertices'] != null) {
    data.faceRectVertices = (json['face_rect_vertices'] as List)
        .map((v) => IdCardInfoFaceRectVertices().fromJson(v))
        .toList();
  }
  if (json['is_fake'] != null) {
    data.isFake = json['is_fake'];
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['nationality'] != null) {
    data.nationality = json['nationality'].toString();
  }
  if (json['num'] != null) {
    data.num = json['num'].toString();
  }
  if (json['request_id'] != null) {
    data.requestId = json['request_id'].toString();
  }
  if (json['sex'] != null) {
    data.sex = json['sex'].toString();
  }
  if (json['success'] != null) {
    data.success = json['success'];
  }
  if (json['end_date'] != null) {
    data.endDate = json['end_date'].toString();
  }
  if (json['issue'] != null) {
    data.issue = json['issue'].toString();
  }
  if (json['start_date'] != null) {
    data.startDate = json['start_date'].toString();
  }
  return data;
}

Map<String, dynamic> idCardInfoToJson(IdCardInfo entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['address'] = entity.address;
  data['angle'] = entity.angle;
  data['birth'] = entity.birth;
  data['card_region'] = entity.cardRegion?.map((v) => v.toJson())?.toList();
  data['config_str'] = entity.configStr;
  data['face_rect'] = entity.faceRect?.toJson();
  data['face_rect_vertices'] =
      entity.faceRectVertices?.map((v) => v.toJson())?.toList();
  data['is_fake'] = entity.isFake;
  data['name'] = entity.name;
  data['nationality'] = entity.nationality;
  data['num'] = entity.num;
  data['request_id'] = entity.requestId;
  data['sex'] = entity.sex;
  data['success'] = entity.success;
  data['end_date'] = entity.endDate;
  data['issue'] = entity.issue;
  data['start_date'] = entity.startDate;
  return data;
}

idCardInfoCardRegionFromJson(
    IdCardInfoCardRegion data, Map<String, dynamic> json) {
  if (json['x'] != null) {
    data.x = json['x'] is String ? int.tryParse(json['x']) : json['x'].toInt();
  }
  if (json['y'] != null) {
    data.y = json['y'] is String ? int.tryParse(json['y']) : json['y'].toInt();
  }
  return data;
}

Map<String, dynamic> idCardInfoCardRegionToJson(IdCardInfoCardRegion entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['x'] = entity.x;
  data['y'] = entity.y;
  return data;
}

idCardInfoFaceRectFromJson(IdCardInfoFaceRect data, Map<String, dynamic> json) {
  if (json['angle'] != null) {
    data.angle = json['angle'] is String
        ? int.tryParse(json['angle'])
        : json['angle'].toInt();
  }
  if (json['center'] != null) {
    data.center = IdCardInfoFaceRectCenter().fromJson(json['center']);
  }
  if (json['size'] != null) {
    data.size = IdCardInfoFaceRectSize().fromJson(json['size']);
  }
  return data;
}

Map<String, dynamic> idCardInfoFaceRectToJson(IdCardInfoFaceRect entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['angle'] = entity.angle;
  data['center'] = entity.center?.toJson();
  data['size'] = entity.size?.toJson();
  return data;
}

idCardInfoFaceRectCenterFromJson(
    IdCardInfoFaceRectCenter data, Map<String, dynamic> json) {
  if (json['x'] != null) {
    data.x = json['x'] is String ? int.tryParse(json['x']) : json['x'].toInt();
  }
  if (json['y'] != null) {
    data.y = json['y'] is String ? int.tryParse(json['y']) : json['y'].toInt();
  }
  return data;
}

Map<String, dynamic> idCardInfoFaceRectCenterToJson(
    IdCardInfoFaceRectCenter entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['x'] = entity.x;
  data['y'] = entity.y;
  return data;
}

idCardInfoFaceRectSizeFromJson(
    IdCardInfoFaceRectSize data, Map<String, dynamic> json) {
  if (json['height'] != null) {
    data.height = json['height'] is String
        ? int.tryParse(json['height'])
        : json['height'].toInt();
  }
  if (json['width'] != null) {
    data.width = json['width'] is String
        ? int.tryParse(json['width'])
        : json['width'].toInt();
  }
  return data;
}

Map<String, dynamic> idCardInfoFaceRectSizeToJson(
    IdCardInfoFaceRectSize entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['height'] = entity.height;
  data['width'] = entity.width;
  return data;
}

idCardInfoFaceRectVerticesFromJson(
    IdCardInfoFaceRectVertices data, Map<String, dynamic> json) {
  if (json['x'] != null) {
    data.x = json['x'] is String ? int.tryParse(json['x']) : json['x'].toInt();
  }
  if (json['y'] != null) {
    data.y = json['y'] is String ? int.tryParse(json['y']) : json['y'].toInt();
  }
  return data;
}

Map<String, dynamic> idCardInfoFaceRectVerticesToJson(
    IdCardInfoFaceRectVertices entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['x'] = entity.x;
  data['y'] = entity.y;
  return data;
}
