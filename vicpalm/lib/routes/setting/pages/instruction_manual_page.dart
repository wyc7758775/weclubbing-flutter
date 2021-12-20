import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/constants/protocol_urls.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/bindings/instruction_manual_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/setting/bindings/instruction_manual_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';

/// 使用手册
@GetXRouteGetPage(
  name: SettingPageKeys.settingInstructionManual,
  binding: InstructionManualBinding,
)
class SettingInstructionManualPage extends StatelessWidget {
  /// 构造
  const SettingInstructionManualPage({Key? key}) : super(key: key);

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
              arrowDirection: DSCellArrowDirection.right,
              onPress: ProtocolUrls.userProtocol.gotoSimpleWebView,
            ),
            DSCell(
              title: '关于我们',
              arrowDirection: DSCellArrowDirection.right,
              onPress: ProtocolUrls.aboutUsProtocol.gotoSimpleWebView,
            ),
            DSCell(
              title: '账户注销',
              arrowDirection: DSCellArrowDirection.right,
              onPress: () {
                Get.toNamed<dynamic>(
                    SettingPageKeys.settingDeleteAccountAction);
              },
            ),
          ],
        ),
      ),
    );
  }
}
