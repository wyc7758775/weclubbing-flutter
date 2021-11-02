import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/im/bindings/chat_setting_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_setting_controller.dart';

export 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/im/bindings/chat_setting_binding.dart';

@GetXRouteGetPage(name: IMPageKeys.imAddMember, binding: IMChatSettingBinding)

/// 主页聊天标签页
class IMChatAddMemberList extends GetView<IMChatSettingController> {
  ///
  const IMChatAddMemberList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
        titleText: '添加成员',
        showLeading: false,
      ),
      body: _getContent(context),
    );
  }

  Widget _getContent(BuildContext context) {
    return Container(
      width: 375,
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
