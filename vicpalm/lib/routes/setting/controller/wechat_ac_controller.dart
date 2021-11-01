import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/pages/member_card_details_header.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/services/setting_service.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/services/sign_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:flutter/material.dart';

import 'package:fluwx/fluwx.dart' as fluwx;
import 'package:path/path.dart';
import 'package:random_string/random_string.dart';

import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class WechatACController extends GetxController with SettingService {
  /// 构造
  WechatACController();
  // final vcBlock = (dynamic v) {};
  final binding = false.obs;
  /// app控制器
  final _appController = Get.find<AppController>();

  /// app控制器
  final _signController = Get.find<SignController>();

  /// app控制器
  final _userController = Get.find<UserController>();

  /// app控制器
  final _login = Get.find<SignController>();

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
      if (res is fluwx.WeChatAuthResponse &&
          res.state == _sendWeChatAuthState) {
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

  Future<void> action({required PublicCallback block}) async {
    fluwx.isWeChatInstalled.then((installed) {
      if (installed) {
        fluwx
            .sendWeChatAuth(
                scope: "snsapi_userinfo", state: _sendWeChatAuthState)
            .then((data) {})
            .catchError((dynamic e) {});
      } else {
        DSToast.show(text: "请先安装微信");
      }
    });

    // 先判断是否安装了微信
    final _isWeChatInstalled = await fluwx.isWeChatInstalled;
    // 如果安装了就调用登录
    if (_isWeChatInstalled) {
      try {
        final _result = await fluwx.sendWeChatAuth(
          scope: 'snsapi_userinfo',
          state: _sendWeChatAuthState,
        );
        // 打开成功返回
        if (_result) {
          return;
        }
        // TODO 打开失败

      } catch (error, stackTrace) {
        Logger().debug(
          'signInWechat sendWeChatAuth',
          error: error,
          stackTrace: stackTrace,
        );
      }
      DSToast.show(text: '微信登录失败');
      return;
    } else {
      Logger().debug('wechat is not installed');
      // 提示未安装微信
    }

    // _login.isCheckAgreement=true;
    // _login.signInWechat();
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
      binding.value==true
          ?
          // 解绑
          await unBingdingAction(code: res.code!)
          :
          // 去绑定认证
          await bingdingAction(code: res.code.toString());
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
    String code = "",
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
      final bool isOk = result.result as bool;
      if (isOk) {
        // block("");
        binding(true);
      } else {

      }
      print("绑定" + _userController.userInfo.id.toString());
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
    String code = "",
    // required PublicCallback block,
  }) async {
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: "解除认证");
    try {
      // if (index=="1"||index==1){
      //   subbranchList.clear();
      // }

      final result = await wechatAcUnBindingActionService(
          code: code, appId: "wxb76f085893553aa2");
      print("解绑" + result.toJson().toString());
      // ApiClientResult<dynamic> model = result;
      // final dynamic entity = model.data!;
      DSToast.show(text: result.message);
      await _toastCancel();
      // ApiClientResult dic = result as ApiClientResult;
      // DSToast.show(text:  dic.message as String);
      final bool isOk = result.result as bool;
      if (isOk) {
        binding(false);
      } else {}
      print("绑定" + _userController.userInfo.id.toString());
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
