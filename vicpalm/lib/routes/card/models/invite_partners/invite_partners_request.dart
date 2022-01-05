/// create by 韦斌 on 2021/12/2 17:39
/// 说明: 邀请海报
class InvitePartnersRequest {
  /// 商家名字, 邀请共享合伙人必填
  String? title;

  /// 商家背景图, 邀请共享合伙人必填
  String? image;

  /// 商家code
  String? merchantCode;

  /// 职位
  int? role;

  ///
  int? isShowRolesStatus;

  /// 构造函数
  InvitePartnersRequest({
    this.title,
    this.image,
    this.merchantCode,
    this.isShowRolesStatus,
    this.role,
  })  : assert(role != null),
        assert(merchantCode != null && merchantCode.isNotEmpty);
}
