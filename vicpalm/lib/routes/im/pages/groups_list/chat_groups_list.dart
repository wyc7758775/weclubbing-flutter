import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/im/bindings/groupList_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_groupslist_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_groups_list_entity_entity.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';
import 'package:keframe/frame_separate_widget.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/im/bindings/groupList_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';

@GetXRouteGetPage(
  name: IMPageKeys.imChatGroupsList,
  binding: IMChatGrouosListBinding,
)

/// 主页聊天标签页
class IMChatGroupsList extends GetView<IMChatGrouosListController> {
  ///
  // const IMChatGroupsList({Key? key}) : super(key: key);

  final _grouosListController = Get.find<IMChatGrouosListController>();

  @override
  Widget build(BuildContext context) {
    // _userInfoController.sad();

    _grouosListController;
    _grouosListController.phoneAcAction();

    return Scaffold(
      appBar: const DSNavBar(
        titleText: '群组',
        showLeading: false,
      ),
      body: _getContent(context),
    );
  }

  Widget _getContent(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Expanded(
            child: DSList<GetImGroupsListEntityData>.list(
              // listController: controller.listController,
              // scrollController: controller.scrollController,
              // reverse: false,
              // refreshable: false,
              // cacheable: false,
              frameRenderingPlaceholderBuilder: _placeholderBuilder,
              itemBuilder: _itemBuilder,
              requestNetworkData: _grouosListController.requestMessages,
            ),
          ),
          // const IMChatSendWidget(),
        ],
      ),
    );
  }

  // Widget _getContent(BuildContext context) {
  //   return Container(
  //     child: _itemBuilder(1),
  //   );
  // }

  Widget _placeholderBuilder(GetImGroupsListEntityData? item, int index) {
    return const SizedBox.shrink();
  }

  Widget _itemBuilder(GetImGroupsListEntityData? item, int index) {
    return FrameSeparateWidget(
      placeHolder: Container(
        decoration: BoxDecoration(
            color: DSColors.lightBlue50,
            borderRadius: BorderRadius.circular(16)),
        height: 226,
      ),
      child: Container(
        width: 375,
        height: 150,
        decoration: BoxDecoration(
          color: DSColors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: DSColors.black,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              children: [
                Image.asset(
                  'assets/images/ic_launcher_ios.jpg',
                  width: 38,
                  height: 38,
                ),
                const SizedBox(
                  width: 12,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Obx(() {
                      return DSText(
                        data: _grouosListController.str.value.toString(),
                        style: TextStyle(color: DSColors.black, fontSize: 14),
                        textAlign: TextAlign.left,
                      );
                    }),
                    DSText(
                      data: '嘻嘻嘻嘻嘻哈哈哈',
                      style: TextStyle(color: DSColors.black, fontSize: 14),
                      textAlign: TextAlign.left,
                    ),
                    DSButton(
                      text: "一键发布",
                      type: DSButtonType.primary,
                      onPress: () {
                        _grouosListController.str(2);
                      },
                    ),
                  ],
                ),
                Image.asset(
                  'assets/images/ic_launcher_ios.jpg',
                  width: 38,
                  height: 38,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
