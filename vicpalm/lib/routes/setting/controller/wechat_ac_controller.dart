import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/pages/member_card_details_header.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/services/setting_service.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/services/sign_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:flutter/material.dart';

import 'package:fluwx/fluwx.dart' as fluwx;
import 'package:path/path.dart';
import 'package:random_string/random_string.dart';

import 'package:weclubbing_design/weclubbing_design.dart';



/// 控制器
class WechatACController extends GetxController with SignService ,SettingService,UserService{
  /// 构造
  WechatACController();
  /// app控制器
  final _appController = Get.find<AppController>();

  // PublicCallback vcBlock = (dynamic v){}.obs as PublicCallback;
  /// 微信登录验证字段
  String _sendWeChatAuthState = randomNumeric(6);
  /// 微信 open id
  String _wechatOpenId = '';

  /// 微信 union id
  String _wechatUnionId = '';
  /// 初始化
  Future<void> init() async {
    // 微信监听回调
    fluwx.weChatResponseEventHandler.listen((res) {
      if (res is fluwx.WeChatAuthResponse && res.state == _sendWeChatAuthState) {
        WechatEvent(res);
      }
    });
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  void action(){
    fluwx.isWeChatInstalled.then((installed) {
      if (installed) {
        fluwx
            .sendWeChatAuth(
            scope: "snsapi_userinfo", state: _sendWeChatAuthState)
            .then((data) {})
            .catchError((dynamic e) {});
      } else {
        DSToast.show(text:"请先安装微信");
      }
    });
  }

  /// 微信登录同意事件回调
  Future<void> WechatEvent(fluwx.WeChatAuthResponse res) async {
    if (!res.isSuccessful || res.code == null) {
      DSToast.show(text: res.errStr ?? '微信账号无效');
      return;
    }
    if (_appController.rsaEncryptedSalt16 == null) {
      DSToast.show(text: '获取加密信息失败');
      return;
    }
    final _toastCancel = DSToast.show(type: DSToastType.loading);
    try {
      // 获取微信openId
      final _result = await getWechatOpenIdService(code: res.code!);
      // 有效判断
      if (!_result.isValid) {
        await _toastCancel();
        DSToast.show(text: _result.result?.message ?? '获取微信账号失败');
        return;
      }
      await _toastCancel();
      _wechatOpenId = _result.result!.data!.openid!;
      _wechatUnionId = _result.result!.data!.unionid!;
      // await commitSignInWechat();


      (userInfo.unionid!=null&&userInfo.unionid!.length>0)?

      ///解绑
      unBingdingAction(code: res.code!)
          :
      ///去绑定认证
      bingdingAction(code: res.code.toString());

      return;
    } catch (error, stackTrace) {
      Logger().debug(
        'signInWechatEvent',
        error: error,
        stackTrace: stackTrace,
      );
    }
    await _toastCancel();
    DSToast.show(text: '微信登录失败');
  }


  ///绑定
    Future<ApiClientResult<dynamic>> bingdingAction({
      String code="",
      // required PublicCallback block,
    }) async {

      final _toastCancel = DSToast.show(type: DSToastType.loading, text: '认证中');
      try {
        // if (index=="1"||index==1){
        //   subbranchList.clear();
        // }


        final result = await wechatAcActionService(code: code);
        print("绑定" + result.toJson().toString());
        // ApiClientResult<dynamic> model = result;
        // final dynamic entity = model.data!;
        DSToast.show(text: result.message);
        await _toastCancel();
        // ApiClientResult dic = result as ApiClientResult;
        // DSToast.show(text:  dic.message as String);
        // final bool isOk = dic.result as bool;
        // if (isOk){
        //   // block("");
        // }else{
        //
        // }
        print("绑定" + userInfo.id.toString());
        return result;
      } catch (error, stackTrace) {
        await _toastCancel();
        Logger().debug(
          '绑定',
          error: error,
          stackTrace: stackTrace,
        );
      }

      return ApiClientResult<dynamic>();
    }




    ///解绑

    Future<ApiClientResult<dynamic>> unBingdingAction({
      String code="",
      // required PublicCallback block,
    }) async {

      final _toastCancel = DSToast.show(type: DSToastType.loading, text: "解除认证");
      try {
        // if (index=="1"||index==1){
        //   subbranchList.clear();
        // }


        final result = await wechatAcUnBindingActionService(code: code);
        print("解绑" + result.toJson().toString());
        // ApiClientResult<dynamic> model = result;
        // final dynamic entity = model.data!;
        DSToast.show(text: result.message);
        await _toastCancel();
        // ApiClientResult dic = result as ApiClientResult;
        // DSToast.show(text:  dic.message as String);
        // final bool isOk = dic.result as bool;
        // if (isOk){
        //   // block("");
        // }else{
        //
        // }
        print("绑定" + userInfo.id.toString());
        return result;
      } catch (error, stackTrace) {
        await _toastCancel();
        Logger().debug(
          '解绑',
          error: error,
          stackTrace: stackTrace,
        );
      }

      return ApiClientResult<dynamic>();
    }




  }