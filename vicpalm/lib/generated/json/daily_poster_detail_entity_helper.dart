import 'package:com_weclubbing_vicpalm/routes/card/models/daily_poster/daily_poster_detail_entity.dart';

dailyPosterDetailEntityFromJson(
    DailyPosterDetailEntity data, Map<String, dynamic> json) {
  if (json['mediaImg'] != null) {
    data.mediaImg = json['mediaImg'];
  }
  if (json['images'] != null) {
    data.images = (json['images'] as List)
        .map((v) => DailyPosterDetailImages().fromJson(v))
        .toList();
  }
  if (json['texts'] != null) {
    data.texts = (json['texts'] as List)
        .map((v) => DailyPosterDetailTexts().fromJson(v))
        .toList();
  }
  if (json['background'] != null) {
    data.background =
        DailyPosterDetailBackground().fromJson(json['background']);
  }
  if (json['imageLoops'] != null) {
    data.imageLoops = json['imageLoops'];
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['textLoops'] != null) {
    data.textLoops = json['textLoops'];
  }
  if (json['bgPreview'] != null) {
    data.bgPreview =
        (json['bgPreview'] as List).map((v) => v).toList().cast<dynamic>();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  return data;
}

Map<String, dynamic> dailyPosterDetailEntityToJson(
    DailyPosterDetailEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['mediaImg'] = entity.mediaImg;
  data['images'] = entity.images?.map((v) => v.toJson())?.toList();
  data['texts'] = entity.texts?.map((v) => v.toJson())?.toList();
  data['background'] = entity.background?.toJson();
  data['imageLoops'] = entity.imageLoops;
  data['name'] = entity.name;
  data['textLoops'] = entity.textLoops;
  data['bgPreview'] = entity.bgPreview;
  data['url'] = entity.url;
  return data;
}

dailyPosterDetailImagesFromJson(
    DailyPosterDetailImages data, Map<String, dynamic> json) {
  if (json['h'] != null) {
    data.h = json['h'] is String ? int.tryParse(json['h']) : json['h'].toInt();
  }
  if (json['yb'] != null) {
    data.yb = json['yb'];
  }
  if (json['baseOnId'] != null) {
    data.baseOnId = json['baseOnId'];
  }
  if (json['xb'] != null) {
    data.xb = json['xb'];
  }
  if (json['type'] != null) {
    data.type = json['type'];
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['radio'] != null) {
    data.radio = json['radio'] is String
        ? int.tryParse(json['radio'])
        : json['radio'].toInt();
  }
  if (json['parameter'] != null) {
    data.parameter = json['parameter'];
  }
  if (json['w'] != null) {
    data.w = json['w'] is String ? int.tryParse(json['w']) : json['w'].toInt();
  }
  if (json['x'] != null) {
    data.x = json['x'] is String ? int.tryParse(json['x']) : json['x'].toInt();
  }
  if (json['y'] != null) {
    data.y = json['y'] is String ? int.tryParse(json['y']) : json['y'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['dpi'] != null) {
    data.dpi =
        json['dpi'] is String ? int.tryParse(json['dpi']) : json['dpi'].toInt();
  }
  return data;
}

Map<String, dynamic> dailyPosterDetailImagesToJson(
    DailyPosterDetailImages entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['h'] = entity.h;
  data['yb'] = entity.yb;
  data['baseOnId'] = entity.baseOnId;
  data['xb'] = entity.xb;
  data['type'] = entity.type;
  data['url'] = entity.url;
  data['radio'] = entity.radio;
  data['parameter'] = entity.parameter;
  data['w'] = entity.w;
  data['x'] = entity.x;
  data['y'] = entity.y;
  data['id'] = entity.id;
  data['dpi'] = entity.dpi;
  return data;
}

dailyPosterDetailTextsFromJson(
    DailyPosterDetailTexts data, Map<String, dynamic> json) {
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
  if (json['h'] != null) {
    data.h = json['h'] is String ? int.tryParse(json['h']) : json['h'].toInt();
  }
  if (json['yb'] != null) {
    data.yb = json['yb'];
  }
  if (json['baseOnId'] != null) {
    data.baseOnId = json['baseOnId'];
  }
  if (json['xb'] != null) {
    data.xb = json['xb'];
  }
  if (json['type'] != null) {
    data.type = json['type'];
  }
  if (json['lineSize'] != null) {
    data.lineSize = json['lineSize'] is String
        ? int.tryParse(json['lineSize'])
        : json['lineSize'].toInt();
  }
  if (json['fontFile'] != null) {
    data.fontFile = json['fontFile'].toString();
  }
  if (json['txt'] != null) {
    data.txt = json['txt'].toString();
  }
  if (json['parameter'] != null) {
    data.parameter = json['parameter'];
  }
  if (json['w'] != null) {
    data.w = json['w'] is String ? int.tryParse(json['w']) : json['w'].toInt();
  }
  if (json['x'] != null) {
    data.x = json['x'] is String ? int.tryParse(json['x']) : json['x'].toInt();
  }
  if (json['y'] != null) {
    data.y = json['y'] is String ? int.tryParse(json['y']) : json['y'].toInt();
  }
  if (json['fontSize'] != null) {
    data.fontSize = json['fontSize'] is String
        ? int.tryParse(json['fontSize'])
        : json['fontSize'].toInt();
  }
  if (json['lineHeight'] != null) {
    data.lineHeight = json['lineHeight'] is String
        ? int.tryParse(json['lineHeight'])
        : json['lineHeight'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['lines'] != null) {
    data.lines = json['lines'] is String
        ? int.tryParse(json['lines'])
        : json['lines'].toInt();
  }
  if (json['fontColor'] != null) {
    data.fontColor = json['fontColor'].toString();
  }
  if (json['fontWeight'] != null) {
    data.fontWeight = json['fontWeight'].toString();
  }
  if (json['font'] != null) {
    data.font = json['font'].toString();
  }
  return data;
}

Map<String, dynamic> dailyPosterDetailTextsToJson(
    DailyPosterDetailTexts entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['center'] = entity.center;
  data['floatRight'] = entity.floatRight;
  data['h'] = entity.h;
  data['yb'] = entity.yb;
  data['baseOnId'] = entity.baseOnId;
  data['xb'] = entity.xb;
  data['type'] = entity.type;
  data['lineSize'] = entity.lineSize;
  data['fontFile'] = entity.fontFile;
  data['txt'] = entity.txt;
  data['parameter'] = entity.parameter;
  data['w'] = entity.w;
  data['x'] = entity.x;
  data['y'] = entity.y;
  data['fontSize'] = entity.fontSize;
  data['lineHeight'] = entity.lineHeight;
  data['id'] = entity.id;
  data['lines'] = entity.lines;
  data['fontColor'] = entity.fontColor;
  data['fontWeight'] = entity.fontWeight;
  data['font'] = entity.font;
  return data;
}

dailyPosterDetailBackgroundFromJson(
    DailyPosterDetailBackground data, Map<String, dynamic> json) {
  if (json['h'] != null) {
    data.h = json['h'] is String ? int.tryParse(json['h']) : json['h'].toInt();
  }
  if (json['yb'] != null) {
    data.yb = json['yb'];
  }
  if (json['baseOnId'] != null) {
    data.baseOnId = json['baseOnId'];
  }
  if (json['xb'] != null) {
    data.xb = json['xb'];
  }
  if (json['type'] != null) {
    data.type = json['type'];
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['radio'] != null) {
    data.radio = json['radio'] is String
        ? int.tryParse(json['radio'])
        : json['radio'].toInt();
  }
  if (json['parameter'] != null) {
    data.parameter = json['parameter'];
  }
  if (json['w'] != null) {
    data.w = json['w'] is String ? int.tryParse(json['w']) : json['w'].toInt();
  }
  if (json['x'] != null) {
    data.x = json['x'] is String ? int.tryParse(json['x']) : json['x'].toInt();
  }
  if (json['y'] != null) {
    data.y = json['y'] is String ? int.tryParse(json['y']) : json['y'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['dpi'] != null) {
    data.dpi =
        json['dpi'] is String ? int.tryParse(json['dpi']) : json['dpi'].toInt();
  }
  return data;
}

Map<String, dynamic> dailyPosterDetailBackgroundToJson(
    DailyPosterDetailBackground entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['h'] = entity.h;
  data['yb'] = entity.yb;
  data['baseOnId'] = entity.baseOnId;
  data['xb'] = entity.xb;
  data['type'] = entity.type;
  data['url'] = entity.url;
  data['radio'] = entity.radio;
  data['parameter'] = entity.parameter;
  data['w'] = entity.w;
  data['x'] = entity.x;
  data['y'] = entity.y;
  data['id'] = entity.id;
  data['dpi'] = entity.dpi;
  return data;
}
