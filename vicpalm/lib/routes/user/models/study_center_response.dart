import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 学习园地首页返回
class StudyCenterResponse with JsonConvert<StudyCenterResponse> {
  StudyCenterResponseModifiedTime? modifiedTime;
  String? icon;
  double? pid;
  double? sort;
  String? type;
  String? jumpUrl;
  String? objectList;
  String? name;
  StudyCenterResponseCreatedTime? createdTime;
  String? id;
  String? tag;
  double? webVisible;
  List<StudyCenterResponseDataList>? dataList;
  List<StudyCenterResponseDataList>? cateList;
  List<String>? tagList;
}

///
class StudyCenterResponseModifiedTime
    with JsonConvert<StudyCenterResponseModifiedTime> {
  ///
  double? date;

  ///
  double? hours;

  ///
  double? seconds;

  ///
  double? month;

  ///
  double? timezoneOffset;

  ///
  double? year;

  ///
  double? minutes;

  ///
  double? time;

  ///
  double? day;
}

///
class StudyCenterResponseCreatedTime
    with JsonConvert<StudyCenterResponseCreatedTime> {
  ///
  double? date;

  ///
  double? hours;

  ///
  double? seconds;

  ///
  double? month;

  ///
  double? timezoneOffset;

  ///
  double? year;

  ///
  double? minutes;

  ///
  double? time;

  ///
  double? day;
}

///
class StudyCenterResponseDataList
    with JsonConvert<StudyCenterResponseDataList> {
  ///
  StudyCenterResponseDataListModifiedTime? modifiedTime;

  ///
  String? webType;

  ///
  String? icon;

  ///
  double? pid;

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
  StudyCenterResponseDataListCreatedTime? createdTime;

  ///
  double? isFavorites;

  ///
  String? id;

  ///
  String? tag;

  ///
  double? webVisible;

  ///
  bool? editor;

  ///
  String? toMerchantIndex;

  ///
  String? htmlUrl;

  ///
  double? reading;

  ///
  String? htmlData;

  ///
  String? webTime;

  ///
  double? sort;

  ///
  double? sharing;

  ///
  String? url;

  ///
  double? isWeb;

  ///
  String? sourceImage;

  ///
  double? status;
}

///
class StudyCenterResponseDataListModifiedTime
    with JsonConvert<StudyCenterResponseDataListModifiedTime> {
  ///
  double? date;

  ///
  double? hours;

  ///
  double? seconds;

  ///
  double? month;

  ///
  double? timezoneOffset;

  ///
  double? year;

  ///
  double? minutes;

  ///
  double? time;

  ///
  double? day;
}

///
class StudyCenterResponseDataListCreatedTime
    with JsonConvert<StudyCenterResponseDataListCreatedTime> {
  ///
  double? date;

  ///
  double? hours;

  ///
  double? seconds;

  ///
  double? month;

  ///
  double? timezoneOffset;

  ///
  double? year;

  ///
  double? minutes;

  ///
  double? time;

  ///
  double? day;
}
