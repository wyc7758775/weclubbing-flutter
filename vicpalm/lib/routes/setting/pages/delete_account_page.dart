import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

/// 注销账户
@GetXRouteGetPage(name: SettingPageKeys.settingDeleteAccount)
class SettingDeleteAccountPage extends GetView<void> {
  /// 构造
  const SettingDeleteAccountPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color_white,
      appBar: const DSNavBar(titleText: '账户注销'),
      body: Column(
        children: [],
      ),
    );
  }
}
