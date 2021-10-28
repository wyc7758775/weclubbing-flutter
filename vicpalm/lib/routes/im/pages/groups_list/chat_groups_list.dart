import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/im/bindings/groupList_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_groupslist_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_groups_list_entity_entity.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';
import 'package:keframe/frame_separate_widget.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../chat_detail.dart';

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
    // _grouosListController.requestImGroupsListArr();

    return Scaffold(
      appBar: const DSNavBar(
        titleText: '群组',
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

  Widget _placeholderBuilder(GetImGroupsListEntityData? item, int index) {
    return const SizedBox.shrink();
  }

  Widget _itemBuilder(GetImGroupsListEntityData? item, int index) {
    // return DSCell(
    //   leftIconWidget: _imageLeft(item!),
    //   titleWidget: _titleContent(item!),
    //   onPress: () => _handlePress(item, index),
    // );

    return Column(
      children: <Widget>[
        DSCell(
          leftIconWidget: _imageLeft(item!),
          titleWidget: _titleContent(item!),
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
      child: item?.headimg != null
          ? DSImage.network(
              item!.headimg!,
              width: 48,
              height: 48,
            )
          : null,
    );
  }

  Widget _titleContent(GetImGroupsListEntityData item) {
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

  Widget _getTitle(GetImGroupsListEntityData item) {
    return Expanded(
      child: DSText(
        type: DSTextType.title3,
        softWrap: false,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        data: item!.name,
      ),
    );
  }

  void _handlePress(GetImGroupsListEntityData item, int index) {
    if (item?.id != null && item!.id != '') {
      print(item.name);
      Get.toNamed<void>(IMPageKeys.imChatDetail,
          arguments: IMChatDetailPageProps(id: item!.id!));
    }
  }
}
