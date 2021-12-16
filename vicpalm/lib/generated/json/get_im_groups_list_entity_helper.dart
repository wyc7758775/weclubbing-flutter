import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_groups_list_entity.dart';

getImGroupsListEntityDataFromJson(
    GetImGroupsListEntityData data, Map<String, dynamic> json) {
  if (json['id'] != null) {
    data.id = json['id'].toString();
  }
  if (json['createdTime'] != null) {
    data.createdTime = json['createdTime'] is String
        ? int.tryParse(json['createdTime'])
        : json['createdTime'].toInt();
  }
  if (json['modifiedTime'] != null) {
    data.modifiedTime = json['modifiedTime'] is String
        ? int.tryParse(json['modifiedTime'])
        : json['modifiedTime'].toInt();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'];
  }
  if (json['owner'] != null) {
    data.owner = json['owner'].toString();
  }
  if (json['groupId'] != null) {
    data.groupId = json['groupId'].toString();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['description'] != null) {
    data.description = json['description'].toString();
  }
  if (json['membersonly'] != null) {
    data.membersonly = json['membersonly'];
  }
  if (json['allowinvites'] != null) {
    data.allowinvites = json['allowinvites'];
  }
  if (json['maxusers'] != null) {
    data.maxusers = json['maxusers'] is String
        ? int.tryParse(json['maxusers'])
        : json['maxusers'].toInt();
  }
  if (json['affiliationsCount'] != null) {
    data.affiliationsCount = json['affiliationsCount'] is String
        ? int.tryParse(json['affiliationsCount'])
        : json['affiliationsCount'].toInt();
  }
  if (json['member'] != null) {
    data.member = json['member'];
  }
  if (json['affiliations'] != null) {
    data.affiliations = json['affiliations'];
  }
  if (json['inviteNeedConfirm'] != null) {
    data.inviteNeedConfirm = json['inviteNeedConfirm'];
  }
  if (json['pbl'] != null) {
    data.pbl = json['pbl'];
  }
  if (json['created'] != null) {
    data.created = json['created'];
  }
  if (json['custom'] != null) {
    data.custom = json['custom'];
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['tags'] != null) {
    data.tags = json['tags'].toString();
  }
  if (json['type'] != null) {
    data.type = json['type'] is String
        ? int.tryParse(json['type'])
        : json['type'].toInt();
  }
  if (json['verify'] != null) {
    data.verify = json['verify'] is String
        ? int.tryParse(json['verify'])
        : json['verify'].toInt();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'];
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['mCode'] != null) {
    data.mCode = json['mCode'].toString();
  }
  if (json['mName'] != null) {
    data.mName = json['mName'].toString();
  }
  if (json['selected'] != null) {
    data.selected = json['selected'];
  }
  return data;
}

Map<String, dynamic> getImGroupsListEntityDataToJson(
    GetImGroupsListEntityData entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['id'] = entity.id;
  data['createdTime'] = entity.createdTime;
  data['modifiedTime'] = entity.modifiedTime;
  data['status'] = entity.status;
  data['code'] = entity.code;
  data['owner'] = entity.owner;
  data['groupId'] = entity.groupId;
  data['name'] = entity.name;
  data['description'] = entity.description;
  data['membersonly'] = entity.membersonly;
  data['allowinvites'] = entity.allowinvites;
  data['maxusers'] = entity.maxusers;
  data['affiliationsCount'] = entity.affiliationsCount;
  data['member'] = entity.member;
  data['affiliations'] = entity.affiliations;
  data['inviteNeedConfirm'] = entity.inviteNeedConfirm;
  data['pbl'] = entity.pbl;
  data['created'] = entity.created;
  data['custom'] = entity.custom;
  data['headimg'] = entity.headimg;
  data['tags'] = entity.tags;
  data['type'] = entity.type;
  data['verify'] = entity.verify;
  data['merchantType'] = entity.merchantType;
  data['merchantCode'] = entity.merchantCode;
  data['mCode'] = entity.mCode;
  data['mName'] = entity.mName;
  data['selected'] = entity.selected;
  return data;
}
