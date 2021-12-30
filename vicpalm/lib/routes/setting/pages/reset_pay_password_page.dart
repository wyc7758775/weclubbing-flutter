import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

/// 重置支付密码
@GetXRouteGetPage(
  name: SettingPageKeys.settingResetPayPassword,
  binding: SettingPasswordBinding,
)
class SettingResetPayPasswordPage extends GetView<dynamic> {
  /// 构造
  const SettingResetPayPasswordPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color_white,
      appBar: const DSNavBar(titleText: '支付设置'),
      body: Column(
        children: [],
      ),
    );
  }
}
