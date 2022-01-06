///邀请365入驻
class ShareSettle365Entity {
  ///外部把必传的传进来就行
  ShareSettle365Entity({
    this.promoterCode,
    this.userId,
    this.name,
    this.lat,
    this.lng,
    this.addr,
    this.clerkName,
    this.clerkHeadimg,
    this.clerkWx,
    this.clerkPosition,
    this.tagCode,
    this.tagName,
  })  : assert(promoterCode != null && promoterCode.isNotEmpty),
        assert(userId != null && userId.isNotEmpty);

  ///对象转实体Map
  Map<String, dynamic> toMap() {
    final data = <String, dynamic>{};
    data['promoterCode'] = promoterCode;
    data['userId'] = userId;
    data['name'] = name;
    data['lat'] = lat;
    data['lng'] = lng;
    data['addr'] = addr;
    data['clerkName'] = clerkName;
    data['clerkHeadimg'] = clerkHeadimg;
    data['clerkWx'] = clerkWx;
    data['clerkPosition'] = clerkPosition;
    data['tagCode'] = tagCode;
    data['tagName'] = tagName;
    data['clerkCode'] = clerkCode;
    data['higherLevelCode'] = higherLevelCode;
    data['clerk_code'] = clerk_code;
    data['shareType'] = shareType;
    data['key'] = key;
    data['batchShare'] = batchShare;
    data['wxMinId'] = wxMinId;
    data['wxRouter'] = wxRouter;
    return data;
  }

  ///邀请人推广码
  String? promoterCode;

  ///
  String? userId;

  ///入驻信息如果是详情就传
  ///企业名字
  String? name;

  ///定位
  String? lat;

  ///定位
  String? lng;

  ///地址
  String? addr;

  ///名片名字
  String? clerkName;

  ///头像
  String? clerkHeadimg;
  //String? clerkPhone ;   不传号码
  ///微信号
  String? clerkWx;

  ///职位
  String? clerkPosition;

  ///分类
  String? tagCode;

  ///分类
  String? tagName;

  ///分享人编码
  String? clerkCode;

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
