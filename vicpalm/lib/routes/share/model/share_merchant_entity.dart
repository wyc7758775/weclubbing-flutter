///分享普通企业实体
class ShareMerchantEntity {
  ///merchantCode和userId必传
  ShareMerchantEntity(
      this.shareCtx,
      this.merchantCode,
      this.userId,
      this.clerkCode,
      this.clerk_code,
      this.shareType,
      this.key,
      this.path,
      this.batchShare)
      : assert(merchantCode != null && merchantCode.isNotEmpty),
        assert(userId != null && userId.isNotEmpty);

  ///分享项目名称
  String? shareCtx;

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

  ///路径
  String? path;

  ///分享标记
  String? batchShare;

  ///写死类型，咱不知道
  String? homeTemplate;

  ///H5是否中转小程序
  String? wxMinId;

  ///提供h5跳转小程序的路径
  String? wxRouter;
}
