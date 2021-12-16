/// 名片详情icon显示
class CardIconShow {
  /// 是否显示电话按钮
  bool isPhone;

  /// 是否显示分享按钮
  bool isShare;

  /// 是否显示名片商城
  bool isMall;

  /// 是否显示编辑
  bool isEdit;

  /// 是否显示删除
  bool isDelete;

  /// 是否显示编辑按钮
  bool isEditBtn;

  /// 构造函数
  CardIconShow({
    this.isPhone = true,
    this.isShare = true,
    this.isMall = true,
    this.isEdit = true,
    this.isDelete = true,
    this.isEditBtn = true,
  });
}
