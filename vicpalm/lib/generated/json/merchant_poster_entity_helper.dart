import 'package:com_weclubbing_vicpalm/routes/share/model/merchant_poster_entity.dart';

merchantPosterEntityFromJson(
    MerchantPosterEntity data, Map<String, dynamic> json) {
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['background'] != null) {
    data.background = MerchantPosterBackground().fromJson(json['background']);
  }
  if (json['images'] != null) {
    data.images = (json['images'] as List)
        .map((v) => MerchantPosterImages().fromJson(v))
        .toList();
  }
  if (json['texts'] != null) {
    data.texts = (json['texts'] as List)
        .map((v) => MerchantPosterTexts().fromJson(v))
        .toList();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['bgPreview'] != null) {
    data.bgPreview = (json['bgPreview'] as List)
        .map((v) => MerchantPosterBgPreview().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> merchantPosterEntityToJson(MerchantPosterEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['name'] = entity.name;
  data['background'] = entity.background?.toJson();
  data['images'] = entity.images?.map((v) => v.toJson())?.toList();
  data['texts'] = entity.texts?.map((v) => v.toJson())?.toList();
  data['url'] = entity.url;
  data['bgPreview'] = entity.bgPreview?.map((v) => v.toJson())?.toList();
  return data;
}

merchantPosterBackgroundFromJson(
    MerchantPosterBackground data, Map<String, dynamic> json) {
  if (json['x'] != null) {
    data.x = json['x'] is String ? int.tryParse(json['x']) : json['x'].toInt();
  }
  if (json['y'] != null) {
    data.y = json['y'] is String ? int.tryParse(json['y']) : json['y'].toInt();
  }
  if (json['w'] != null) {
    data.w = json['w'] is String ? int.tryParse(json['w']) : json['w'].toInt();
  }
  if (json['h'] != null) {
    data.h = json['h'] is String ? int.tryParse(json['h']) : json['h'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['parameter'] != null) {
    data.parameter = json['parameter'];
  }
  if (json['dpi'] != null) {
    data.dpi =
        json['dpi'] is String ? int.tryParse(json['dpi']) : json['dpi'].toInt();
  }
  if (json['radio'] != null) {
    data.radio = json['radio'] is String
        ? int.tryParse(json['radio'])
        : json['radio'].toInt();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  return data;
}

Map<String, dynamic> merchantPosterBackgroundToJson(
    MerchantPosterBackground entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['x'] = entity.x;
  data['y'] = entity.y;
  data['w'] = entity.w;
  data['h'] = entity.h;
  data['id'] = entity.id;
  data['parameter'] = entity.parameter;
  data['dpi'] = entity.dpi;
  data['radio'] = entity.radio;
  data['url'] = entity.url;
  return data;
}

merchantPosterImagesFromJson(
    MerchantPosterImages data, Map<String, dynamic> json) {
  if (json['x'] != null) {
    data.x = json['x'] is String ? int.tryParse(json['x']) : json['x'].toInt();
  }
  if (json['y'] != null) {
    data.y = json['y'] is String ? int.tryParse(json['y']) : json['y'].toInt();
  }
  if (json['w'] != null) {
    data.w = json['w'] is String ? int.tryParse(json['w']) : json['w'].toInt();
  }
  if (json['h'] != null) {
    data.h = json['h'] is String ? int.tryParse(json['h']) : json['h'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['parameter'] != null) {
    data.parameter = json['parameter'];
  }
  if (json['dpi'] != null) {
    data.dpi =
        json['dpi'] is String ? int.tryParse(json['dpi']) : json['dpi'].toInt();
  }
  if (json['radio'] != null) {
    data.radio = json['radio'] is String
        ? int.tryParse(json['radio'])
        : json['radio'].toInt();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  return data;
}

Map<String, dynamic> merchantPosterImagesToJson(MerchantPosterImages entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['x'] = entity.x;
  data['y'] = entity.y;
  data['w'] = entity.w;
  data['h'] = entity.h;
  data['id'] = entity.id;
  data['type'] = entity.type;
  data['parameter'] = entity.parameter;
  data['dpi'] = entity.dpi;
  data['radio'] = entity.radio;
  data['url'] = entity.url;
  return data;
}

merchantPosterTextsFromJson(
    MerchantPosterTexts data, Map<String, dynamic> json) {
  if (json['x'] != null) {
    data.x = json['x'] is String ? int.tryParse(json['x']) : json['x'].toInt();
  }
  if (json['y'] != null) {
    data.y = json['y'] is String ? int.tryParse(json['y']) : json['y'].toInt();
  }
  if (json['w'] != null) {
    data.w = json['w'] is String ? int.tryParse(json['w']) : json['w'].toInt();
  }
  if (json['h'] != null) {
    data.h = json['h'] is String ? int.tryParse(json['h']) : json['h'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['parameter'] != null) {
    data.parameter = json['parameter'];
  }
  if (json['txt'] != null) {
    data.txt = json['txt'].toString();
  }
  if (json['font'] != null) {
    data.font = json['font'].toString();
  }
  if (json['fontFile'] != null) {
    data.fontFile = json['fontFile'].toString();
  }
  if (json['fontColor'] != null) {
    data.fontColor = json['fontColor'].toString();
  }
  if (json['fontSize'] != null) {
    data.fontSize = json['fontSize'] is String
        ? int.tryParse(json['fontSize'])
        : json['fontSize'].toInt();
  }
  if (json['center'] != null) {
    data.center = json['center'] is String
        ? int.tryParse(json['center'])
        : json['center'].toInt();
  }
  if (json['floatRight'] != null) {
    data.floatRight = json['floatRight'] is String
        ? int.tryParse(json['floatRight'])
        : json['floatRight'].toInt();
  }
  if (json['lineSize'] != null) {
    data.lineSize = json['lineSize'] is String
        ? int.tryParse(json['lineSize'])
        : json['lineSize'].toInt();
  }
  if (json['lineHeight'] != null) {
    data.lineHeight = json['lineHeight'] is String
        ? int.tryParse(json['lineHeight'])
        : json['lineHeight'].toInt();
  }
  if (json['lines'] != null) {
    data.lines = json['lines'] is String
        ? int.tryParse(json['lines'])
        : json['lines'].toInt();
  }
  return data;
}

Map<String, dynamic> merchantPosterTextsToJson(MerchantPosterTexts entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['x'] = entity.x;
  data['y'] = entity.y;
  data['w'] = entity.w;
  data['h'] = entity.h;
  data['id'] = entity.id;
  data['type'] = entity.type;
  data['parameter'] = entity.parameter;
  data['txt'] = entity.txt;
  data['font'] = entity.font;
  data['fontFile'] = entity.fontFile;
  data['fontColor'] = entity.fontColor;
  data['fontSize'] = entity.fontSize;
  data['center'] = entity.center;
  data['floatRight'] = entity.floatRight;
  data['lineSize'] = entity.lineSize;
  data['lineHeight'] = entity.lineHeight;
  data['lines'] = entity.lines;
  return data;
}

merchantPosterBgPreviewFromJson(
    MerchantPosterBgPreview data, Map<String, dynamic> json) {
  if (json['mediaName'] != null) {
    data.mediaName = json['mediaName'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  return data;
}

Map<String, dynamic> merchantPosterBgPreviewToJson(
    MerchantPosterBgPreview entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['mediaName'] = entity.mediaName;
  data['url'] = entity.url;
  return data;
}
