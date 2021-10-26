import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///标签树实体
class TagTreeEntity with JsonConvert<TagTreeEntity> {
  ///
  String? id;

  ///
  String? code;

  ///
  int? status;

  ///
  String? name;

  ///
  // dynamic? fullNames;

  ///
  int? sort;

  ///
  String? icon;

  ///
  List<TagTreeSubsSubsIcons>? icons;

  ///
  int? needAudited;

  ///
  int? isDefault;

  ///
  // dynamic? template;

  ///
  int? income;

  ///
  int? outcome;

  ///
  List<TagTreeSubs>? subs;

  ///
  int? level;
}

///sub
class TagTreeSubs with JsonConvert<TagTreeSubs> {
  ///
  String? id;

  ///
  String? code;

  ///
  int? status;

  ///
  String? name;

  ///
  // dynamic? fullNames;

  ///
  int? sort;

  ///
  String? icon;

  ///
  List<TagTreeSubsIcons>? icons;

  ///
  int? needAudited;

  ///
  int? isDefault;

  ///
  // dynamic? template;

  ///
  int? income;

  ///
  int? outcome;

  ///
  List<TagTreeSubsSubs>? subs;

  ///
  int? level;
}

///ICON
class TagTreeSubsIcons with JsonConvert<TagTreeSubsIcons> {
  ///
  String? id;

  ///
  String? taskTagId;

  ///
  String? url;

  ///
  String? type;
}

///
class TagTreeSubsSubs with JsonConvert<TagTreeSubsSubs> {
  ///
  String? id;

  ///
  String? code;

  ///
  int? status;

  ///
  String? name;

  ///
  // dynamic? fullNames;

  ///
  int? sort;

  ///
  String? icon;

  ///
  List<TagTreeSubsSubsIcons>? icons;

  ///
  int? needAudited;

  ///
  int? isDefault;

  ///
  // dynamic? template;

  ///
  int? income;

  ///
  int? outcome;

  ///
  // dynamic? subs;

  ///
  int? level;
}

///ICON
class TagTreeSubsSubsIcons with JsonConvert<TagTreeSubsSubsIcons> {
  ///
  String? id;

  ///
  String? taskTagId;

  ///
  String? url;

  ///
  String? type;
}
