/// 切换企业 当前选择企业的接口
class SwitchMerchantData {
  ///
  SwitchMerchantData(
      {this.checkInET = 0,
      this.canUpdate = 0,
      this.code = '',
      this.role = '0',
      this.headimg = '',
      this.clerkId = 0,
      this.official = 0,
      this.permission = 0,
      this.tagName = '',
      this.userId,
      this.tagCodeBig = '',
      this.checkInST,
      this.name = '*****',
      this.merchantType = '',
      this.status = 0});

  int? checkInET;
  int? canUpdate;
  String? code;
  String? role;
  String? headimg;
  int? clerkId;
  int? official;
  int? permission;
  String? tagName;
  int? userId;
  String? tagCodeBig;
  int? checkInST;
  String? name;
  String? merchantType;
  int? status;
}
