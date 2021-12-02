import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

class MerchantPosterEntity with JsonConvert<MerchantPosterEntity> {
  String? name;
  MerchantPosterBackground? background;
  List<MerchantPosterImages>? images;
  List<MerchantPosterTexts>? texts;
  String? url;
  // dynamic? imageLoops;
  // dynamic? mediaImg;
  List<MerchantPosterBgPreview>? bgPreview;
  // dynamic? textLoops;
}

class MerchantPosterBackground with JsonConvert<MerchantPosterBackground> {
  int? x;
  int? y;
  int? w;
  int? h;
  String? id;
  // dynamic? baseOnId;
  // dynamic? xb;
  // dynamic? yb;
  // dynamic? type;
  bool? parameter;
  int? dpi;
  int? radio;
  String? url;
}

class MerchantPosterImages with JsonConvert<MerchantPosterImages> {
  int? x;
  int? y;
  int? w;
  int? h;
  String? id;
  // dynamic? baseOnId;
  // dynamic? xb;
  // dynamic? yb;
  String? type;
  bool? parameter;
  int? dpi;
  int? radio;
  String? url;
}

class MerchantPosterTexts with JsonConvert<MerchantPosterTexts> {
  int? x;
  int? y;
  int? w;
  int? h;
  String? id;
  // dynamic? baseOnId;
  // dynamic? xb;
  // dynamic? yb;
  String? type;
  bool? parameter;
  String? txt;
  String? font;
  // dynamic? fontWeight;
  String? fontFile;
  String? fontColor;
  int? fontSize;
  int? center;
  int? floatRight;
  int? lineSize;
  int? lineHeight;
  int? lines;
}

class MerchantPosterBgPreview with JsonConvert<MerchantPosterBgPreview> {
  String? mediaName;
  String? url;
}
