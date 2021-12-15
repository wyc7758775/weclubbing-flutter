import 'package:com_weclubbing_vicpalm/routes/share/model/merchant_poster_template_entity.dart';

merchantPosterTemplateEntityFromJson(
    MerchantPosterTemplateEntity data, Map<String, dynamic> json) {
  if (json['mediaImg'] != null) {
    data.mediaImg = (json['mediaImg'] as List)
        .map((v) => MerchantPosterTemplateMediaImg().fromJson(v))
        .toList();
  }
  if (json['groupName'] != null) {
    data.groupName = json['groupName'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['list'] != null) {
    data.xList = (json['list'] as List)
        .map((v) => MerchantPosterTemplateList().fromJson(v))
        .toList();
  }
  if (json['bgPreview'] != null) {
    data.bgPreview = (json['bgPreview'] as List)
        .map((v) => MerchantPosterTemplateBgPreview().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> merchantPosterTemplateEntityToJson(
    MerchantPosterTemplateEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['mediaImg'] = entity.mediaImg?.map((v) => v.toJson())?.toList();
  data['groupName'] = entity.groupName;
  data['name'] = entity.name;
  data['list'] = entity.xList?.map((v) => v.toJson())?.toList();
  data['bgPreview'] = entity.bgPreview?.map((v) => v.toJson())?.toList();
  return data;
}

merchantPosterTemplateMediaImgFromJson(
    MerchantPosterTemplateMediaImg data, Map<String, dynamic> json) {
  if (json['mediaName'] != null) {
    data.mediaName = json['mediaName'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  return data;
}

Map<String, dynamic> merchantPosterTemplateMediaImgToJson(
    MerchantPosterTemplateMediaImg entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['mediaName'] = entity.mediaName;
  data['url'] = entity.url;
  return data;
}

merchantPosterTemplateListFromJson(
    MerchantPosterTemplateList data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['templateName'] != null) {
    data.templateName = json['templateName'].toString();
  }
  if (json['templateType'] != null) {
    data.templateType = json['templateType'].toString();
  }
  if (json['templateCode'] != null) {
    data.templateCode = json['templateCode'].toString();
  }
  if (json['content'] != null) {
    data.content = json['content'].toString();
  }
  if (json['data'] != null) {
    data.data = MerchantPosterTemplateListData().fromJson(json['data']);
  }
  return data;
}

Map<String, dynamic> merchantPosterTemplateListToJson(
    MerchantPosterTemplateList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['templateName'] = entity.templateName;
  data['templateType'] = entity.templateType;
  data['templateCode'] = entity.templateCode;
  data['content'] = entity.content;
  data['data'] = entity.data?.toJson();
  return data;
}

merchantPosterTemplateListDataFromJson(
    MerchantPosterTemplateListData data, Map<String, dynamic> json) {
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['background'] != null) {
    data.background =
        MerchantPosterTemplateListDataBackground().fromJson(json['background']);
  }
  if (json['images'] != null) {
    data.images = (json['images'] as List)
        .map((v) => MerchantPosterTemplateListDataImages().fromJson(v))
        .toList();
  }
  if (json['texts'] != null) {
    data.texts = (json['texts'] as List)
        .map((v) => MerchantPosterTemplateListDataTexts().fromJson(v))
        .toList();
  }
  if (json['imageLoops'] != null) {
    data.imageLoops = (json['imageLoops'] as List)
        .map((v) => MerchantPosterTemplateListDataImageLoops().fromJson(v))
        .toList();
  }
  if (json['mediaImg'] != null) {
    data.mediaImg = (json['mediaImg'] as List)
        .map((v) => MerchantPosterTemplateListDataMediaImg().fromJson(v))
        .toList();
  }
  if (json['bgPreview'] != null) {
    data.bgPreview = (json['bgPreview'] as List)
        .map((v) => MerchantPosterTemplateListDataBgPreview().fromJson(v))
        .toList();
  }
  if (json['textLoops'] != null) {
    data.textLoops = (json['textLoops'] as List)
        .map((v) => MerchantPosterTemplateListDataTextLoops().fromJson(v))
        .toList();
  }
  return data;
}

Map<String, dynamic> merchantPosterTemplateListDataToJson(
    MerchantPosterTemplateListData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['name'] = entity.name;
  data['background'] = entity.background?.toJson();
  data['images'] = entity.images?.map((v) => v.toJson())?.toList();
  data['texts'] = entity.texts?.map((v) => v.toJson())?.toList();
  data['imageLoops'] = entity.imageLoops?.map((v) => v.toJson())?.toList();
  data['mediaImg'] = entity.mediaImg?.map((v) => v.toJson())?.toList();
  data['bgPreview'] = entity.bgPreview?.map((v) => v.toJson())?.toList();
  data['textLoops'] = entity.textLoops?.map((v) => v.toJson())?.toList();
  return data;
}

merchantPosterTemplateListDataBackgroundFromJson(
    MerchantPosterTemplateListDataBackground data, Map<String, dynamic> json) {
  if (json['x'] != null) {
    data.x =
        json['x'] is String ? double.tryParse(json['x']) : json['x'].toDouble();
  }
  if (json['y'] != null) {
    data.y =
        json['y'] is String ? double.tryParse(json['y']) : json['y'].toDouble();
  }
  if (json['w'] != null) {
    data.w =
        json['w'] is String ? double.tryParse(json['w']) : json['w'].toDouble();
  }
  if (json['h'] != null) {
    data.h =
        json['h'] is String ? double.tryParse(json['h']) : json['h'].toDouble();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['parameter'] != null) {
    data.parameter = json['parameter'];
  }
  if (json['dpi'] != null) {
    data.dpi = json['dpi'] is String
        ? double.tryParse(json['dpi'])
        : json['dpi'].toDouble();
  }
  if (json['radio'] != null) {
    data.radio = json['radio'] is String
        ? double.tryParse(json['radio'])
        : json['radio'].toDouble();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  return data;
}

Map<String, dynamic> merchantPosterTemplateListDataBackgroundToJson(
    MerchantPosterTemplateListDataBackground entity) {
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

merchantPosterTemplateListDataImagesFromJson(
    MerchantPosterTemplateListDataImages data, Map<String, dynamic> json) {
  if (json['x'] != null) {
    data.x =
        json['x'] is String ? double.tryParse(json['x']) : json['x'].toDouble();
  }
  if (json['y'] != null) {
    data.y =
        json['y'] is String ? double.tryParse(json['y']) : json['y'].toDouble();
  }
  if (json['w'] != null) {
    data.w =
        json['w'] is String ? double.tryParse(json['w']) : json['w'].toDouble();
  }
  if (json['h'] != null) {
    data.h =
        json['h'] is String ? double.tryParse(json['h']) : json['h'].toDouble();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['baseOnId'] != null) {
    data.baseOnId = json['baseOnId'].toString();
  }
  if (json['parameter'] != null) {
    data.parameter = json['parameter'];
  }
  if (json['dpi'] != null) {
    data.dpi = json['dpi'] is String
        ? double.tryParse(json['dpi'])
        : json['dpi'].toDouble();
  }
  if (json['radio'] != null) {
    data.radio = json['radio'] is String
        ? double.tryParse(json['radio'])
        : json['radio'].toDouble();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  return data;
}

Map<String, dynamic> merchantPosterTemplateListDataImagesToJson(
    MerchantPosterTemplateListDataImages entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['x'] = entity.x;
  data['y'] = entity.y;
  data['w'] = entity.w;
  data['h'] = entity.h;
  data['id'] = entity.id;
  data['baseOnId'] = entity.baseOnId;
  data['parameter'] = entity.parameter;
  data['dpi'] = entity.dpi;
  data['radio'] = entity.radio;
  data['url'] = entity.url;
  return data;
}

merchantPosterTemplateListDataTextsFromJson(
    MerchantPosterTemplateListDataTexts data, Map<String, dynamic> json) {
  if (json['x'] != null) {
    data.x =
        json['x'] is String ? double.tryParse(json['x']) : json['x'].toDouble();
  }
  if (json['y'] != null) {
    data.y =
        json['y'] is String ? double.tryParse(json['y']) : json['y'].toDouble();
  }
  if (json['w'] != null) {
    data.w =
        json['w'] is String ? double.tryParse(json['w']) : json['w'].toDouble();
  }
  if (json['h'] != null) {
    data.h =
        json['h'] is String ? double.tryParse(json['h']) : json['h'].toDouble();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['parameter'] != null) {
    data.parameter = json['parameter'];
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
        ? double.tryParse(json['fontSize'])
        : json['fontSize'].toDouble();
  }
  if (json['center'] != null) {
    data.center = json['center'] is String
        ? double.tryParse(json['center'])
        : json['center'].toDouble();
  }
  if (json['floatRight'] != null) {
    data.floatRight = json['floatRight'] is String
        ? double.tryParse(json['floatRight'])
        : json['floatRight'].toDouble();
  }
  if (json['lineSize'] != null) {
    data.lineSize = json['lineSize'] is String
        ? double.tryParse(json['lineSize'])
        : json['lineSize'].toDouble();
  }
  if (json['lineHeight'] != null) {
    data.lineHeight = json['lineHeight'] is String
        ? double.tryParse(json['lineHeight'])
        : json['lineHeight'].toDouble();
  }
  if (json['lines'] != null) {
    data.lines = json['lines'] is String
        ? double.tryParse(json['lines'])
        : json['lines'].toDouble();
  }
  return data;
}

Map<String, dynamic> merchantPosterTemplateListDataTextsToJson(
    MerchantPosterTemplateListDataTexts entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['x'] = entity.x;
  data['y'] = entity.y;
  data['w'] = entity.w;
  data['h'] = entity.h;
  data['id'] = entity.id;
  data['parameter'] = entity.parameter;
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

merchantPosterTemplateListDataImageLoopsFromJson(
    MerchantPosterTemplateListDataImageLoops data, Map<String, dynamic> json) {
  if (json['x'] != null) {
    data.x =
        json['x'] is String ? double.tryParse(json['x']) : json['x'].toDouble();
  }
  if (json['y'] != null) {
    data.y =
        json['y'] is String ? double.tryParse(json['y']) : json['y'].toDouble();
  }
  if (json['w'] != null) {
    data.w =
        json['w'] is String ? double.tryParse(json['w']) : json['w'].toDouble();
  }
  if (json['h'] != null) {
    data.h =
        json['h'] is String ? double.tryParse(json['h']) : json['h'].toDouble();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['parameter'] != null) {
    data.parameter = json['parameter'];
  }
  if (json['dpi'] != null) {
    data.dpi = json['dpi'] is String
        ? double.tryParse(json['dpi'])
        : json['dpi'].toDouble();
  }
  if (json['radio'] != null) {
    data.radio = json['radio'] is String
        ? double.tryParse(json['radio'])
        : json['radio'].toDouble();
  }
  if (json['loop'] != null) {
    data.loop = json['loop'] is String
        ? double.tryParse(json['loop'])
        : json['loop'].toDouble();
  }
  if (json['xl'] != null) {
    data.xl = json['xl'].toString();
  }
  if (json['yl'] != null) {
    data.yl = json['yl'].toString();
  }
  return data;
}

Map<String, dynamic> merchantPosterTemplateListDataImageLoopsToJson(
    MerchantPosterTemplateListDataImageLoops entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['x'] = entity.x;
  data['y'] = entity.y;
  data['w'] = entity.w;
  data['h'] = entity.h;
  data['id'] = entity.id;
  data['parameter'] = entity.parameter;
  data['dpi'] = entity.dpi;
  data['radio'] = entity.radio;
  data['loop'] = entity.loop;
  data['xl'] = entity.xl;
  data['yl'] = entity.yl;
  return data;
}

merchantPosterTemplateListDataMediaImgFromJson(
    MerchantPosterTemplateListDataMediaImg data, Map<String, dynamic> json) {
  if (json['mediaName'] != null) {
    data.mediaName = json['mediaName'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  return data;
}

Map<String, dynamic> merchantPosterTemplateListDataMediaImgToJson(
    MerchantPosterTemplateListDataMediaImg entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['mediaName'] = entity.mediaName;
  data['url'] = entity.url;
  return data;
}

merchantPosterTemplateListDataBgPreviewFromJson(
    MerchantPosterTemplateListDataBgPreview data, Map<String, dynamic> json) {
  if (json['mediaName'] != null) {
    data.mediaName = json['mediaName'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  return data;
}

Map<String, dynamic> merchantPosterTemplateListDataBgPreviewToJson(
    MerchantPosterTemplateListDataBgPreview entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['mediaName'] = entity.mediaName;
  data['url'] = entity.url;
  return data;
}

merchantPosterTemplateListDataTextLoopsFromJson(
    MerchantPosterTemplateListDataTextLoops data, Map<String, dynamic> json) {
  if (json['x'] != null) {
    data.x =
        json['x'] is String ? double.tryParse(json['x']) : json['x'].toDouble();
  }
  if (json['y'] != null) {
    data.y =
        json['y'] is String ? double.tryParse(json['y']) : json['y'].toDouble();
  }
  if (json['w'] != null) {
    data.w =
        json['w'] is String ? double.tryParse(json['w']) : json['w'].toDouble();
  }
  if (json['h'] != null) {
    data.h =
        json['h'] is String ? double.tryParse(json['h']) : json['h'].toDouble();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['parameter'] != null) {
    data.parameter = json['parameter'];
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
        ? double.tryParse(json['fontSize'])
        : json['fontSize'].toDouble();
  }
  if (json['center'] != null) {
    data.center = json['center'] is String
        ? double.tryParse(json['center'])
        : json['center'].toDouble();
  }
  if (json['floatRight'] != null) {
    data.floatRight = json['floatRight'] is String
        ? double.tryParse(json['floatRight'])
        : json['floatRight'].toDouble();
  }
  if (json['lineSize'] != null) {
    data.lineSize = json['lineSize'] is String
        ? double.tryParse(json['lineSize'])
        : json['lineSize'].toDouble();
  }
  if (json['lineHeight'] != null) {
    data.lineHeight = json['lineHeight'] is String
        ? double.tryParse(json['lineHeight'])
        : json['lineHeight'].toDouble();
  }
  if (json['lines'] != null) {
    data.lines = json['lines'] is String
        ? double.tryParse(json['lines'])
        : json['lines'].toDouble();
  }
  if (json['loop'] != null) {
    data.loop = json['loop'] is String
        ? double.tryParse(json['loop'])
        : json['loop'].toDouble();
  }
  if (json['xl'] != null) {
    data.xl = json['xl'].toString();
  }
  if (json['yl'] != null) {
    data.yl = json['yl'].toString();
  }
  return data;
}

Map<String, dynamic> merchantPosterTemplateListDataTextLoopsToJson(
    MerchantPosterTemplateListDataTextLoops entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['x'] = entity.x;
  data['y'] = entity.y;
  data['w'] = entity.w;
  data['h'] = entity.h;
  data['id'] = entity.id;
  data['parameter'] = entity.parameter;
  data['font'] = entity.font;
  data['fontFile'] = entity.fontFile;
  data['fontColor'] = entity.fontColor;
  data['fontSize'] = entity.fontSize;
  data['center'] = entity.center;
  data['floatRight'] = entity.floatRight;
  data['lineSize'] = entity.lineSize;
  data['lineHeight'] = entity.lineHeight;
  data['lines'] = entity.lines;
  data['loop'] = entity.loop;
  data['xl'] = entity.xl;
  data['yl'] = entity.yl;
  return data;
}

merchantPosterTemplateBgPreviewFromJson(
    MerchantPosterTemplateBgPreview data, Map<String, dynamic> json) {
  if (json['mediaName'] != null) {
    data.mediaName = json['mediaName'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  return data;
}

Map<String, dynamic> merchantPosterTemplateBgPreviewToJson(
    MerchantPosterTemplateBgPreview entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['mediaName'] = entity.mediaName;
  data['url'] = entity.url;
  return data;
}
