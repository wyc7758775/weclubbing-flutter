import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';
import 'package:com_weclubbing_vicpalm/generated/json/base/json_field.dart';

class MerchantPosterTemplateEntity
    with JsonConvert<MerchantPosterTemplateEntity> {
  List<MerchantPosterTemplateMediaImg>? mediaImg;
  String? groupName;
  String? name;
  @JSONField(name: "list")
  List<MerchantPosterTemplateList>? xList;
  List<MerchantPosterTemplateBgPreview>? bgPreview;
}

class MerchantPosterTemplateMediaImg
    with JsonConvert<MerchantPosterTemplateMediaImg> {
  String? mediaName;
  String? url;
}

class MerchantPosterTemplateList with JsonConvert<MerchantPosterTemplateList> {
  String? id;
  String? templateName;
  String? templateType;
  String? templateCode;
  String? content;
  // dynamic? appId;
  MerchantPosterTemplateListData? data;
}

class MerchantPosterTemplateListData
    with JsonConvert<MerchantPosterTemplateListData> {
  String? name;
  MerchantPosterTemplateListDataBackground? background;
  List<MerchantPosterTemplateListDataImages>? images;
  List<MerchantPosterTemplateListDataTexts>? texts;
  // dynamic? url;
  List<MerchantPosterTemplateListDataImageLoops>? imageLoops;
  List<MerchantPosterTemplateListDataMediaImg>? mediaImg;
  List<MerchantPosterTemplateListDataBgPreview>? bgPreview;
  List<MerchantPosterTemplateListDataTextLoops>? textLoops;
}

class MerchantPosterTemplateListDataBackground
    with JsonConvert<MerchantPosterTemplateListDataBackground> {
  double? x;
  double? y;
  double? w;
  double? h;
  String? id;
  // dynamic? baseOnId;
  // dynamic? xb;
  // dynamic? yb;
  // dynamic? type;
  bool? parameter;
  double? dpi;
  double? radio;
  String? url;
}

class MerchantPosterTemplateListDataImages
    with JsonConvert<MerchantPosterTemplateListDataImages> {
  double? x;
  double? y;
  double? w;
  double? h;
  String? id;
  String? baseOnId;
  // dynamic? xb;
  // dynamic? yb;
  // dynamic? type;
  bool? parameter;
  double? dpi;
  double? radio;
  String? url;
}

class MerchantPosterTemplateListDataTexts
    with JsonConvert<MerchantPosterTemplateListDataTexts> {
  double? x;
  double? y;
  double? w;
  double? h;
  String? id;
  // dynamic? baseOnId;
  // dynamic? xb;
  // dynamic? yb;
  // dynamic? type;
  bool? parameter;
  // dynamic? txt;
  String? font;
  // dynamic? fontWeight;
  String? fontFile;
  String? fontColor;
  double? fontSize;
  double? center;
  double? floatRight;
  double? lineSize;
  double? lineHeight;
  double? lines;
}

class MerchantPosterTemplateListDataImageLoops
    with JsonConvert<MerchantPosterTemplateListDataImageLoops> {
  double? x;
  double? y;
  double? w;
  double? h;
  String? id;
  // dynamic? baseOnId;
  // dynamic? xb;
  // dynamic? yb;
  // dynamic? type;
  bool? parameter;
  double? dpi;
  double? radio;
  // dynamic? url;
  double? loop;
  String? xl;
  String? yl;
}

class MerchantPosterTemplateListDataMediaImg
    with JsonConvert<MerchantPosterTemplateListDataMediaImg> {
  String? mediaName;
  String? url;
}

class MerchantPosterTemplateListDataBgPreview
    with JsonConvert<MerchantPosterTemplateListDataBgPreview> {
  String? mediaName;
  String? url;
}

class MerchantPosterTemplateListDataTextLoops
    with JsonConvert<MerchantPosterTemplateListDataTextLoops> {
  double? x;
  double? y;
  double? w;
  double? h;
  String? id;
  // dynamic? baseOnId;
  // dynamic? xb;
  // dynamic? yb;
  // dynamic? type;
  bool? parameter;
  // dynamic? txt;
  String? font;
  // dynamic? fontWeight;
  String? fontFile;
  String? fontColor;
  double? fontSize;
  double? center;
  double? floatRight;
  double? lineSize;
  double? lineHeight;
  double? lines;
  double? loop;
  String? xl;
  String? yl;
}

class MerchantPosterTemplateBgPreview
    with JsonConvert<MerchantPosterTemplateBgPreview> {
  String? mediaName;
  String? url;
}
