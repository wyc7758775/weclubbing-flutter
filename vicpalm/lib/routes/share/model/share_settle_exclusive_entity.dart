///邀请专属入驻
class ShareSettleExclusiveEntity {
  ///外部把必传的传进来就行
  ShareSettleExclusiveEntity({
    this.promoterCode,
    this.userId,
    this.merchantType = "pbc",
    this.company,
    this.lat,
    this.lng,
    this.addr,
    this.phone,
    this.userName,
    this.headimg,
    this.wechatCode,
    this.position,
    this.tagCode,
    this.tagName,
  })  : assert(promoterCode != null && promoterCode.isNotEmpty),
        assert(userId != null && userId.isNotEmpty);

  ///对象转实体Map
  Map<String, dynamic> toMap() {
    final data = <String, dynamic>{};
    data['promoterCode'] = promoterCode;
    data['userId'] = userId;
    data['company'] = company;
    data['lat'] = lat;
    data['lng'] = lng;
    data['addr'] = addr;
    data['phone'] = phone;
    data['userName'] = userName;
    data['headimg'] = headimg;
    data['wechatCode'] = wechatCode;
    data['position'] = position;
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
  String? company;

  ///
  String? merchantType;

  ///定位
  String? lat;

  ///定位
  String? lng;

  ///地址
  String? addr;

  ///名片名字
  String? userName;

  ///头像
  String? headimg;

  ///
  String? phone;

  ///微信号
  String? wechatCode;

  ///职位
  String? position;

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
