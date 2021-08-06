import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///标签树实体
class TagTreeEntity with JsonConvert<TagTreeEntity> {
  ///
  late String id;

  ///
  late String code;

  ///
  late int status;

  ///
  late String name;

  ///
  // late dynamic fullNames;

  ///
  late int sort;

  ///
  // late dynamic icon;

  ///
  // late dynamic icons;

  ///
  late int needAudited;

  ///
  late int isDefault;

  ///
  // late dynamic template;

  ///
  late int income;

  ///
  late int outcome;

  ///
  late List<TagTreeSubs> subs;

  ///
  late int level;
}

///sub
class TagTreeSubs with JsonConvert<TagTreeSubs> {
  ///
  late String id;

  ///
  late String code;

  ///
  late int status;

  ///
  late String name;

  ///
  // late dynamic fullNames;

  ///
  late int sort;

  ///
  late String icon;

  ///
  late List<TagTreeSubsIcons> icons;

  ///
  late int needAudited;

  ///
  late int isDefault;

  ///
  // late dynamic template;

  ///
  late int income;

  ///
  late int outcome;

  ///
  late List<TagTreeSubsSubs> subs;

  ///
  late int level;
}

///ICON
class TagTreeSubsIcons with JsonConvert<TagTreeSubsIcons> {
  ///
  late String id;

  ///
  late String taskTagId;

  ///
  late String url;

  ///
  late String type;
}

///
class TagTreeSubsSubs with JsonConvert<TagTreeSubsSubs> {
  ///
  late String id;

  ///
  late String code;

  ///
  late int status;

  ///
  late String name;

  ///
  // late dynamic fullNames;

  ///
  late int sort;

  ///
  late String icon;

  ///
  late List<TagTreeSubsSubsIcons> icons;

  ///
  late int needAudited;

  ///
  late int isDefault;

  ///
  // late dynamic template;

  ///
  late int income;

  ///
  late int outcome;

  ///
  // late dynamic subs;

  ///
  late int level;
}

///ICON
class TagTreeSubsSubsIcons with JsonConvert<TagTreeSubsSubsIcons> {
  ///
  late String id;

  ///
  late String taskTagId;

  ///
  late String url;

  ///
  late String type;
}
