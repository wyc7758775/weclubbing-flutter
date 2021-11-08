import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_detail_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_setting_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/im/bindings/chat_setting_binding.dart';

import 'member_list/chat_selected_merchants_list.dart';

export 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/im/bindings/chat_setting_binding.dart';

/// 跳转设置详情界面路由参数
class IMChatSettingPageProps {
  /// 构造
  IMChatSettingPageProps({
    required this.groupId,
  });

  /// 会话id
  final String groupId;
}

@GetXRouteGetPage(name: IMPageKeys.imChatSet, binding: IMChatSettingBinding)

/// 主页聊天标签页
class IMChatSetPage extends GetView<IMChatSettingController> {
  ///
  IMChatSetPage({Key? key}) : super(key: key);

  /// 表单控制器
  final _settingController = Get.put(IMChatSettingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: const Color(0xffcdcdcd),
      appBar: const DSNavBar(
        titleText: '群聊信息',
      ),
      body: _getContent(context),
    );
  }

  ///
  Widget _getContent(BuildContext context) {
    return Obx(() => SizedBox(
          width: 375,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildGrid(),
                      _checkMoreMember(),
                      // const SizedBox(height: 10),
                      DSCell(
                        onPress: () {
                          Get.toNamed<dynamic>(IMPageKeys.imChatGroupNameChange,
                              parameters: {
                                "name": _settingController.groupName.value
                              }, arguments: (dynamic value) {
                            print('=====返回值');
                            // Navigator.pop(context, "我是返回值");
                            _settingController.changeGroupName =
                                value['name'].toString();
                          });
                        },
                        title: "群聊名称",
                        rightIconWidget: _getRightIconWidget(
                            _settingController.groupName.value),
                      ),
                      const SizedBox(height: 10),
                      DSCell(
                        onPress: () {},
                        title: "管理员",
                        rightIconWidget: const Icon(
                          Icons.arrow_forward_ios,
                          color: Color(0xffcdcdcd),
                          size: 12.0,
                        ),
                      ),
                      const SizedBox(height: 10),
                      DSCell(
                        title: "禁止群成员聊天",
                        rightIconWidget: DSSwitch(
                          value: _settingController.switchBanValue,
                          onChange: ({required bool value}) {
                            _settingController.switchBanValue = value;
                          },
                        ),
                      ),
                      DSCell(
                        title: "屏蔽群信息",
                        rightIconWidget: DSSwitch(
                          value: _settingController.switchShieldingValue,
                          onChange: ({required bool value}) {
                            _settingController.switchShieldingValue = value;
                          },
                        ),
                      ),
                      const SizedBox(height: 50),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: DSButton(
                          text: '解散群聊',
                          type: DSButtonType.primary,
                          size: DSButtonSize.large,
                          mainAxisSize: MainAxisSize.max,
                          onPress: () => _exitLogin(4),
                        ),
                      ),
                      const SizedBox(height: 60),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  void _exitLogin(int index) {
    if (index == 4) {
      print('退出登陆');
    }
  }

  /// 群成员，最多显示20个
  Widget _buildDSGrid(List<EMUserInfo> list) {
    final _props = Get.arguments as IMChatSettingPageProps;
    final _slivers = <Widget>[];
    for (var i = 0; i < list.length; i++) {
      _slivers.add(
        DSGridItem(
          iconWidget: DSImage.asset(
            'assets/images/home/zc_recommended.png',
            width: 50,
            height: 50,
          ),
          text: list[i].userId.toString(),
          onPress: () {
            // Get.toNamed<dynamic>(IMPageKeys.imDeleteMember); iMChatSelectedMerchants imAddMember
          },
        ),
      );
    }
    return DSGrid(
      columnNum: 5,
      children: [
        ..._slivers,
        DSGridItem(
          iconWidget: DSImage.asset(
            'assets/images/im/im_icon_addmember.png',
            width: 50,
            height: 50,
          ),
          onPress: () {
            Get.toNamed<void>(
              IMPageKeys.iMChatSelectedMerchants,
              arguments: IMChatSelectedMerchantsProps(
                groupId: _props.groupId,
              ),
            );
          },
        ),
        DSGridItem(
          iconWidget: DSImage.asset(
            'assets/images/im/icon_reduce_member.png',
            width: 50,
            height: 50,
          ),
          onPress: () {
            // Get.toNamed<dynamic>(IMPageKeys.imDeleteMember); iMChatSelectedMerchants imAddMember
            Get.toNamed<void>(
              IMPageKeys.imDeleteMember,
              arguments: IMChatSelectedMerchantsProps(
                groupId: _props.groupId,
              ),
            );
          },
        ),
      ],
    );
  }

  /// 群成员宫格
  Widget _buildGrid() {
    return Container(
      // height: _gridHeight,
      // padding: const EdgeInsets.symmetric(horizontal: 0),
      // margin: const EdgeInsets.only(bottom: 10),
      child: Container(
        // decoration: BoxDecoration(borderRadius: BorderRadius.circular(0)),
        // clipBehavior: Clip.hardEdge,
        child: DSGridTheme.merge(
          data: const DSGridThemeData(itemHeight: 100),
          child: Obx(() => _buildDSGrid(_settingController.members_20)),
        ),
      ),
    );
  }

  /// 查看更多群成员
  Widget _checkMoreMember() {
    final _props = Get.arguments as IMChatSettingPageProps;
    return Container(
      height: 30,
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            DSTouchable(
              onPress: () {
                Get.toNamed<void>(
                  IMPageKeys.iMChatMoreMember,
                  // arguments: IMChatSelectedMerchantsProps(
                  //   groupId: _props.groupId,
                  // ),
                );
              },
              child: const DSText(
                data: '查看更多群成员',
                type: DSTextType.title4,
              ),
            ),
            DSImage.asset(
              'assets/images/im/im_selector_default.png',
              width: 20,
              height: 20,
            ),
          ],
        ),
      ),
    );
  }

  /// 群聊名称
  Widget _getRightIconWidget(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              DSText(
                type: DSTextType.title3,
                softWrap: false,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                data: title,
              ),
              const SizedBox(width: 12),
              const Icon(
                Icons.arrow_forward_ios,
                color: Color(0xffcdcdcd),
                size: 12.0,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
