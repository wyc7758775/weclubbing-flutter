import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// create by 韦斌 on 2021/10/20 23:18
/// 说明: 入驻支付请求类
///
/// * [stepType] 类型: String, 必填, 支付方式(stepOnlineMore在线多次支付/stepOnlineOnce在线一次支付/stepDeposit定金支付，先线上在线下/stepOfflineOnce线下一次支付)
/// * [merchantType] 类型: String, 必填, 企业类型(merchant/channel/ultimate)资费列表取
/// * [checkInType] 类型: String, 必填, 入驻类型(month/quarter/year)
/// * [frpCode] 类型: String, 必填, frpCode
/// * [openId] 类型: String, 必填, 用户openid
/// * [appId] 类型: String, 必填, 小程序appId
/// * [lng] 类型: double, 必填, 企业城市lng
/// * [lat] 类型: double, 必填, 企业城市lat
/// * [name] 类型: String, 必填, 企业名称
/// * [shortName] 类型: String, 必填, 企业简称
/// * [phone] 类型: String, 必填, 电话
/// * [addr] 类型: String, 必填, 地址
/// * [headimg] 类型: String, 必填, 头像
/// * [albumBg] 类型: String, 必填, 宣传图
/// * [clerkHeadimg] 类型: String, 必填, 名片头像
/// * [clerkPhone] 类型: String, 必填, 名片号码
///
/// * [tagCode] 类型: String, 选填, 行业编码(二选一)
/// * [tagList] 类型: String, 选填, 行业编码(二选一)
/// * [bgUrls] 类型: String, 选填, 背景图片
/// * [openingTime] 类型: String, 选填, 营业时间
/// * [intro] 类型: String, 选填, 简介
/// * [ticketCode] 类型: String, 选填, 优惠券编码
/// * [promoterCode] 类型: String, 选填, 邀请码
/// * [docs] 类型: String, 选填, 申请文档
/// * [channel] 类型: String, 选填, 支付渠道
/// * [clerkFormId] 类型: String, 选填, 拍名片id
/// * [clerkWx] 类型: String, 选填, 名片微信
/// * [clerkName] 类型: String, 选填, 名片微信
/// * [clerkWx] 类型: String, 选填, 名片名称
/// * [clerkPosition] 类型: String, 选填, 名片职位
/// * [bankCard] 类型: String, 选填, 银行卡号（通联快捷支付必传）
/// * [services] 类型: String, 选填, 增值服务列表[{"code":"merchant.public.flow","ticketCode":""}]
class CheckInRequest with JsonConvert<CheckInRequest> {
  /// 支付方式(stepOnlineMore在线多次支付/stepOnlineOnce在线一次支付/stepDeposit定金支付，先线上在线下/stepOfflineOnce线下一次支付)
  String? stepType;

  /// 企业类型(merchant/channel/ultimate)资费列表取
  String? merchantType;

  /// 入驻类型(month/quarter/year)
  String? checkInType;

  /// frpCode
  String? frpCode;

  /// 用户openid
  String? openId;

  /// 小程序appId
  String? appId;

  /// 企业城市lng
  double? lng;

  /// 企业城市lat
  double? lat;

  /// 企业名称
  String? name;

  /// 企业简称
  String? shortName;

  /// 电话
  String? phone;

  /// 地址
  String? addr;

  /// 头像
  String? headimg;

  /// 宣传图
  String? albumBg;

  /// 名片头像
  String? clerkHeadimg;

  /// 名片号码
  String? clerkPhone;

  /// 行业编码(二选一)
  String? tagCode;

  /// 行业编码(二选一)
  String? tagList;

  /// 背景图片
  String? bgUrls;

  /// 营业时间
  String? openingTime;

  /// 简介
  String? intro;

  /// 优惠券编码
  String? ticketCode;

  /// 邀请码
  String? promoterCode;

  ///联系人
  String? incharge;

  ///联系人号码
  String? inchargePhone;

  /// 申请文档
  String? docs;

  /// 支付渠道
  String? channel;

  /// 拍名片id
  String? clerkFormId;

  /// 名片名称
  String? clerkWx;

  /// 名片微信
  String? clerkName;

  /// 名片职位
  String? clerkPosition;

  /// 银行卡号（通联快捷支付必传）
  String? bankCard;

  /// 增值服务列表[{"code":"merchant.public.flow","ticketCode":""}]
  String? services;

  ///是否需要营业执照
  int? nature;

  /// 构造函数
  CheckInRequest({
    this.stepType,
    this.merchantType,
    this.checkInType,
    this.frpCode,
    this.openId,
    this.appId,
    this.lng,
    this.lat,
    this.name,
    this.shortName,
    this.phone,
    this.addr,
    this.headimg,
    this.albumBg,
    this.clerkHeadimg,
    this.clerkPhone,
    this.tagCode,
    this.tagList,
    this.bgUrls,
    this.openingTime,
    this.intro,
    this.ticketCode,
    this.promoterCode,
    this.docs,
    this.channel,
    this.clerkFormId,
    this.clerkWx,
    this.clerkName,
    this.clerkPosition,
    this.bankCard,
    this.services,
    this.nature,
    this.incharge,
    this.inchargePhone,
  })  : assert(stepType != null && stepType.isNotEmpty),
        assert(merchantType != null && merchantType.isNotEmpty),
        assert(checkInType != null && checkInType.isNotEmpty),
        assert(lng != null),
        assert(lat != null),
        assert(name != null && name.isNotEmpty),
        assert(shortName != null && shortName.isNotEmpty),
        assert(phone != null && phone.isNotEmpty),
        assert(addr != null && addr.isNotEmpty),
        assert(headimg != null && headimg.isNotEmpty),
        assert(albumBg != null && albumBg.isNotEmpty),
        assert(clerkHeadimg != null && clerkHeadimg.isNotEmpty),
        assert(clerkPhone != null && clerkPhone.isNotEmpty);
}
