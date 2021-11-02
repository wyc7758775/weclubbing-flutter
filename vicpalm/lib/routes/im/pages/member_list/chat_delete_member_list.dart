import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_groupslist_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_setting_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_groups_list_entity.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/im/bindings/chat_setting_binding.dart';

export 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/im/bindings/chat_setting_binding.dart';

@GetXRouteGetPage(
    name: IMPageKeys.imDeleteMember, binding: IMChatSettingBinding)

/// 主页聊天标签页
class IMChatDeleteMemberList extends GetView<IMChatSettingController> {
  ///
  IMChatDeleteMemberList({Key? key}) : super(key: key);

  final _grouosListController = Get.find<IMChatGrouosListController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
        titleText: '删除群成员',
        showLeading: false,
      ),
      body: _getContent(context),
    );
  }

  Widget _getContent(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: DSList<GetImGroupsListEntityData>.list(
            // listController: controller.listController,
            // scrollController: controller.scrollController,
            // reverse: false,
            refreshable: true,
            // cacheable: false,
            frameRenderingPlaceholderBuilder: _placeholderBuilder,
            itemBuilder: _itemBuilder,
            requestNetworkData: _grouosListController.requestMessages,
          ),
        ),
        // const IMChatSendWidget(),
      ],
    );
  }

  Widget _placeholderBuilder(GetImGroupsListEntityData item, int index) {
    return const SizedBox.shrink();
  }

  Widget _itemBuilder(GetImGroupsListEntityData item, int index) {
    return Column(
      children: <Widget>[
        DSCell(
          leftIconWidget: _selectBox(item),
          titleWidget: _titleContent(item),
          onPress: () => _handlePress(item, index),
        ),
        Row(children: const <Widget>[
          Divider(height: 1),
        ]),
      ],
    );
  }

  Widget _imageLeft(GetImGroupsListEntityData item) {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              DSImage.network(
                item.headimg ?? '',
                width: 48,
                height: 48,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _selectBox(GetImGroupsListEntityData item) {
    var imageAsset = 'assets/images/im/im_selector_default.png';
    if (item.selected) {
      imageAsset = 'assets/images/im/im_selector.png';
    }
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        // color: CustomTheme.gray_3,
        borderRadius: BorderRadius.circular(
          CustomTheme.borderWidthBase * 10,
        ),
      ),
      clipBehavior: Clip.hardEdge,
      child: DSImage.asset(
        imageAsset,
        width: 20,
        height: 20,
      ),
    );
  }

  Widget _titleContent(GetImGroupsListEntityData item) {
    return Padding(
      padding: const EdgeInsets.only(left: 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // _selectBox(),
              _imageLeft(item),
              const SizedBox(width: 12),
              _getTitle(item),
            ],
          ),
        ],
      ),
    );
  }

  Widget _getTitle(GetImGroupsListEntityData item) {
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

  void _handlePress(GetImGroupsListEntityData item, int index) {
    if (item.id != null) {
      item.selected != item.selected;
      // setState(() {
      //
      // });
      // Get.toNamed<void>(IMPageKeys.imChatDetail,
      //     arguments: IMChatDetailPageProps(id: item.id!));
    }
  }
}
