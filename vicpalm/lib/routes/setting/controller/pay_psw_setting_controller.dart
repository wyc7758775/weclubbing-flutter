import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/pages/member_card_details_header.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/services/setting_service.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';


/// 控制器
class PayPswSettingController extends GetxController with SettingService {
  /// 构造
  PayPswSettingController();
final hasPin = false.obs;
  final hasPinTrue = false.obs;
  ///验证支付密码是否存在
  Future<ApiClientResult<dynamic>> personHasPinAction({

    required PublicCallback block,
  }) async {

    // final _toastCancel = DSToast.show(type: DSToastType.loading, text: "请稍等……");
    try {
      // if (index=="1"||index==1){
      //   subbranchList.clear();
      // }


      final result = await personHasPinService();
      print("支付密码" + result.toJson().toString());
      ApiClientResult<dynamic> model = result;
      final dynamic entity = model.data!;

      // await _toastCancel();
      ApiClientResult dic = result as ApiClientResult;
      // DSToast.show(text:  dic.message as String);
      final bool isOk = dic.data as bool;
      if (isOk){
        hasPin(true);
        // block("");
      }else{
hasPin(false);
      }

      return result;
    } catch (error, stackTrace) {
      // await _toastCancel();
      Logger().debug(
        '验证',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<dynamic>();
  }


  ///验证旧支付密码是否正确
  Future<ApiClientResult<dynamic>> personPinRightAction({
    required String pin,
    required PublicCallback block,
  }) async {

    // final _toastCancel = DSToast.show(type: DSToastType.loading, text: "请稍等……");
    try {
      // if (index=="1"||index==1){
      //   subbranchList.clear();
      // }


      final result = await personPinRightService(pin: pin);
      print("支付密码" + result.toJson().toString());
      ApiClientResult<dynamic> model = result;
      final dynamic entity = model.data!;

      // await _toastCancel();
      ApiClientResult dic = result as ApiClientResult;
      DSToast.show(text:  dic.message as String);
      final bool isOk = dic.data as bool;
      if (isOk){
        hasPinTrue(true);
        block(true);
        // block("");
      }else{
        hasPinTrue(false);
        block(false);
      }

      return result;
    } catch (error, stackTrace) {
      // await _toastCancel();
      Logger().debug(
        '验证',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<dynamic>();
  }



  Future<ApiClientResult<dynamic>> reSetPayPswWithOldPswAction({
    // String captcha="",
    required String oldPin,
    required String newPin,
    required PublicCallback block
  }) async {
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '请稍后……');
    Timer(Duration(seconds: 2), ()  {
      print("2秒后执行");
      _toastCancel();
    });
    try {
      ApiClientResult result = await reSetPayPswWithOldPswService3(oldPin: oldPin,newPin: newPin );
      print("重置支付密码" + result.toJson().toString());
      _toastCancel();
      if (result.result == true){
        block(result.result);
      }else{

      }
      DSToast.show(text:  result.message as String);
    } catch (e) {
      _toastCancel();
      e.printError();
    }
    return ApiClientResult<dynamic>();
  }


}