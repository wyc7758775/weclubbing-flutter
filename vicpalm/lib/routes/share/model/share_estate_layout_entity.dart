///房地产
class ShareEstateLayoutEntity {
  ///外部把必传的传进来就行
  ShareEstateLayoutEntity({
    this.id,
    this.eventCode,
    this.merchantCode,
    this.userId,
  })  : assert(id != null && id.isNotEmpty),
        assert(eventCode != null && eventCode.isNotEmpty),
        assert(merchantCode != null && merchantCode.isNotEmpty),
        assert(userId != null && userId.isNotEmpty);

  ///对象转实体Map
  Map<String, dynamic> toMap() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['eventCode'] = eventCode;
    data['merchantCode'] = merchantCode;
    data['userId'] = userId;
    data['higherLevelCode'] = higherLevelCode;
    data['clerk_code'] = clerk_code;
    data['clerkCode'] = clerkCode;
    data['shareType'] = shareType;
    data['key'] = key;
    data['batchShare'] = batchShare;
    data['wxMinId'] = wxMinId;
    data['wxRouter'] = wxRouter;
    return data;
  }

  ///id
  String? id;

  ///
  String? eventCode;

  ///企业code
  String? merchantCode;

  ///分享人id
  String? userId;

  ///可能h5在用，用户编码
  String? higherLevelCode;

  ///分享人编码，保留预防万一
  String? clerk_code;

  ///
  String? clerkCode;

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
