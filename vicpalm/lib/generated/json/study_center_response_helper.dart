import 'package:com_weclubbing_vicpalm/routes/user/models/study_center_response.dart';

studyCenterResponseFromJson(
    StudyCenterResponse data, Map<String, dynamic> json) {
  if (json['modifiedTime'] != null) {
    data.modifiedTime =
        StudyCenterResponseModifiedTime().fromJson(json['modifiedTime']);
  }
  if (json['icon'] != null) {
    data.icon = json['icon'].toString();
  }
  if (json['pid'] != null) {
    data.pid = json['pid'] is String
        ? double.tryParse(json['pid'])
        : json['pid'].toDouble();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? double.tryParse(json['sort'])
        : json['sort'].toDouble();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  if (json['jumpUrl'] != null) {
    data.jumpUrl = json['jumpUrl'].toString();
  }
  if (json['objectList'] != null) {
    data.objectList = json['objectList'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime =
        StudyCenterResponseCreatedTime().fromJson(json['createdTime']);
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['tag'] != null) {
    data.tag = json['tag'].toString();
  }
  if (json['webVisible'] != null) {
    data.webVisible = json['webVisible'] is String
        ? double.tryParse(json['webVisible'])
        : json['webVisible'].toDouble();
  }
  if (json['dataList'] != null) {
    data.dataList = (json['dataList'] as List)
        .map((v) => StudyCenterResponseDataList().fromJson(v))
        .toList();
  }
  if (json['cateList'] != null) {
    data.cateList = (json['cateList'] as List)
        .map((v) => StudyCenterResponseDataList().fromJson(v))
        .toList();
  }
  if (json['tagList'] != null) {
    data.tagList = (json['tagList'] as List)
        .map((v) => v.toString())
        .toList()
        .cast<String>();
  }
  return data;
}

Map<String, dynamic> studyCenterResponseToJson(StudyCenterResponse entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['modifiedTime'] = entity.modifiedTime?.toJson();
  data['icon'] = entity.icon;
  data['pid'] = entity.pid;
  data['sort'] = entity.sort;
  data['type'] = entity.type;
  data['jumpUrl'] = entity.jumpUrl;
  data['objectList'] = entity.objectList;
  data['name'] = entity.name;
  data['createdTime'] = entity.createdTime?.toJson();
  data['id'] = entity.id;
  data['tag'] = entity.tag;
  data['webVisible'] = entity.webVisible;
  data['dataList'] = entity.dataList?.map((v) => v.toJson())?.toList();
  data['cateList'] = entity.cateList?.map((v) => v.toJson())?.toList();
  data['tagList'] = entity.tagList;
  return data;
}

studyCenterResponseModifiedTimeFromJson(
    StudyCenterResponseModifiedTime data, Map<String, dynamic> json) {
  if (json['date'] != null) {
    data.date = json['date'] is String
        ? double.tryParse(json['date'])
        : json['date'].toDouble();
  }
  if (json['hours'] != null) {
    data.hours = json['hours'] is String
        ? double.tryParse(json['hours'])
        : json['hours'].toDouble();
  }
  if (json['seconds'] != null) {
    data.seconds = json['seconds'] is String
        ? double.tryParse(json['seconds'])
        : json['seconds'].toDouble();
  }
  if (json['month'] != null) {
    data.month = json['month'] is String
        ? double.tryParse(json['month'])
        : json['month'].toDouble();
  }
  if (json['timezoneOffset'] != null) {
    data.timezoneOffset = json['timezoneOffset'] is String
        ? double.tryParse(json['timezoneOffset'])
        : json['timezoneOffset'].toDouble();
  }
  if (json['year'] != null) {
    data.year = json['year'] is String
        ? double.tryParse(json['year'])
        : json['year'].toDouble();
  }
  if (json['minutes'] != null) {
    data.minutes = json['minutes'] is String
        ? double.tryParse(json['minutes'])
        : json['minutes'].toDouble();
  }
  if (json['time'] != null) {
    data.time = json['time'] is String
        ? double.tryParse(json['time'])
        : json['time'].toDouble();
  }
  if (json['day'] != null) {
    data.day = json['day'] is String
        ? double.tryParse(json['day'])
        : json['day'].toDouble();
  }
  return data;
}

Map<String, dynamic> studyCenterResponseModifiedTimeToJson(
    StudyCenterResponseModifiedTime entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['date'] = entity.date;
  data['hours'] = entity.hours;
  data['seconds'] = entity.seconds;
  data['month'] = entity.month;
  data['timezoneOffset'] = entity.timezoneOffset;
  data['year'] = entity.year;
  data['minutes'] = entity.minutes;
  data['time'] = entity.time;
  data['day'] = entity.day;
  return data;
}

studyCenterResponseCreatedTimeFromJson(
    StudyCenterResponseCreatedTime data, Map<String, dynamic> json) {
  if (json['date'] != null) {
    data.date = json['date'] is String
        ? double.tryParse(json['date'])
        : json['date'].toDouble();
  }
  if (json['hours'] != null) {
    data.hours = json['hours'] is String
        ? double.tryParse(json['hours'])
        : json['hours'].toDouble();
  }
  if (json['seconds'] != null) {
    data.seconds = json['seconds'] is String
        ? double.tryParse(json['seconds'])
        : json['seconds'].toDouble();
  }
  if (json['month'] != null) {
    data.month = json['month'] is String
        ? double.tryParse(json['month'])
        : json['month'].toDouble();
  }
  if (json['timezoneOffset'] != null) {
    data.timezoneOffset = json['timezoneOffset'] is String
        ? double.tryParse(json['timezoneOffset'])
        : json['timezoneOffset'].toDouble();
  }
  if (json['year'] != null) {
    data.year = json['year'] is String
        ? double.tryParse(json['year'])
        : json['year'].toDouble();
  }
  if (json['minutes'] != null) {
    data.minutes = json['minutes'] is String
        ? double.tryParse(json['minutes'])
        : json['minutes'].toDouble();
  }
  if (json['time'] != null) {
    data.time = json['time'] is String
        ? double.tryParse(json['time'])
        : json['time'].toDouble();
  }
  if (json['day'] != null) {
    data.day = json['day'] is String
        ? double.tryParse(json['day'])
        : json['day'].toDouble();
  }
  return data;
}

Map<String, dynamic> studyCenterResponseCreatedTimeToJson(
    StudyCenterResponseCreatedTime entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['date'] = entity.date;
  data['hours'] = entity.hours;
  data['seconds'] = entity.seconds;
  data['month'] = entity.month;
  data['timezoneOffset'] = entity.timezoneOffset;
  data['year'] = entity.year;
  data['minutes'] = entity.minutes;
  data['time'] = entity.time;
  data['day'] = entity.day;
  return data;
}

studyCenterResponseDataListFromJson(
    StudyCenterResponseDataList data, Map<String, dynamic> json) {
  if (json['modifiedTime'] != null) {
    data.modifiedTime = StudyCenterResponseDataListModifiedTime()
        .fromJson(json['modifiedTime']);
  }
  if (json['webType'] != null) {
    data.webType = json['webType'].toString();
  }
  if (json['icon'] != null) {
    data.icon = json['icon'].toString();
  }
  if (json['pid'] != null) {
    data.pid = json['pid'] is String
        ? double.tryParse(json['pid'])
        : json['pid'].toDouble();
  }
  if (json['media'] != null) {
    data.media = json['media'].toString();
  }
  if (json['title'] != null) {
    data.title = json['title'].toString();
  }
  if (json['content'] != null) {
    data.content = json['content'].toString();
  }
  if (json['jumpUrl'] != null) {
    data.jumpUrl = json['jumpUrl'].toString();
  }
  if (json['context'] != null) {
    data.context = json['context'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime =
        StudyCenterResponseDataListCreatedTime().fromJson(json['createdTime']);
  }
  if (json['isFavorites'] != null) {
    data.isFavorites = json['isFavorites'] is String
        ? double.tryParse(json['isFavorites'])
        : json['isFavorites'].toDouble();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['tag'] != null) {
    data.tag = json['tag'].toString();
  }
  if (json['webVisible'] != null) {
    data.webVisible = json['webVisible'] is String
        ? double.tryParse(json['webVisible'])
        : json['webVisible'].toDouble();
  }
  if (json['editor'] != null) {
    data.editor = json['editor'];
  }
  if (json['toMerchantIndex'] != null) {
    data.toMerchantIndex = json['toMerchantIndex'].toString();
  }
  if (json['htmlUrl'] != null) {
    data.htmlUrl = json['htmlUrl'].toString();
  }
  if (json['reading'] != null) {
    data.reading = json['reading'] is String
        ? double.tryParse(json['reading'])
        : json['reading'].toDouble();
  }
  if (json['htmlData'] != null) {
    data.htmlData = json['htmlData'].toString();
  }
  if (json['webTime'] != null) {
    data.webTime = json['webTime'].toString();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? double.tryParse(json['sort'])
        : json['sort'].toDouble();
  }
  if (json['sharing'] != null) {
    data.sharing = json['sharing'] is String
        ? double.tryParse(json['sharing'])
        : json['sharing'].toDouble();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['isWeb'] != null) {
    data.isWeb = json['isWeb'] is String
        ? double.tryParse(json['isWeb'])
        : json['isWeb'].toDouble();
  }
  if (json['sourceImage'] != null) {
    data.sourceImage = json['sourceImage'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? double.tryParse(json['status'])
        : json['status'].toDouble();
  }
  return data;
}

Map<String, dynamic> studyCenterResponseDataListToJson(
    StudyCenterResponseDataList entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['modifiedTime'] = entity.modifiedTime?.toJson();
  data['webType'] = entity.webType;
  data['icon'] = entity.icon;
  data['pid'] = entity.pid;
  data['media'] = entity.media;
  data['title'] = entity.title;
  data['content'] = entity.content;
  data['jumpUrl'] = entity.jumpUrl;
  data['context'] = entity.context;
  data['createdTime'] = entity.createdTime?.toJson();
  data['isFavorites'] = entity.isFavorites;
  data['id'] = entity.id;
  data['tag'] = entity.tag;
  data['webVisible'] = entity.webVisible;
  data['editor'] = entity.editor;
  data['toMerchantIndex'] = entity.toMerchantIndex;
  data['htmlUrl'] = entity.htmlUrl;
  data['reading'] = entity.reading;
  data['htmlData'] = entity.htmlData;
  data['webTime'] = entity.webTime;
  data['sort'] = entity.sort;
  data['sharing'] = entity.sharing;
  data['url'] = entity.url;
  data['isWeb'] = entity.isWeb;
  data['sourceImage'] = entity.sourceImage;
  data['status'] = entity.status;
  return data;
}

studyCenterResponseDataListModifiedTimeFromJson(
    StudyCenterResponseDataListModifiedTime data, Map<String, dynamic> json) {
  if (json['date'] != null) {
    data.date = json['date'] is String
        ? double.tryParse(json['date'])
        : json['date'].toDouble();
  }
  if (json['hours'] != null) {
    data.hours = json['hours'] is String
        ? double.tryParse(json['hours'])
        : json['hours'].toDouble();
  }
  if (json['seconds'] != null) {
    data.seconds = json['seconds'] is String
        ? double.tryParse(json['seconds'])
        : json['seconds'].toDouble();
  }
  if (json['month'] != null) {
    data.month = json['month'] is String
        ? double.tryParse(json['month'])
        : json['month'].toDouble();
  }
  if (json['timezoneOffset'] != null) {
    data.timezoneOffset = json['timezoneOffset'] is String
        ? double.tryParse(json['timezoneOffset'])
        : json['timezoneOffset'].toDouble();
  }
  if (json['year'] != null) {
    data.year = json['year'] is String
        ? double.tryParse(json['year'])
        : json['year'].toDouble();
  }
  if (json['minutes'] != null) {
    data.minutes = json['minutes'] is String
        ? double.tryParse(json['minutes'])
        : json['minutes'].toDouble();
  }
  if (json['time'] != null) {
    data.time = json['time'] is String
        ? double.tryParse(json['time'])
        : json['time'].toDouble();
  }
  if (json['day'] != null) {
    data.day = json['day'] is String
        ? double.tryParse(json['day'])
        : json['day'].toDouble();
  }
  return data;
}

Map<String, dynamic> studyCenterResponseDataListModifiedTimeToJson(
    StudyCenterResponseDataListModifiedTime entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['date'] = entity.date;
  data['hours'] = entity.hours;
  data['seconds'] = entity.seconds;
  data['month'] = entity.month;
  data['timezoneOffset'] = entity.timezoneOffset;
  data['year'] = entity.year;
  data['minutes'] = entity.minutes;
  data['time'] = entity.time;
  data['day'] = entity.day;
  return data;
}

studyCenterResponseDataListCreatedTimeFromJson(
    StudyCenterResponseDataListCreatedTime data, Map<String, dynamic> json) {
  if (json['date'] != null) {
    data.date = json['date'] is String
        ? double.tryParse(json['date'])
        : json['date'].toDouble();
  }
  if (json['hours'] != null) {
    data.hours = json['hours'] is String
        ? double.tryParse(json['hours'])
        : json['hours'].toDouble();
  }
  if (json['seconds'] != null) {
    data.seconds = json['seconds'] is String
        ? double.tryParse(json['seconds'])
        : json['seconds'].toDouble();
  }
  if (json['month'] != null) {
    data.month = json['month'] is String
        ? double.tryParse(json['month'])
        : json['month'].toDouble();
  }
  if (json['timezoneOffset'] != null) {
    data.timezoneOffset = json['timezoneOffset'] is String
        ? double.tryParse(json['timezoneOffset'])
        : json['timezoneOffset'].toDouble();
  }
  if (json['year'] != null) {
    data.year = json['year'] is String
        ? double.tryParse(json['year'])
        : json['year'].toDouble();
  }
  if (json['minutes'] != null) {
    data.minutes = json['minutes'] is String
        ? double.tryParse(json['minutes'])
        : json['minutes'].toDouble();
  }
  if (json['time'] != null) {
    data.time = json['time'] is String
        ? double.tryParse(json['time'])
        : json['time'].toDouble();
  }
  if (json['day'] != null) {
    data.day = json['day'] is String
        ? double.tryParse(json['day'])
        : json['day'].toDouble();
  }
  return data;
}

Map<String, dynamic> studyCenterResponseDataListCreatedTimeToJson(
    StudyCenterResponseDataListCreatedTime entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['date'] = entity.date;
  data['hours'] = entity.hours;
  data['seconds'] = entity.seconds;
  data['month'] = entity.month;
  data['timezoneOffset'] = entity.timezoneOffset;
  data['year'] = entity.year;
  data['minutes'] = entity.minutes;
  data['time'] = entity.time;
  data['day'] = entity.day;
  return data;
}
