import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_details_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/models/personal_ac_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

part 'setting_repository.g.dart';

///请求
class SettingRepository extends _SettingApis {
  ///构造
  SettingRepository() : super(ApiClient());
}

///
@RestApi()
abstract class SettingApis {
  ///构造
  factory SettingApis(Dio dio) = _SettingApis;

  /// 设置用户昵称
  @POST("/remote/personal/setNickname")
  Future<ApiClientResult<dynamic>> setNicNameRepository(
      {
        ///用户nickname
        @Query("nickname")required String nickname,

      });


  /// 设置用户简介
  @POST("/remote/personal/intro")
  Future<ApiClientResult<dynamic>> setPersonalIntroRepository(
      {
        ///intro
        @Query("intro")required String intro,

      });


  /// 认证中心
  @GET("/remote/personal/cert/find")
  Future<ApiClientResult<PersonalAcEntity>> getPersonalCertFindRepository(
      {
        ///type类型(idCard:身份证、license:营业执照认证、phone:手机认证、apple:苹果认证)
        ///返回if(status === 2已认证)(status === 1审核中)(status === 0审核不通过)
        @Query("type")String? type,

      });



  /// 获取验证码校验
  @POST("/remote/captcha/client")
  Future<ApiClientResult<dynamic>> phoneCaptchaClientRepository(
      {
        ///秘钥（RSA加密16位字符串）
        @Query("key")required String key,
        ///key AES加密获取验证码url---------https://DOMAIN/weclubbing/remote/personal/cert/captcha/client
        /// DOMAIN = isDebug ? "test.vicpalm.com":"www.vicpalm.com"
        @Query("url")required String url,
      });


  /// 获取验证码
  @POST("/remote/personal/cert/captcha/client")
  Future<ApiClientResult> phoneCaptchaClientRepository2(
      {

        @Query("key")required String key,
        @Query("captcha")required String captcha,
        @Query("phone")required String phone,
      });



  /// 手机认证
  @POST("/remote/personal/cert/savePhone")
  Future<ApiClientResult> phoneAcActionRepository(
      {
        @Query("phone")required String phone,
        @Query("captcha	")required String captcha,

      });

  /// 实名认证
  @POST("/remote/personal/cert/saveIdCard")
  Future<ApiClientResult<PersonalAcEntity>> realNameAcActionRepository(
      {
        @Query("name")required String name,
        @Query("url")required String url,
        @Query("urls")required String urls,
        @Query("validST")required String validST,
        @Query("validET")String? validET,

      });


  /// 微信认证（绑定微信）
  @POST("/remote/personal/profile/login/binding/wechat")
  Future<ApiClientResult<PersonalAcEntity>> wechatAcActionRepository(
      {
        @Query("code")required String code,

      });


  /// 微信认证（解绑微信）
  @POST("/remote/personal/profile/login/unbinding/wechat")
  Future<ApiClientResult<PersonalAcEntity>> wechatAcUnBindingActionRepository(
      {
        @Query("code")required String code,

      });





}
