import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_groupslist_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_setting_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_groups_list_entity.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';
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

  // final _grouosListController = Get.find<IMChatGrouosListController>();

  /// 表单控制器
  final _settingController = Get.put(IMChatSettingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
        titleText: '删除群成员',
      ),
      body: _getContent(context),
    );
  }

  Widget _getContent(BuildContext context) {
    return Container(
      child: ListView.separated(
        itemBuilder: (BuildContext context, int index) {
          if (_settingController.members.isNotEmpty) {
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
        itemCount: _settingController.members.length,
      ),
    );
  }

  Widget _itemBuilder(int index) {
    EMUserInfo item = _settingController.members.value[index];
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

  Widget _imageLeft(EMUserInfo item) {
    return Container(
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
              //   DSImage.network(
              //     item.avatarUrl ?? '',
              //     width: 48,
              //     height: 48,
              //   ),
              DSImage.asset(
                'assets/images/home/zc_recommended.png',
                width: 50,
                height: 50,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _selectBox(EMUserInfo item) {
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

  Widget _titleContent(EMUserInfo item) {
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

  Widget _getTitle(EMUserInfo item) {
    return Expanded(
      child: DSText(
        type: DSTextType.title3,
        softWrap: false,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        data: item.userId.toString(),
      ),
    );
  }

  void _handlePress(EMUserInfo item, int index) {
    // if (item.userId != null) {
    //   item.selected = !item.selected;
    //   _settingController.members.value[index] = item;
    //   _settingController.members.refresh();
    // }
  }
}
