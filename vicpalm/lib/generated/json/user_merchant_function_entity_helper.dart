import 'package:com_weclubbing_vicpalm/routes/user/models/user_merchant_function_entity.dart';

userMerchantFunctionEntityFromJson(
    UserMerchantFunctionEntity data, Map<String, dynamic> json) {
  if (json['canUpdate'] != null) {
    data.canUpdate = json['canUpdate'] is String
        ? int.tryParse(json['canUpdate'])
        : json['canUpdate'].toInt();
  }
  if (json['code'] != null) {
    data.code = json['code'].toString();
  }
  if (json['role'] != null) {
    data.role = json['role'].toString();
  }
  if (json['headimg'] != null) {
    data.headimg = json['headimg'].toString();
  }
  if (json['official'] != null) {
    data.official = json['official'] is String
        ? int.tryParse(json['official'])
        : json['official'].toInt();
  }
  if (json['merchantData'] != null) {
    data.merchantData = json['merchantData'];
  }
  if (json['userId'] != null) {
    data.userId = json['userId'] is String
        ? int.tryParse(json['userId'])
        : json['userId'].toInt();
  }
  if (json['tagCodeBig'] != null) {
    data.tagCodeBig = json['tagCodeBig'].toString();
  }
  if (json['merchantUser'] != null) {
    data.merchantUser = json['merchantUser'];
  }
  if (json['upgradeAble'] != null) {
    data.upgradeAble = json['upgradeAble'];
  }
  if (json['permissions'] != null) {
    data.permissions = (json['permissions'] as List)
        .map((v) => PermissionsListItem().fromJson(v))
        .toList();
  }
  if (json['name'] != null) {
    data.name = json['name'].toString();
  }
  if (json['shortName'] != null) {
    data.shortName = json['shortName'].toString();
  }
  if (json['merchantType'] != null) {
    data.merchantType = json['merchantType'].toString();
  }
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  return data;
}

Map<String, dynamic> userMerchantFunctionEntityToJson(
    UserMerchantFunctionEntity entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['canUpdate'] = entity.canUpdate;
  data['code'] = entity.code;
  data['role'] = entity.role;
  data['headimg'] = entity.headimg;
  data['official'] = entity.official;
  data['merchantData'] = entity.merchantData;
  data['userId'] = entity.userId;
  data['tagCodeBig'] = entity.tagCodeBig;
  data['merchantUser'] = entity.merchantUser;
  data['upgradeAble'] = entity.upgradeAble;
  data['permissions'] = entity.permissions?.map((v) => v.toJson())?.toList();
  data['name'] = entity.name;
  data['shortName'] = entity.shortName;
  data['merchantType'] = entity.merchantType;
  data['status'] = entity.status;
  return data;
}

permissionsListItemFromJson(
    PermissionsListItem data, Map<String, dynamic> json) {
  if (json['status'] != null) {
    data.status = json['status'] is String
        ? int.tryParse(json['status'])
        : json['status'].toInt();
  }
  if (json['permissionStr'] != null) {
    data.permissionStr = json['permissionStr'].toString();
  }
  if (json['merchantCode'] != null) {
    data.merchantCode = json['merchantCode'].toString();
  }
  if (json['permission'] != null) {
    data.permission = json['permission'].toString();
  }
  if (json['authcIndex'] != null) {
    data.authcIndex = json['authcIndex'] is String
        ? int.tryParse(json['authcIndex'])
        : json['authcIndex'].toInt();
  }
  return data;
}

Map<String, dynamic> permissionsListItemToJson(PermissionsListItem entity) {
  final Map<String, dynamic> data = new Map<String, dynamic>();
  data['status'] = entity.status;
  data['permissionStr'] = entity.permissionStr;
  data['merchantCode'] = entity.merchantCode;
  data['permission'] = entity.permission;
  data['authcIndex'] = entity.authcIndex;
  return data;
}
