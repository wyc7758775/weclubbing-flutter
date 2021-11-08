import 'package:com_weclubbing_vicpalm/routes/im/bindings/chat_setting_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_setting_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';

export 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/im/bindings/chat_setting_binding.dart';

@GetXRouteGetPage(
    name: IMPageKeys.iMChatMoreMember, binding: IMChatSettingBinding)

/// 主页聊天标签页
class IMChatMoreMemberPage extends GetView<IMChatSettingController> {
  ///
  const IMChatMoreMemberPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
        titleText: '群成员',
      ),
      body: _getContent(context),
    );
  }

  Widget _getContent(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: DSColors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: DSColors.black,
        ),
      ),
      child: Column(
        children: const [
          SizedBox(
            width: 60,
          ),
        ],
      ),
    );
  }
}
