import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

/// 苹果认证
@GetXRouteGetPage(
  name: SettingPageKeys.settingAuthenticationApple,
  binding: SettingAuthenticationCenterBinding,
)
class SettingAuthenticationApplePage extends GetView<void> {
  /// 构造
  const SettingAuthenticationApplePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color_bg,
      appBar: const DSNavBar(titleText: '苹果认证'),
      body: Column(
        children: [],
      ),
    );
  }
}
