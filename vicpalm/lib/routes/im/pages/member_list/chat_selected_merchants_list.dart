import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/im/bindings/chat_setting_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_setting_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_selected_merchants_entity.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';

import 'chat_add_member_list.dart';

export 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/im/bindings/chat_setting_binding.dart';

/// 跳转设置详情界面路由参数
class IMChatSelectedMerchantsProps {
  /// 构造
  IMChatSelectedMerchantsProps({
    required this.groupId,
  });

  /// 会话id
  final String groupId;
}

@GetXRouteGetPage(
    name: IMPageKeys.iMChatSelectedMerchants, binding: IMChatSettingBinding)

/// 主页聊天标签页
class IMChatSelectedMerchantsPage extends GetView<IMChatSettingController> {
  ///
  IMChatSelectedMerchantsPage({Key? key}) : super(key: key);

  /// 表单控制器
  final _settingController = Get.put(IMChatSettingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
        titleText: '选择一个企业',
        showLeading: false,
      ),
      body: _getContent(context),
    );
  }

  Widget _getContent(BuildContext context) {
    return Container(
      child: ListView.separated(
        itemBuilder: (BuildContext context, int index) {
          if (_settingController.imSelectedMerchants.isNotEmpty) {
            return _itemBuilder(index);
          } else {
            return Container(
              height: 0,
            );
          }
        },
        separatorBuilder: (BuildContext context, int index) {
          return Divider();
        },
        itemCount: _settingController.imSelectedMerchants.length,
      ),
    );
  }

  Widget _itemBuilder(int index) {
    final _props = Get.arguments as IMChatSelectedMerchantsProps;
    GetImSelectedMerchantsEntity item =
        _settingController.imSelectedMerchants[index];
    return Column(
      children: <Widget>[
        DSCell(
          leftIconWidget: _imageLeft(item),
          titleWidget: _titleContent(item),
          onPress: () => _handlePress(item, index, groupId: _props.groupId),
        ),
        Row(children: const <Widget>[
          Divider(height: 1),
        ]),
      ],
    );
  }

  Widget _imageLeft(GetImSelectedMerchantsEntity item) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: CustomTheme.gray_3,
        borderRadius: BorderRadius.circular(
          CustomTheme.borderWidthBase * 4,
        ),
      ),
      clipBehavior: Clip.hardEdge,
      child: item.headimg != null
          ? DSImage.network(
              item.headimg ?? '',
              width: 48,
              height: 48,
            )
          : null,
    );
  }

  Widget _titleContent(GetImSelectedMerchantsEntity item) {
    return Padding(
      padding: const EdgeInsets.only(left: CustomTheme.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _getTitle(item),
            ],
          ),
        ],
      ),
    );
  }

  Widget _getTitle(GetImSelectedMerchantsEntity item) {
    return Expanded(
      child: DSText(
        type: DSTextType.title3,
        softWrap: false,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        data: item.name ?? '',
      ),
    );
  }

  void _handlePress(GetImSelectedMerchantsEntity item, int index,
      {String? groupId}) {
    if (item.code != null) {
      Get.toNamed<void>(
        IMPageKeys.imAddMember,
        arguments: IMChatAddMemberProps(
          code: item.code!,
          groupId: groupId ?? '',
        ),
      );
    }
  }
}
