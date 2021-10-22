import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/goods_analysis_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/repositories/agent_details_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/career_partner_details_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/repositories/career_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/models/personal_ac_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/repositories/setting_repository.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/repositories/subbranch_repository.dart';

/// 数据层服务
mixin SettingService {
  final _settingRepository = SettingRepository();



  /// 设置昵称
  Future<ApiClientResult<dynamic>>setNicNameService({
    String nickname="",

  }) async {
    try {

      final _result = await _settingRepository.setNicNameRepository(nickname: nickname);
      if (_result.isDataValid) {
        return _result;
      }


    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<dynamic>();
  }


  /// 设置简介
  Future<ApiClientResult<dynamic>>setPersonalIntroService({
    String intro="",

  }) async {
    try {

      final _result = await _settingRepository.setPersonalIntroRepository(intro: intro);
      if (_result.isDataValid) {
        return _result;
      }


    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<dynamic>();
  }




  ///获取认证状态
  Future<ApiClientResult<PersonalAcEntity>>getPersonalCertFindService({
    String type="",

  }) async {
    try {

      final _result = await _settingRepository.getPersonalCertFindRepository(type: type);
      if (_result.isDataValid) {
        return _result;
      }


    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<PersonalAcEntity>();
  }


  // import 'package:flutter/foundation.dart';
  // if (kReleaseMode){ //
  // //release
  // }else {
  // //debug
  // }
  ///获取验证码校验
  Future<ApiClientResult<dynamic>>phoneCaptchaClientService({
    String key="",
    String url="",

  }) async {
    try {

      final _result = await _settingRepository.phoneCaptchaClientRepository(key: key,url: url);
      if (_result.isDataValid) {
        return _result;
      }


    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<dynamic>();
  }


  ///获取验证码
  Future<ApiClientResult>phoneCaptchaClientService2({
    String key="",
    String captcha="",
    String phone="",

  }) async {
    try {

      final _result = await _settingRepository.phoneCaptchaClientRepository2(key: key,captcha: captcha,phone: phone);
        return _result;


    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<dynamic>();
  }


  ///手机验证
  Future<ApiClientResult>phoneAcActionService({

    String captcha="",
    String phone="",

  }) async {
    try {

      final _result = await _settingRepository.phoneAcActionRepository(phone: phone,captcha: captcha);
      return _result;


    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<dynamic>();
  }


  ///实名认证
  Future<ApiClientResult<dynamic>>realNameAcService({
    String name="",
    String url="",
    String urls="",
    String validST="",
    String validET="",
  }) async {
    try {

      final _result = await _settingRepository.realNameAcActionRepository(name: name,url:url,urls:urls,validST:validST,validET:validET);
      if (_result.isDataValid) {
        return _result;
      }


    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<dynamic>();
  }


  ///绑定
  Future<ApiClientResult<dynamic>>wechatAcActionService({
    String code="",
  }) async {
    try {

      final _result = await _settingRepository.wechatAcActionRepository(code: code);
      if (_result.isDataValid) {
        return _result;
      }


    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<dynamic>();
  }

  ///解绑
  Future<ApiClientResult<dynamic>>wechatAcUnBindingActionService({
    String code="",
  }) async {
    try {

      final _result = await _settingRepository.wechatAcUnBindingActionRepository(code: code);
      if (_result.isDataValid) {
        return _result;
      }


    } catch (error, stackTrace) {
      Logger().debug(
        '',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return ApiClientResult<dynamic>();
  }



}
