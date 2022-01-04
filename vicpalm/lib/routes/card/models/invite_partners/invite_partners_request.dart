/// create by 韦斌 on 2021/12/2 17:39
/// 说明: 邀请海报
class InvitePartnersRequest {
  /// 标题
  String? title;

  /// 背景图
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
  });
}
