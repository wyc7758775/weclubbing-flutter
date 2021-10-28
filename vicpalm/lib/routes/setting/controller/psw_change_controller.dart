import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/pages/member_card_details_header.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/services/setting_service.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';


/// 控制器
class PswChangeController extends GetxController with SettingService {
  /// 构造
  PswChangeController();

  final passwordVisible = false.obs;



  Future<dynamic> loginPswChangeAction({
    String passwordo="",
    String password="",
    required PublicCallback block
}) async {
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '请稍后……');
    Timer(Duration(seconds: 2), ()  {
      print("2秒后执行");
      _toastCancel();
    });
    try {
      dynamic result = await loginPswChangeService(passwordo:passwordo,password: password );
      print("修改密码（旧密码）" + result.toJson().toString());
      _toastCancel();
      block("");
    } catch (e) {
      _toastCancel();
      e.printError();
    }
    return "addressList";
  }

}