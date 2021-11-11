import 'package:com_weclubbing_vicpalm/routes/im/bindings/chat_setting_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_setting_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:weclubbing_design/widgets/list/rendering/sliver_waterfall_flow.dart';
import 'package:weclubbing_design/widgets/list/widgets/waterfall_flow_view.dart';

export 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/im/bindings/chat_setting_binding.dart';

@GetXRouteGetPage(
    name: IMPageKeys.iMChatMoreMember, binding: IMChatSettingBinding)

/// 主页聊天标签页
class IMChatMoreMemberPage extends GetView<IMChatSettingController> {
  ///
  IMChatMoreMemberPage({Key? key}) : super(key: key);

  /// 表单控制器
  final _settingController = Get.put(IMChatSettingController());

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
      color: Colors.white,
      padding: const EdgeInsets.only(left: 4, right: 4, bottom: 4),
      child: Obx(() {
        return DSWaterfallFlow.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _settingController.members.length,
          gridDelegate:
              const DSSliverWaterfallFlowDelegateWithFixedCrossAxisCount(
            crossAxisCount: 5,
            mainAxisSpacing: 6,
            crossAxisSpacing: 6,
          ),
          itemBuilder: (BuildContext context, int index) {
            final members = _settingController.members.value[index];
            return DSTouchable(onPress: () {}, child: _buildDSGrid(members));
          },
        );
      }),
    );
  }

  Widget _buildDSGrid(EMUserInfo item) {
    return Container(
      height: 80,
      width: 50,
      // color: DSColors.blue,
      child: Column(
        children: [
          DSImage.asset(
            'assets/images/home/zc_recommended.png',
            width: 50,
            height: 50,
          ),
          const SizedBox(
            height: 4,
          ),
          Text(
            item.userId ?? '',
            style: const TextStyle(color: Colors.black),
          )
        ],
      ),
    );
  }
}
