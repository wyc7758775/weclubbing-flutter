import 'package:json_annotation/json_annotation.dart';

part 'user_info_response_model.g.dart';

/// 用户详情请求结果
@JsonSerializable()
class UserInfoResponseModel {
  /// 是否成功
  bool? result;

  /// 是否成功代码
  String? resultCode;

  /// 提示消息
  String? message;

  /// 数据
  UserInfoModel? data;

  /// 初始化
  UserInfoResponseModel({
    this.result,
    this.resultCode,
    this.message,
    this.data,
  });

  /// 序列化
  factory UserInfoResponseModel.fromJson(Map<String, dynamic>? json) =>
      json != null
          ? _$UserInfoResponseModelFromJson(json)
          : UserInfoResponseModel();

  /// 序列化
  Map<String, dynamic> toJson() => _$UserInfoResponseModelToJson(this);
}

/// 用户详情请求数据
@JsonSerializable()
class UserInfoModel {
  /// 用户 id
  String? id;

  /// 创建时间
  num? createdTime;

  /// 修改时间
  num? modifiedTime;

  /// 状态
  num? status;

  /// 名称
  String? name;

  /// 性别
  String? sex;

  /// 手机号码
  String? phone;

  /// 头像
  String? headimg;

  /// 邮箱
  String? email;

  /// 生日
  num? birthday;

  /// 用户名称
  String? username;

  ///
  String? credentials;

  /// 创建人 id
  num? creatorId;

  ///
  String? sno;

  /// 用户昵称
  String? nickname;

  ///
  String? code;

  /// 城市 id
  num? cityId;

  /// 城市名称
  String? cityName;

  ///
  String? vip;

  ///
  String? creditD;

  ///
  String? creditS;

  ///
  String? lvD;

  ///
  String? lvS;

  ///
  num? ratio;

  ///
  num? sort;

  /// 邀请代码
  String? inviteCode;

  /// 描述
  String? intro;

  /// 位置名称
  String? locationName;

  /// 位置地址
  String? locationAddr;

  /// 位置
  num? lng;

  /// 位置
  num? lat;

  ///
  num? dis;

  ///
  List<CertListDataModel>? certList;

  ///
  String? bgUrl;

  ///
  List<String>? bgFileUrls;

  ///
  num? score;

  ///
  dynamic? commentTags;

  ///
  String? unionid;

  ///
  String? wxmlOpenId;

  ///
  String? appOpenId;

  ///
  String? jsapiOpenId;

  ///
  dynamic? merchantCode;

  ///
  dynamic? merchantTagCode;

  ///
  dynamic? merchantTagName;

  ///
  num? smsRemind;

  ///
  num? promoter;

  ///
  dynamic? promoterCode;

  ///
  num? merchantPermissions;

  ///
  num? offlinePayment;

  ///
  dynamic? stepInfo;

  ///
  dynamic? merchantType;

  ///
  num? merchantTypeStatus;

  ///
  dynamic? merchantTypeAudit;

  ///
  dynamic? mainStoreCode;

  ///
  num? merchant;

  ///
  num? ultimate;

  ///
  num? channel;

  ///
  String? principalId;

  ///
  String? mobile;

  ///
  String? nameWithNickname;

  ///
  String? nameWithPhone;

  ///
  String? nameWithNicknameWithPhone;

  ///
  String? principal;

  ///
  bool? enable;

  ///
  bool? disable;

  ///
  bool? locked;

  ///
  UserInfoModel({
    this.id,
    this.createdTime,
    this.modifiedTime,
    this.status,
    this.name,
    this.sex,
    this.phone,
    this.headimg,
    this.email,
    this.birthday,
    this.username,
    this.credentials,
    this.creatorId,
    this.sno,
    this.nickname,
    this.code,
    this.cityId,
    this.cityName,
    this.vip,
    this.creditD,
    this.creditS,
    this.lvD,
    this.lvS,
    this.ratio,
    this.sort,
    this.inviteCode,
    this.intro,
    this.locationName,
    this.locationAddr,
    this.lng,
    this.lat,
    this.dis,
    this.certList,
    this.bgUrl,
    this.bgFileUrls,
    this.score,
    this.commentTags,
    this.unionid,
    this.wxmlOpenId,
    this.appOpenId,
    this.jsapiOpenId,
    this.merchantCode,
    this.merchantTagCode,
    this.merchantTagName,
    this.smsRemind,
    this.promoter,
    this.promoterCode,
    this.merchantPermissions,
    this.offlinePayment,
    this.stepInfo,
    this.merchantType,
    this.merchantTypeStatus,
    this.merchantTypeAudit,
    this.mainStoreCode,
    this.merchant,
    this.ultimate,
    this.channel,
    this.principalId,
    this.mobile,
    this.nameWithNickname,
    this.nameWithPhone,
    this.nameWithNicknameWithPhone,
    this.principal,
    this.enable,
    this.disable,
    this.locked,
  });

  ///
  factory UserInfoModel.fromJson(Map<String, dynamic> json) =>
      json != null ? _$UserInfoModelFromJson(json) : UserInfoModel();

  ///
  Map<String, dynamic> toJson() => _$UserInfoModelToJson(this);
}

///
@JsonSerializable()
class CertListDataModel {
  ///
  String? id;

  ///
  num? createdTime;

  ///
  num? modifiedTime;

  ///
  num? status;

  ///
  String? userId;

  ///
  String? type;

  ///
  dynamic? name;

  ///
  dynamic? urls;

  ///
  String? url;

  ///
  dynamic? memo;

  ///
  dynamic? operatorId;

  ///
  dynamic? operatorTime;

  ///
  num? audit;

  ///
  dynamic? validST;

  ///
  dynamic? validET;

  ///
  dynamic? batchCode;

  ///
  dynamic? bankCardData;

  ///
  dynamic? corpName;

  ///
  dynamic? corpIdCard;

  ///
  dynamic? corpIdCardPic;

  ///
  dynamic? corpValidST;

  ///
  dynamic? corpValidET;

  ///
  CertListDataModel({
    this.id,
    this.createdTime,
    this.modifiedTime,
    this.status,
    this.userId,
    this.type,
    this.name,
    this.urls,
    this.url,
    this.memo,
    this.operatorId,
    this.operatorTime,
    this.audit,
    this.validST,
    this.validET,
    this.batchCode,
    this.bankCardData,
    this.corpName,
    this.corpIdCard,
    this.corpIdCardPic,
    this.corpValidST,
    this.corpValidET,
  });

  ///
  factory CertListDataModel.fromJson(Map<String, dynamic> json) =>
      _$CertListDataModelFromJson(json);

  ///
  Map<String, dynamic> toJson() => _$CertListDataModelToJson(this);
}
