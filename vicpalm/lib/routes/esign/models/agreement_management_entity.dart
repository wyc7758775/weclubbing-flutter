import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// 按类型归类的协议列表
class AgreementManagementEntity with JsonConvert<AgreementManagementEntity> {
  /// 已签约协议列表
  List<AgreementListItem>? signList;
  /// 区县代理协议列表
  List<AgreementListItem>? regionAgentList;
  /// 推广协议列表
  List<AgreementListItem>? promoteList;
  /// 入驻协议列表
  List<AgreementListItem>? checkinList;
}

/// 协议列表
class AgreementListItem
    with JsonConvert<AgreementListItem> {
  /// 协议列表
  int? id;
  /// 文件名
  String? fileName;
  ///
  String? fileId;
  /// 协议状态
  int? signStatus;
  /// 签约起始实际
  String? signDate;
  ///
  String? dueDate;
  ///
  String? logoUrl;
  /// 协议操作字符串
  String? tip;
  ///
  int? amount;
  ///
  String? flowId;
  ///
  String? fileUrl;
  /// 协议类型
  String? type;
  ///
  String? templateId;
  ///
  String? contractUrl;
  /// 已选择的协议，对应allowSignIde（0：未选择，1：个人，2：企业）
  int? signIde;
  /// 0：可选择个人/企业，1：只能个人，2：只能企业
  int? allowSignIde;
  ///
  int? promoterStatus;
  /// 邀请码
  String? inviteCode;
  /// 审核原因
  String? auditMemo;
  ///
  String? provinceName;
  ///
  String? cityName;
  ///
  String? countyName;
  ///
  String? countyCode;
}
