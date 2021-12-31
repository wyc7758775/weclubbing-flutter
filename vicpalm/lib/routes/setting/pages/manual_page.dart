import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/constants/protocol_urls.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/setting_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

/// 使用手册
@GetXRouteGetPage(name: SettingPageKeys.settingInstructionManual)
class SettingManualPage extends StatelessWidget {
  /// 构造
  const SettingManualPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color_bg,
      appBar: const DSNavBar(titleText: '使用手册'),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: DSCellGroup(
          children: [
            DSCell(
              title: '使用协议',
              showArrow: true,
              onPress: ProtocolUrls.userProtocol.gotoSimpleWebView,
            ),
            DSCell(
              title: '关于我们',
              showArrow: true,
              onPress: ProtocolUrls.aboutUsProtocol.gotoSimpleWebView,
            ),
            DSCell(
              title: '账户注销',
              showArrow: true,
              onPress: () {
                Get.toNamed<void>(SettingPageKeys.settingDeleteAccountAction);
              },
            ),
          ],
        ),
      ),
    );
  }
}
