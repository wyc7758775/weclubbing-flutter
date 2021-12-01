import 'package:com_weclubbing_vicpalm/generated/json/base/json_convert_content.dart';

/// create by 韦斌 on 2021/10/22 16:36
/// 说明: 365名片企业入驻
///
///
/// * [stepType] 类型: String, 必填, 支付方式(stepOnlineMore在线多次支付/stepOnlineOnce在线一次支付/stepDeposit定金支付，先线上在线下/stepOfflineOnce线下一次支付)
/// * [checkInType] 类型: String, 必填, 入驻类型(month/quarter/year)
/// * [frpCode] 类型: String, 必填, 支付方式编码
/// * [openId] 类型: String, 必填, 用户openid
/// * [appId] 类型: String, 必填, 小程序appId
/// * [lng] 类型: double, 必填, 企业城市lng
/// * [lat] 类型: double, 必填, 企业城市lat
/// * [name] 类型: String, 必填, 企业名称
/// * [phone] 类型: String, 必填, 电话
/// * [addr] 类型: String, 必填, 地址
/// * [headimg] 类型: String, 必填, 头像
/// * [clerkHeadimg] 类型: String, 必填, 名片头像
/// * [clerkPhone] 类型: String, 必填, 名片号码
///
/// * [clerkFormId] 类型: String, 选填, 拍名片id
/// * [clerkWx] 类型: String, 选填, 名片微信
/// * [clerkName] 类型: String, 选填, 名片名称
/// * [clerkPosition] 类型: String, 选填, 名片职位
/// * [tagCode] 类型: String, 选填, 优惠券编码(二选一)
/// * [ticketCode] 类型: String, 选填, 优惠券编码
/// * [promoterCode] 类型: String, 选填, 邀请码
/// * [channel] 类型: String, 选填, 支付渠道
/// * [bankCard] 类型: String, 选填, 银行卡号（通联快捷支付必传）
class CheckInClerk365Request with JsonConvert<CheckInClerk365Request> {
  /// 支付方式(stepOnlineMore在线多次支付/stepOnlineOnce在线一次支付/stepDeposit定金支付，先线上在线下/stepOfflineOnce线下一次支付)
  String? stepType;

  /// 入驻类型(month/quarter/year)
  String? checkInType;

  /// 支付方式编码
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

  /// 电话
  String? phone;

  /// 地址
  String? addr;

  /// 头像
  String? headimg;

  /// 名片头像
  String? clerkHeadimg;

  /// 名片号码
  String? clerkPhone;

  /// 拍名片id
  String? clerkFormId;

  /// 名片微信
  String? clerkWx;

  /// 名片名称
  String? clerkName;

  /// 名片职位
  String? clerkPosition;

  /// 优惠券编码(二选一)
  String? tagCode;

  /// 优惠券编码
  String? ticketCode;

  /// 邀请码
  String? promoterCode;

  /// 支付渠道
  String? channel;

  /// 银行卡号（通联快捷支付必传）
  String? bankCard;

  /// 增值服务列表[{"code":"merchant.public.flow","ticketCode":""}]
  String? services;

  ///行业
  String? tagList;

  ///企业类型
  String? merchantType;

  ///是否需要营业执照
  int? nature;

  /// 构造函数
  CheckInClerk365Request({
    this.stepType,
    this.checkInType,
    this.frpCode,
    this.openId,
    this.appId,
    this.lng,
    this.lat,
    this.name,
    this.phone,
    this.addr,
    this.headimg,
    this.clerkHeadimg,
    this.clerkPhone,
    this.clerkFormId,
    this.clerkWx,
    this.clerkName,
    this.clerkPosition,
    this.tagCode,
    this.ticketCode,
    this.promoterCode,
    this.channel,
    this.bankCard,
    this.nature,
    this.services,
    this.merchantType,
    this.tagList,
  })  : assert(stepType != null && stepType.isNotEmpty),
        assert(checkInType != null && checkInType.isNotEmpty),
        assert(lng != null),
        assert(lat != null),
        assert(name != null && name.isNotEmpty),
        assert(phone != null && phone.isNotEmpty),
        assert(addr != null && addr.isNotEmpty),
        assert(headimg != null && headimg.isNotEmpty),
        assert(clerkHeadimg != null && clerkHeadimg.isNotEmpty),
        assert(clerkPhone != null && clerkPhone.isNotEmpty);
}
