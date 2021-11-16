import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

///个人企业功能
class UserMerchantFunctionEntity with JsonConvert<UserMerchantFunctionEntity> {
	int? canUpdate;
	String? code;
	String? role;
	String? headimg;
	int? official;
	bool? merchantData;
	int? userId;
	String? tagCodeBig;
	bool? merchantUser;
	bool? upgradeAble;
	List<PermissionsListItem>? permissions;
	String? name;
	String? shortName;
	String? merchantType;
	int? status;
}

/// 权限列表
class PermissionsListItem
		with JsonConvert<PermissionsListItem> {
	///
	int? status;
	///
	String? permissionStr;
	///
	String? merchantCode;
	///
	String? permission;
	///
	int? authcIndex;
}