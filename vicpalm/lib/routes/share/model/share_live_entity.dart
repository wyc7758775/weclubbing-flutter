///直播间分享
class ShareLiveEntity {
  ///外部把必传的传进来就行
  ShareLiveEntity(
      {this.roomId,
      this.channelCode,
      this.merchantCode,
      this.userId,
      this.clerkCode})
      : assert(roomId != null && roomId.isNotEmpty),
        assert(channelCode != null && channelCode.isNotEmpty),
        assert(clerkCode != null && clerkCode.isNotEmpty),
        assert(merchantCode != null && merchantCode.isNotEmpty),
        assert(userId != null && userId.isNotEmpty);

  ///对象转实体Map
  Map<String, dynamic> toMap() {
    final data = <String, dynamic>{};
    data['roomId'] = roomId;
    data['channelCode'] = channelCode;
    data['merchantCode'] = merchantCode;
    data['userId'] = userId;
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

  ///直播间id
  String? roomId;

  ///渠道
  String? channelCode;

  ///企业code
  String? merchantCode;

  ///分享人id
  String? userId;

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
