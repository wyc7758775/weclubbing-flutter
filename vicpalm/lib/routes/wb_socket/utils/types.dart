/// 客户端状态
enum WBSocketStatus {
  /// 无
  none,

  /// 连接中
  connecting,

  /// 已连接
  connected,

  /// 未登录
  notSign,

  /// 登录中
  signIn,

  /// 已登录
  signed,
}

/// 客户端推送类型
enum WBSocketPushType {
  /// 给用户，3
  toUser,

  /// 给群组，无响应，1
  toGroupNoneResponse,

  /// 设置群组，2
  setGroup,

  /// 给群组，有响应，4
  toGroupNeedResponse,

  /// 回复服务端已收到，有响应，16
  reply,
}

/// 客户端推送消息类型
class WBSocketMsgPushType {
  /// 加入直播直播间
  /// typeCode
  static const liveJoinGroup = 'liveJoinGroup';

  /// 直播商品消息类型
  /// typeCode
  static const liveProduct = 'merchandise';

  /// 直播资料文件消息类型
  /// typeCode
  static const liveFile = 'file';

  /// 直播红包消息类型
  /// typeCode
  static const liveGift = 'gift';
}

/// 客户端/服务端推送消息监听类型
class WBSocketMsgListenType {
  /// 加入直播直播间
  /// typeCode
  static const liveJoinGroup = 'liveJoinGroup';

  /// 直播商品消息类型
  /// typeCode
  static const liveProduct = 'merchandise';

  /// 直播资料文件消息类型
  /// typeCode
  static const liveFile = 'file';

  /// 直播红包消息类型
  /// typeCode
  static const liveGift = 'gift';

  /// 直播商品价格改变消息类型
  /// typeCode
  static const liveProductPriceChange = 'priceChange';

  /// 直播录播播放消息类型
  /// typeCode
  static const liveRecorded = 'recorded';

  /// 直播录制生成视频消息类型
  /// typeCode
  static const liveRecording = 'recording';

  /// 直播时长使用完消息类型
  /// typeCode
  static const liveTimeout = 'timeout';

  /// 推送消息类型
  /// type
  static const socketPush = 'socket.push';

  /// 订单消息类型
  /// type
  static const orderPay = 'pay';

  /// 订单完成消息类型
  /// type
  static const orderFinish = 'finish';

  /// 其它订单消息类型
  /// type
  static const orderType = 'msg.type.order';

  /// 消息类型
  /// type
  static const submitTrackingNum = 'submit_tracking_num';

  /// 名片申请消息类型
  /// type
  static const clerkApply = 'clerkApply';

  /// 名片申请通过消息类型
  /// type
  static const clerkApplyAgree = 'clerkApplyAgree';

  /// 名片申请拒绝消息类型
  /// type
  static const clerkApplyDisagree = 'clerkApplyDisagree';

  /// 新的收入消息类型
  /// type
  static const newIncome = 'type_income';

  /// 企业缴费成功消息类型
  /// type
  static const merchantPay = 'merchantPay';

  /// 入驻提交消息类型
  /// type
  static const merchantCheckIn = 'merchantCheckIn';

  /// 入驻申请提交消息类型
  /// type
  static const merchantCheckInApply = 'merchantCheckInApply';

  /// 入驻缴费确认消息类型
  /// type
  static const merchantCheckInApplyOffline = 'merchantCheckInApplyOffline';

  /// 入驻成功消息类型
  /// type
  static const merchantCheckInAgree = 'merchantCheckInAgree';

  /// 入驻失败消息类型
  /// type
  static const merchantCheckInDisagree = 'merchantCheckInDisagree';

  /// 企业资质审核通过消息类型
  /// type
  static const merchantDocsAuditAgree = 'merchantDocsAuditAgree';

  /// 企业资质审核拒绝消息类型
  /// type
  static const merchantDocsAuditDisagree = 'merchantDocsAuditDisagree';

  /// 企业升级成功消息类型
  /// type
  static const merchantPayUpgrade = 'merchantPayUpgrade';

  /// 企业注销消息类型
  /// type
  static const merchantCheckOut = 'merchantCheckOut';

  /// 企业上架消息类型
  /// type
  static const merchantHidden0 = 'merchantHidden0';

  /// 企业下架消息类型
  /// type
  static const merchantHidden1 = 'merchantHidden1';

  /// 企业入驻审核通过消息类型
  /// type
  static const merchantAgree = 'merchantAgree';

  /// 企业入驻审核拒绝消息类型
  /// type
  static const merchantDisagree = 'merchantDisagree';

  /// 企业审核消息类型
  /// type
  static const merchantAudit = 'merchantAudit';

  /// 企业资质审核消息类型
  /// type
  static const merchantDocsAudit = 'merchantDocsAudit';

  /// 企业提示消息类型
  /// type
  static const merchantTips = 'merchantTips';

  /// 推广提示消息类型
  /// type
  static const promoterTips = 'promoterTips';

  /// 推广员申请通过消息类型
  /// type
  static const promoterAgree = 'promoterAgree';

  /// 推广员申请拒绝消息类型
  /// type
  static const promoterDisagree = 'promoterDisagree';

  /// 个人代理申请通过消息类型
  /// type
  static const partnerAgree = 'partnerAgree';

  /// 个人代理申请拒绝消息类型
  /// type
  static const partnerDisagree = 'partnerDisagree';

  /// 个人代理取消消息类型
  /// type
  static const partnerCancel = 'partnerCancel';

  /// 新的货源代理申请消息类型
  /// type
  static const newProductAgent = 'newProductAgent';

  /// 代理货源审核通过消息类型
  /// type
  static const productAgentAccepted = 'productAgentAccepted';

  /// 货源代理取消消息类型
  /// type
  static const productAgentRejectedAll = 'productAgentRejectedAll';

  /// 一键通过货源代理申请消息类型
  /// type
  static const productAgentAcceptedAll = 'productAgentAcceptedAll';

  /// 消息类型
  /// 企业有新品商家，赶紧去观摩
  /// type
  static const newEvent = 'newEvent';

  /// 消息类型
  /// 您代理的企业有新上架的货源，赶紧去观摩
  /// type
  static const newProduct = 'newProduct';

  /// 消息类型
  /// 代理货源已下架
  /// type
  static const closeProduct = 'closeProduct';

  /// 消息类型
  /// 代理货源信息修改
  /// type
  static const updateProductInfo = 'updateProductInfo';

  /// 消息类型
  /// 红点
  /// type
  static const msgTips = 'msgTips';

  /// 消息类型
  /// params.pushType && params.pushType == 'refuse' ? '直播封面图审核未通过，直播封面改为企业头像。' : '直播间封面审核已通过'
  /// type
  static const bgAudit = 'bgAudit';
}
