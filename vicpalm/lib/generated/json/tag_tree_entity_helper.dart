import 'package:com_weclubbing_vicpalm/routes/user/models/tag_tree_entity.dart';

tagTreeEntityFromJson(TagTreeEntity data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['icon'] != null) {
    data.icon = json['icon'].toString();
  }
  if (json['icons'] != null) {
    data.icons = (json['icons'] as List)
        .map((v) => TagTreeSubsSubsIcons().fromJson(v))
        .toList();
  }
  if (json['needAudited'] != null) {
    data.needAudited = json['needAudited'] is String
        ? int.tryParse(json['needAudited'])
        : json['needAudited'].toInt();
  }
  if (json['isDefault'] != null) {
    data.isDefault = json['isDefault'] is String
        ? int.tryParse(json['isDefault'])
        : json['isDefault'].toInt();
  }
  if (json['income'] != null) {
    data.income = json['income'] is String
        ? int.tryParse(json['income'])
        : json['income'].toInt();
  }
  if (json['outcome'] != null) {
    data.outcome = json['outcome'] is String
        ? int.tryParse(json['outcome'])
        : json['outcome'].toInt();
  }
  if (json['subs'] != null) {
    data.subs =
        (json['subs'] as List).map((v) => TagTreeSubs().fromJson(v)).toList();
  }
  if (json['level'] != null) {
    data.level = json['level'] is String
        ? int.tryParse(json['level'])
        : json['level'].toInt();
  }
  return data;
}

Map<String, dynamic> tagTreeEntityToJson(TagTreeEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['status'] = entity.status;
  data['name'] = entity.name;
  data['sort'] = entity.sort;
  data['icon'] = entity.icon;
  data['icons'] = entity.icons?.map((v) => v.toJson())?.toList();
  data['needAudited'] = entity.needAudited;
  data['isDefault'] = entity.isDefault;
  data['income'] = entity.income;
  data['outcome'] = entity.outcome;
  data['subs'] = entity.subs?.map((v) => v.toJson())?.toList();
  data['level'] = entity.level;
  return data;
}

tagTreeSubsFromJson(TagTreeSubs data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['icon'] != null) {
    data.icon = json['icon'].toString();
  }
  if (json['icons'] != null) {
    data.icons = (json['icons'] as List)
        .map((v) => TagTreeSubsIcons().fromJson(v))
        .toList();
  }
  if (json['needAudited'] != null) {
    data.needAudited = json['needAudited'] is String
        ? int.tryParse(json['needAudited'])
        : json['needAudited'].toInt();
  }
  if (json['isDefault'] != null) {
    data.isDefault = json['isDefault'] is String
        ? int.tryParse(json['isDefault'])
        : json['isDefault'].toInt();
  }
  if (json['income'] != null) {
    data.income = json['income'] is String
        ? int.tryParse(json['income'])
        : json['income'].toInt();
  }
  if (json['outcome'] != null) {
    data.outcome = json['outcome'] is String
        ? int.tryParse(json['outcome'])
        : json['outcome'].toInt();
  }
  if (json['subs'] != null) {
    data.subs = (json['subs'] as List)
        .map((v) => TagTreeSubsSubs().fromJson(v))
        .toList();
  }
  if (json['level'] != null) {
    data.level = json['level'] is String
        ? int.tryParse(json['level'])
        : json['level'].toInt();
  }
  return data;
}

Map<String, dynamic> tagTreeSubsToJson(TagTreeSubs entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['status'] = entity.status;
  data['name'] = entity.name;
  data['sort'] = entity.sort;
  data['icon'] = entity.icon;
  data['icons'] = entity.icons?.map((v) => v.toJson())?.toList();
  data['needAudited'] = entity.needAudited;
  data['isDefault'] = entity.isDefault;
  data['income'] = entity.income;
  data['outcome'] = entity.outcome;
  data['subs'] = entity.subs?.map((v) => v.toJson())?.toList();
  data['level'] = entity.level;
  return data;
}

tagTreeSubsIconsFromJson(TagTreeSubsIcons data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['taskTagId'] != null) {
    data.taskTagId = json['taskTagId'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  return data;
}

Map<String, dynamic> tagTreeSubsIconsToJson(TagTreeSubsIcons entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['taskTagId'] = entity.taskTagId;
  data['url'] = entity.url;
  data['type'] = entity.type;
  return data;
}

tagTreeSubsSubsFromJson(TagTreeSubsSubs data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['sort'] != null) {
    data.sort = json['sort'] is String
        ? int.tryParse(json['sort'])
        : json['sort'].toInt();
  }
  if (json['icon'] != null) {
    data.icon = json['icon'].toString();
  }
  if (json['icons'] != null) {
    data.icons = (json['icons'] as List)
        .map((v) => TagTreeSubsSubsIcons().fromJson(v))
        .toList();
  }
  if (json['needAudited'] != null) {
    data.needAudited = json['needAudited'] is String
        ? int.tryParse(json['needAudited'])
        : json['needAudited'].toInt();
  }
  if (json['isDefault'] != null) {
    data.isDefault = json['isDefault'] is String
        ? int.tryParse(json['isDefault'])
        : json['isDefault'].toInt();
  }
  if (json['income'] != null) {
    data.income = json['income'] is String
        ? int.tryParse(json['income'])
        : json['income'].toInt();
  }
  if (json['outcome'] != null) {
    data.outcome = json['outcome'] is String
        ? int.tryParse(json['outcome'])
        : json['outcome'].toInt();
  }
  if (json['level'] != null) {
    data.level = json['level'] is String
        ? int.tryParse(json['level'])
        : json['level'].toInt();
  }
  return data;
}

Map<String, dynamic> tagTreeSubsSubsToJson(TagTreeSubsSubs entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['code'] = entity.code;
  data['status'] = entity.status;
  data['name'] = entity.name;
  data['sort'] = entity.sort;
  data['icon'] = entity.icon;
  data['icons'] = entity.icons?.map((v) => v.toJson())?.toList();
  data['needAudited'] = entity.needAudited;
  data['isDefault'] = entity.isDefault;
  data['income'] = entity.income;
  data['outcome'] = entity.outcome;
  data['level'] = entity.level;
  return data;
}

tagTreeSubsSubsIconsFromJson(
    TagTreeSubsSubsIcons data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['taskTagId'] != null) {
    data.taskTagId = json['taskTagId'].toString();
  }
  if (json['url'] != null) {
    data.url = json['url'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'].toString();
  }
  return data;
}

Map<String, dynamic> tagTreeSubsSubsIconsToJson(TagTreeSubsSubsIcons entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['taskTagId'] = entity.taskTagId;
  data['url'] = entity.url;
  data['type'] = entity.type;
  return data;
}
