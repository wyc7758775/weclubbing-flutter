import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/apply_api.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/apply/get_merchant_info_entity.dart';

/// create by 韦斌 on 2021/11/22 17:10
/// 说明: 申请名片数据层
mixin ApplyService {
  /// 获取企业名片申请状态
  ///
  /// * 参数
  ///
  /// * [merchantCode] 类型: [String], 必填, 商家code
  ///
  /// * [showLoading] 类型: [bool], 选填, 是否显示loading
  ///
  Future<int?> getClerkApplyState({
    required String merchantCode,
    bool? showLoading = false,
  }) async {
    try {
      final _result = await ApiClient().getResult<int>(
        path: ApplyApi.getClerkApplyStateUrl,
        showLoading: showLoading ?? false,
        query: <String, dynamic>{
          "merchantCode": merchantCode,
        },
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getClerkApplyState',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 商家信息
  ///
  /// * 参数
  ///
  /// * [merchantCode] 类型: String, 选填, 商家code
  ///
  /// * [showLoading] 类型: String, 选填, 是否显示loading
  ///
  Future<MerchantInfoData?> getMerchantInfo({
    String? merchantCode,
    bool? showLoading = false,
  }) async {
    try {
      final _result = await ApiClient().getResult<MerchantInfoData>(
        path: ApplyApi.getMerchantInfoUrl,
        showLoading: showLoading ?? false,
        query: <String, dynamic>{
          "merchantCode": merchantCode,
        },
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'getMerchantInfo',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }

  /// 申请企业名片
  ///
  /// * 参数
  ///
  /// * [merchantCode] 类型: [String], 必填, 商家编码
  /// * [name] 类型: [String], 必填, 姓名
  /// * [phone] 类型: [String], 选填, 电话
  /// * [email] 类型: [String], 选填, 邮箱
  /// * [addr] 类型: [String], 选填, 地址
  /// * [sex] 类型: [String], 选填, 性别
  /// * [headimg] 类型: [String], 选填, 头像
  /// * [position] 类型: [String], 选填, 职位
  /// * [company] 类型: [String], 选填, 公司
  /// * [qq] 类型: [String], 选填, QQ
  /// * [wx] 类型: [String], 选填, 微信
  /// * [inviteStatus] 类型: [int], 选填, 是否邀请
  /// * [role] 类型: [String], 选填, 名片角色
  /// * [parentUserId] 类型: [String], 选填, 上级userId
  /// * [clerkCityId] 类型: [String], 选填, 名片城市id
  /// * [status] 类型: [int], 选填, 状态
  /// * [userId] 类型: [String], 选填, 测试专用用户id
  /// * [videoUrl] 类型: [String], 选填, 视频地址url
  /// * [voiceUrl] 类型: [String], 选填, 音频url
  /// * [albumUrl] 类型: [String], 选填, 相册url
  /// * [signature	] 类型: [String], 选填, 个性签名
  /// * [styleId] 类型: [String], 选填, 模板id
  /// * [styleType] 类型: [String], 选填, 模板值
  /// * [pendantUrl] 类型: [String], 选填, 挂件url
  /// * [bgskinUrl] 类型: [String], 选填, 主题大背景url
  /// * [clerkskinUrl] 类型: [String], 选填, 名片背景url
  /// * [industryType] 类型: [String], 选填, 行业包类别，商协会business_association
  /// * [industryJson] 类型: [String], 选填, 行业扩展信息，json对象
  ///
  /// * [loading] 类型: bool, 选填, 是否显示loading
  ///
  Future<int?> applyMerchantClerk({
    required String merchantCode,
    required String name,
    String? phone,
    String? email,
    String? addr,
    String? sex,
    String? headimg,
    String? position,
    String? company,
    String? qq,
    String? wx,
    int? inviteStatus,
    String? role,
    String? parentUserId,
    String? clerkCityId,
    int? status,
    String? userId,
    String? videoUrl,
    String? voiceUrl,
    String? albumUrl,
    String? signature,
    String? styleId,
    String? styleType,
    String? pendantUrl,
    String? bgskinUrl,
    String? clerkskinUrl,
    String? industryType,
    String? industryJson,
    bool? loading,
  }) async {
    try {
      final _result = await ApiClient().postResult<int>(
        path: ApplyApi.applyMerchantClerkUrl,
        showErrorToast: true,
        showLoading: loading ?? false,
        query: <String, dynamic>{
          "merchantCode": merchantCode,
          "name": name,
          "phone": phone,
          "email": email,
          "addr": addr,
          "sex": sex,
          "headimg": headimg,
          "position": position,
          "company": company,
          "qq": qq,
          "wx": wx,
          "inviteStatus": inviteStatus,
          "role": role,
          "parentUserId": parentUserId,
          "clerkCityId": clerkCityId,
          "status": status,
          "userId": userId,
          "videoUrl": videoUrl,
          "voiceUrl": voiceUrl,
          "albumUrl": albumUrl,
          "signature": signature,
          "styleId": styleId,
          "styleType": styleType,
          "pendantUrl": pendantUrl,
          "bgskinUrl": bgskinUrl,
          "clerkskinUrl": clerkskinUrl,
          "industryType": industryType,
          "industryJson": industryJson,
        },
      );

      if (_result.isDataValid) {
        return _result.data!;
      }
    } catch (error, stackTrace) {
      Logger().debug(
        'applyMerchantClerk',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return null;
  }
}
