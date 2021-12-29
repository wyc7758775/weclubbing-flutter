///学习园地
class ShareLearnEntity {
  ///外部把必传的传进来就行
  ShareLearnEntity({
    this.pageId,
    this.type,
    this.userId,
  })  : assert(pageId != null && pageId.isNotEmpty),
        assert(type != null && type.isNotEmpty),
        assert(userId != null && userId.isNotEmpty);

  ///对象转实体Map
  Map<String, dynamic> toMap() {
    final data = <String, dynamic>{};
    data['pageId'] = pageId;
    data['id'] = id;
    data['type'] = type;
    data['userId'] = userId;
    data['higherLevelCode'] = higherLevelCode;
    data['clerk_code'] = clerk_code;
    data['shareType'] = shareType;
    data['key'] = key;
    data['batchShare'] = batchShare;
    data['wxMinId'] = wxMinId;
    data['wxRouter'] = wxRouter;
    return data;
  }

  ///页面id
  String? id;

  ///页面id
  String? pageId;

  ///分享人id
  String? userId;

  ///类型  type === 'learning_voice' || type === 'learning_href'
  String? type;

  ///可能h5在用，用户编码
  String? higherLevelCode;

  ///分享人编码，保留预防万一
  String? clerk_code;

  ///分享类型
  String? shareType;

  ///分享类型
  String? key;

  ///分享标记
  String? batchShare;

  ///H5是否中转小程序
  String? wxMinId;

  ///提供h5跳转小程序的路径
  String? wxRouter;
}
