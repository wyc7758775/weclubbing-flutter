import 'dart:core';

import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 学习园地首页返回
class StudyResponse with JsonConvert<StudyResponse> {
  ///
  StudyResponseModifiedTime? modifiedTime;

  ///
  String? icon;

  ///
  int? pid;

  ///
  int? sort;

  ///
  String? type;

  ///
  String? jumpUrl;

  ///
  String? objectList;

  ///
  String? name;

  ///
  StudyResponseCreatedTime? createdTime;

  ///
  String? id;

  ///
  String? tag;

  ///
  int? webVisible;

  ///
  List<StudyResponseCateList>? cateList;

  ///
  List<StudyResponseDataList>? dataList;

  ///
  List<String>? tagList;

  ///
}

///

///
class StudyResponseModifiedTime with JsonConvert<StudyResponseModifiedTime> {
  ///
  int? date;

  ///
  int? hours;

  ///
  int? seconds;

  ///
  int? month;

  ///
  int? timezoneOffset;

  ///
  int? year;

  ///
  int? minutes;

  ///
  int? time;

  ///
  int? day;
}

///
class StudyResponseCreatedTime with JsonConvert<StudyResponseCreatedTime> {
  ///
  int? date;

  ///
  int? hours;

  ///
  int? seconds;

  ///
  int? month;

  ///
  int? timezoneOffset;

  ///
  int? year;

  ///
  int? minutes;

  ///
  int? time;

  ///
  int? day;
}

///
class StudyResponseCateList with JsonConvert<StudyResponseCateList> {
  ///
  StudyResponseCateListModifiedTime? modifiedTime;

  ///
  String? icon;

  ///
  int? pid;

  ///
  int? sort;

  ///
  String? type;

  ///
  String? jumpUrl;

  ///
  String? objectList;

  ///
  String? name;

  ///
  StudyResponseCateListCreatedTime? createdTime;

  ///
  String? id;

  ///
  String? tag;

  ///
  int? webVisible;
}

///
class StudyResponseCateListModifiedTime
    with JsonConvert<StudyResponseCateListModifiedTime> {
  ///
  int? date;

  ///
  int? hours;

  ///
  int? seconds;

  ///
  int? month;

  ///
  int? timezoneOffset;

  ///
  int? year;

  ///
  int? minutes;

  ///
  int? time;

  ///
  int? day;
}

///
class StudyResponseCateListCreatedTime
    with JsonConvert<StudyResponseCateListCreatedTime> {
  ///
  int? date;

  ///
  int? hours;

  ///
  int? seconds;

  ///
  int? month;

  ///
  int? timezoneOffset;

  ///
  int? year;

  ///
  int? minutes;

  ///
  int? time;

  ///
  int? day;
}

///
class StudyResponseDataList with JsonConvert<StudyResponseDataList> {
  ///
  StudyResponseDataListModifiedTime? modifiedTime;

  ///
  String? webType;

  ///
  String? icon;

  ///
  int? pid;

  ///
  String? media;

  ///
  String? title;

  ///
  String? content;

  ///
  String? jumpUrl;

  ///
  String? context;

  ///
  StudyResponseDataListCreatedTime? createdTime;

  ///
  int? isFavorites;

  ///
  String? id;

  ///
  String? tag;

  ///
  int? webVisible;

  ///
  bool? editor;

  ///
  String? toMerchantIndex;

  ///
  String? htmlUrl;

  ///
  int? reading;

  ///
  String? htmlData;

  ///
  String? webTime;

  ///
  int? sort;

  ///
  int? sharing;

  ///
  String? url;

  ///
  int? isWeb;

  ///
  String? sourceImage;

  ///
  int? status;
}

///
class StudyResponseDataListModifiedTime
    with JsonConvert<StudyResponseDataListModifiedTime> {
  ///
  int? date;

  ///
  int? hours;

  ///
  int? seconds;

  ///
  int? month;

  ///
  int? timezoneOffset;

  ///
  int? year;

  ///
  int? minutes;

  ///
  int? time;

  ///
  int? day;
}

///
class StudyResponseDataListCreatedTime
    with JsonConvert<StudyResponseDataListCreatedTime> {
  ///
  int? date;

  ///
  int? hours;

  ///
  int? seconds;

  ///
  int? month;

  ///
  int? timezoneOffset;

  ///
  int? year;

  ///
  int? minutes;

  ///
  int? time;

  ///
  int? day;
}
