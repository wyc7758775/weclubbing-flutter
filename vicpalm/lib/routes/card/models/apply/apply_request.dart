/// create by 韦斌 on 2021/11/23 10:31
/// 说明: 申请名片请求类
class ApplyRequest {
  /// 商家code
  String merchantCode;

  /// 名字
  String? nickname;

  /// 职位
  String? role;

  /// 电话
  String? phone;

  /// 公司
  String company;

  /// 头像
  String? headimg;

  /// 微信
  String? wx;

  /// 地址
  String? address;

  /// 是否是管理
  bool? isManage;

  ///  是否需要审核
  bool? bNeedAudit;

  String? parentUserId;

  /// 是否需要商家审核
  /// 不知道是什么,抄的
  /// 构造函数
  ApplyRequest({
    required this.merchantCode,
    required this.company,
    this.nickname,
    this.role,
    this.phone,
    this.headimg,
    this.wx,
    this.address,
    this.isManage,
    this.bNeedAudit,
    this.parentUserId,
  });
}
