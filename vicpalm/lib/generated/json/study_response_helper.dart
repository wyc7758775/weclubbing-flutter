import 'dart:core';

import 'package:com_weclubbing_vicpalm/routes/user/models/study_response.dart';

studyResponseFromJson(StudyResponse data, Map<String, dynamic> json) {
  if (json['modifiedTime'] != null) {
    data.modifiedTime =
        StudyResponseModifiedTime().fromJson(json['modifiedTime']);
  }
  if (json['icon'] != null) {
    data.icon = json['icon'].toString();
  }
  if (json['pid'] != null) {
    data.pid =
        json['pid'] is String ? int.tryParse(json['pid']) : json['pid'].toInt();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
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
    data.createdTime = StudyResponseCreatedTime().fromJson(json['createdTime']);
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['tag'] != null) {
    data.tag = json['tag'].toString();
  }
  if (json['webVisible'] != null) {
    data.webVisible = json['webVisible'] is String
        ? int.tryParse(json['webVisible'])
        : json['webVisible'].toInt();
  }
  if (json['cateList'] != null) {
    data.cateList = (json['cateList'] as List)
        .map((v) => StudyResponseCateList().fromJson(v))
        .toList();
  }
  if (json['dataList'] != null) {
    data.dataList = (json['dataList'] as List)
        .map((v) => StudyResponseDataList().fromJson(v))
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

Map<String, dynamic> studyResponseToJson(StudyResponse entity) {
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
  data['cateList'] = entity.cateList?.map((v) => v.toJson())?.toList();
  data['dataList'] = entity.dataList?.map((v) => v.toJson())?.toList();
  data['tagList'] = entity.tagList;
  return data;
}

studyResponseModifiedTimeFromJson(
    StudyResponseModifiedTime data, Map<String, dynamic> json) {
  if (json['date'] != null) {
    data.date = json['date'] is String
        ? int.tryParse(json['date'])
        : json['date'].toInt();
  }
  if (json['hours'] != null) {
    data.hours = json['hours'] is String
        ? int.tryParse(json['hours'])
        : json['hours'].toInt();
  }
  if (json['seconds'] != null) {
    data.seconds = json['seconds'] is String
        ? int.tryParse(json['seconds'])
        : json['seconds'].toInt();
  }
  if (json['month'] != null) {
    data.month = json['month'] is String
        ? int.tryParse(json['month'])
        : json['month'].toInt();
  }
  if (json['timezoneOffset'] != null) {
    data.timezoneOffset = json['timezoneOffset'] is String
        ? int.tryParse(json['timezoneOffset'])
        : json['timezoneOffset'].toInt();
  }
  if (json['year'] != null) {
    data.year = json['year'] is String
        ? int.tryParse(json['year'])
        : json['year'].toInt();
  }
  if (json['minutes'] != null) {
    data.minutes = json['minutes'] is String
        ? int.tryParse(json['minutes'])
        : json['minutes'].toInt();
  }
  if (json['time'] != null) {
    data.time = json['time'] is String
        ? int.tryParse(json['time'])
        : json['time'].toInt();
  }
  if (json['day'] != null) {
    data.day =
        json['day'] is String ? int.tryParse(json['day']) : json['day'].toInt();
  }
  return data;
}

Map<String, dynamic> studyResponseModifiedTimeToJson(
    StudyResponseModifiedTime entity) {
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

studyResponseCreatedTimeFromJson(
    StudyResponseCreatedTime data, Map<String, dynamic> json) {
  if (json['date'] != null) {
    data.date = json['date'] is String
        ? int.tryParse(json['date'])
        : json['date'].toInt();
  }
  if (json['hours'] != null) {
    data.hours = json['hours'] is String
        ? int.tryParse(json['hours'])
        : json['hours'].toInt();
  }
  if (json['seconds'] != null) {
    data.seconds = json['seconds'] is String
        ? int.tryParse(json['seconds'])
        : json['seconds'].toInt();
  }
  if (json['month'] != null) {
    data.month = json['month'] is String
        ? int.tryParse(json['month'])
        : json['month'].toInt();
  }
  if (json['timezoneOffset'] != null) {
    data.timezoneOffset = json['timezoneOffset'] is String
        ? int.tryParse(json['timezoneOffset'])
        : json['timezoneOffset'].toInt();
  }
  if (json['year'] != null) {
    data.year = json['year'] is String
        ? int.tryParse(json['year'])
        : json['year'].toInt();
  }
  if (json['minutes'] != null) {
    data.minutes = json['minutes'] is String
        ? int.tryParse(json['minutes'])
        : json['minutes'].toInt();
  }
  if (json['time'] != null) {
    data.time = json['time'] is String
        ? int.tryParse(json['time'])
        : json['time'].toInt();
  }
  if (json['day'] != null) {
    data.day =
        json['day'] is String ? int.tryParse(json['day']) : json['day'].toInt();
  }
  return data;
}

Map<String, dynamic> studyResponseCreatedTimeToJson(
    StudyResponseCreatedTime entity) {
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

studyResponseCateListFromJson(
    StudyResponseCateList data, Map<String, dynamic> json) {
  if (json['modifiedTime'] != null) {
    data.modifiedTime =
        StudyResponseCateListModifiedTime().fromJson(json['modifiedTime']);
  }
  if (json['icon'] != null) {
    data.icon = json['icon'].toString();
  }
  if (json['pid'] != null) {
    data.pid =
        json['pid'] is String ? int.tryParse(json['pid']) : json['pid'].toInt();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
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
        StudyResponseCateListCreatedTime().fromJson(json['createdTime']);
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['tag'] != null) {
    data.tag = json['tag'].toString();
  }
  if (json['webVisible'] != null) {
    data.webVisible = json['webVisible'] is String
        ? int.tryParse(json['webVisible'])
        : json['webVisible'].toInt();
  }
  return data;
}

Map<String, dynamic> studyResponseCateListToJson(StudyResponseCateList entity) {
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
  return data;
}

studyResponseCateListModifiedTimeFromJson(
    StudyResponseCateListModifiedTime data, Map<String, dynamic> json) {
  if (json['date'] != null) {
    data.date = json['date'] is String
        ? int.tryParse(json['date'])
        : json['date'].toInt();
  }
  if (json['hours'] != null) {
    data.hours = json['hours'] is String
        ? int.tryParse(json['hours'])
        : json['hours'].toInt();
  }
  if (json['seconds'] != null) {
    data.seconds = json['seconds'] is String
        ? int.tryParse(json['seconds'])
        : json['seconds'].toInt();
  }
  if (json['month'] != null) {
    data.month = json['month'] is String
        ? int.tryParse(json['month'])
        : json['month'].toInt();
  }
  if (json['timezoneOffset'] != null) {
    data.timezoneOffset = json['timezoneOffset'] is String
        ? int.tryParse(json['timezoneOffset'])
        : json['timezoneOffset'].toInt();
  }
  if (json['year'] != null) {
    data.year = json['year'] is String
        ? int.tryParse(json['year'])
        : json['year'].toInt();
  }
  if (json['minutes'] != null) {
    data.minutes = json['minutes'] is String
        ? int.tryParse(json['minutes'])
        : json['minutes'].toInt();
  }
  if (json['time'] != null) {
    data.time = json['time'] is String
        ? int.tryParse(json['time'])
        : json['time'].toInt();
  }
  if (json['day'] != null) {
    data.day =
        json['day'] is String ? int.tryParse(json['day']) : json['day'].toInt();
  }
  return data;
}

Map<String, dynamic> studyResponseCateListModifiedTimeToJson(
    StudyResponseCateListModifiedTime entity) {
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

studyResponseCateListCreatedTimeFromJson(
    StudyResponseCateListCreatedTime data, Map<String, dynamic> json) {
  if (json['date'] != null) {
    data.date = json['date'] is String
        ? int.tryParse(json['date'])
        : json['date'].toInt();
  }
  if (json['hours'] != null) {
    data.hours = json['hours'] is String
        ? int.tryParse(json['hours'])
        : json['hours'].toInt();
  }
  if (json['seconds'] != null) {
    data.seconds = json['seconds'] is String
        ? int.tryParse(json['seconds'])
        : json['seconds'].toInt();
  }
  if (json['month'] != null) {
    data.month = json['month'] is String
        ? int.tryParse(json['month'])
        : json['month'].toInt();
  }
  if (json['timezoneOffset'] != null) {
    data.timezoneOffset = json['timezoneOffset'] is String
        ? int.tryParse(json['timezoneOffset'])
        : json['timezoneOffset'].toInt();
  }
  if (json['year'] != null) {
    data.year = json['year'] is String
        ? int.tryParse(json['year'])
        : json['year'].toInt();
  }
  if (json['minutes'] != null) {
    data.minutes = json['minutes'] is String
        ? int.tryParse(json['minutes'])
        : json['minutes'].toInt();
  }
  if (json['time'] != null) {
    data.time = json['time'] is String
        ? int.tryParse(json['time'])
        : json['time'].toInt();
  }
  if (json['day'] != null) {
    data.day =
        json['day'] is String ? int.tryParse(json['day']) : json['day'].toInt();
  }
  return data;
}

Map<String, dynamic> studyResponseCateListCreatedTimeToJson(
    StudyResponseCateListCreatedTime entity) {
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

studyResponseDataListFromJson(
    StudyResponseDataList data, Map<String, dynamic> json) {
  if (json['modifiedTime'] != null) {
    data.modifiedTime =
        StudyResponseDataListModifiedTime().fromJson(json['modifiedTime']);
  }
  if (json['webType'] != null) {
    data.webType = json['webType'].toString();
  }
  if (json['icon'] != null) {
    data.icon = json['icon'].toString();
  }
  if (json['pid'] != null) {
    data.pid =
        json['pid'] is String ? int.tryParse(json['pid']) : json['pid'].toInt();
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
        StudyResponseDataListCreatedTime().fromJson(json['createdTime']);
  }
  if (json['isFavorites'] != null) {
    data.isFavorites = json['isFavorites'] is String
        ? int.tryParse(json['isFavorites'])
        : json['isFavorites'].toInt();
  }
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['tag'] != null) {
    data.tag = json['tag'].toString();
  }
  if (json['webVisible'] != null) {
    data.webVisible = json['webVisible'] is String
        ? int.tryParse(json['webVisible'])
        : json['webVisible'].toInt();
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
        ? int.tryParse(json['reading'])
        : json['reading'].toInt();
  }
  if (json['htmlData'] != null) {
    data.htmlData = json['htmlData'].toString();
  }
  if (json['webTime'] != null) {
    data.webTime = json['webTime'].toString();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['sharing'] != null) {
    data.sharing = json['sharing'] is String
        ? int.tryParse(json['sharing'])
        : json['sharing'].toInt();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['isWeb'] != null) {
    data.isWeb = json['isWeb'] is String
        ? int.tryParse(json['isWeb'])
        : json['isWeb'].toInt();
  }
  if (json['sourceImage'] != null) {
    data.sourceImage = json['sourceImage'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  return data;
}

Map<String, dynamic> studyResponseDataListToJson(StudyResponseDataList entity) {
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

studyResponseDataListModifiedTimeFromJson(
    StudyResponseDataListModifiedTime data, Map<String, dynamic> json) {
  if (json['date'] != null) {
    data.date = json['date'] is String
        ? int.tryParse(json['date'])
        : json['date'].toInt();
  }
  if (json['hours'] != null) {
    data.hours = json['hours'] is String
        ? int.tryParse(json['hours'])
        : json['hours'].toInt();
  }
  if (json['seconds'] != null) {
    data.seconds = json['seconds'] is String
        ? int.tryParse(json['seconds'])
        : json['seconds'].toInt();
  }
  if (json['month'] != null) {
    data.month = json['month'] is String
        ? int.tryParse(json['month'])
        : json['month'].toInt();
  }
  if (json['timezoneOffset'] != null) {
    data.timezoneOffset = json['timezoneOffset'] is String
        ? int.tryParse(json['timezoneOffset'])
        : json['timezoneOffset'].toInt();
  }
  if (json['year'] != null) {
    data.year = json['year'] is String
        ? int.tryParse(json['year'])
        : json['year'].toInt();
  }
  if (json['minutes'] != null) {
    data.minutes = json['minutes'] is String
        ? int.tryParse(json['minutes'])
        : json['minutes'].toInt();
  }
  if (json['time'] != null) {
    data.time = json['time'] is String
        ? int.tryParse(json['time'])
        : json['time'].toInt();
  }
  if (json['day'] != null) {
    data.day =
        json['day'] is String ? int.tryParse(json['day']) : json['day'].toInt();
  }
  return data;
}

Map<String, dynamic> studyResponseDataListModifiedTimeToJson(
    StudyResponseDataListModifiedTime entity) {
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

studyResponseDataListCreatedTimeFromJson(
    StudyResponseDataListCreatedTime data, Map<String, dynamic> json) {
  if (json['date'] != null) {
    data.date = json['date'] is String
        ? int.tryParse(json['date'])
        : json['date'].toInt();
  }
  if (json['hours'] != null) {
    data.hours = json['hours'] is String
        ? int.tryParse(json['hours'])
        : json['hours'].toInt();
  }
  if (json['seconds'] != null) {
    data.seconds = json['seconds'] is String
        ? int.tryParse(json['seconds'])
        : json['seconds'].toInt();
  }
  if (json['month'] != null) {
    data.month = json['month'] is String
        ? int.tryParse(json['month'])
        : json['month'].toInt();
  }
  if (json['timezoneOffset'] != null) {
    data.timezoneOffset = json['timezoneOffset'] is String
        ? int.tryParse(json['timezoneOffset'])
        : json['timezoneOffset'].toInt();
  }
  if (json['year'] != null) {
    data.year = json['year'] is String
        ? int.tryParse(json['year'])
        : json['year'].toInt();
  }
  if (json['minutes'] != null) {
    data.minutes = json['minutes'] is String
        ? int.tryParse(json['minutes'])
        : json['minutes'].toInt();
  }
  if (json['time'] != null) {
    data.time = json['time'] is String
        ? int.tryParse(json['time'])
        : json['time'].toInt();
  }
  if (json['day'] != null) {
    data.day =
        json['day'] is String ? int.tryParse(json['day']) : json['day'].toInt();
  }
  return data;
}

Map<String, dynamic> studyResponseDataListCreatedTimeToJson(
    StudyResponseDataListCreatedTime entity) {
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
