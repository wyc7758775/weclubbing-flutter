import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class DailyPosterDetailEntity with JsonConvert<DailyPosterDetailEntity> {
  dynamic mediaImg;
  List<DailyPosterDetailImages>? images;
  List<DailyPosterDetailTexts>? texts;
  DailyPosterDetailBackground? background;
  dynamic imageLoops;
  String? name;
  dynamic textLoops;
  List<dynamic>? bgPreview;
  String? url;
}

class DailyPosterDetailImages with JsonConvert<DailyPosterDetailImages> {
  int? h;
  dynamic yb;
  dynamic baseOnId;
  dynamic xb;
  dynamic type;
  String? url;
  int? radio;
  bool? parameter;
  int? w;
  int? x;
  int? y;
  String? id;
  int? dpi;
}

class DailyPosterDetailTexts with JsonConvert<DailyPosterDetailTexts> {
  int? center;
  int? floatRight;
  int? h;
  dynamic yb;
  dynamic baseOnId;
  dynamic xb;
  dynamic type;
  int? lineSize;
  String? fontFile;
  String? txt;
  bool? parameter;
  int? w;
  int? x;
  int? y;
  int? fontSize;
  int? lineHeight;
  String? id;
  int? lines;
  String? fontColor;
  String? fontWeight;
  String? font;
}

class DailyPosterDetailBackground
    with JsonConvert<DailyPosterDetailBackground> {
  int? h;
  dynamic yb;
  dynamic baseOnId;
  dynamic xb;
  dynamic type;
  String? url;
  int? radio;
  bool? parameter;
  int? w;
  int? x;
  int? y;
  String? id;
  int? dpi;
}
