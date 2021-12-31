import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 扩展
extension SettingGetAuthenticationInfoDataStatusExtenSion on int {
  /// 状态文字
  String get statusString {
    switch (this) {
      case 0:
        return '认证不通过';
      case 1:
        return '认证审核中';
      case 2:
        return '已认证';
      default:
        return '未认证';
    }
  }

  /// 状态文字
  String get statusBoolString {
    if (this != 2) {
      return '未认证';
    }
    return '已认证';
  }
}

/// 扩展
extension SettingGetAuthenticationInfoDataExtenSion
    on SettingGetAuthenticationInfoData {
  /// 状态文字
  String get statusString {
    if (status == null) {
      return '未认证';
    }
    return status!.statusString;
  }

  /// 状态文字
  String get statusBoolString {
    if (status == null) {
      return '未认证';
    }
    return status!.statusBoolString;
  }
}

/// 认证信息
class SettingGetAuthenticationInfoData
    with JsonConvert<SettingGetAuthenticationInfoData> {
  ///
  String? id;

  ///
  int? createdTime;

  ///
  int? modifiedTime;

  ///
  int? status;

  ///
  String? userId;

  ///
  String? type;

  ///
  String? name;

  ///
  String? urls;

  ///
  String? url;

  ///
  String? operatorId;

  ///
  int? operatorTime;

  ///
  int? audit;

  ///
  int? validST;

  ///
  int? validET;

// dynamic? memo;
// dynamic? batchCode;
// dynamic? bankCardData;
// dynamic? corpName;
// dynamic? corpIdCard;
// dynamic? corpIdCardPic;
// dynamic? corpValidST;
// dynamic? corpValidET;
// dynamic? authorizationDate;
}
