import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_member_clerk_info_entity.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/im/bindings/chat_setting_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_setting_controller.dart';

import 'package:azlistview/azlistview.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_member_list_entity.dart';
import 'package:lpinyin/lpinyin.dart';

import 'chat_member_list.dart';

export 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/im/bindings/chat_setting_binding.dart';

/// 跳转添加成员界面路由参数
class IMChatAddMemberProps {
  /// 构造
  IMChatAddMemberProps({
    required this.code,
  });

  /// 会话id
  final String code;
}

@GetXRouteGetPage(name: IMPageKeys.imAddMember, binding: IMChatSettingBinding)

/// 主页聊天标签页
class IMChatAddMemberList extends GetView<GitHubLanguagePage> {
  ///
  IMChatAddMemberList({Key? key}) : super(key: key);

  /// 表单控制器
  final _settingController = Get.put(IMChatSettingController());

  // _settingController.getMultipleGroupsClerks(
  //     1, 10000, _props.id, item.code.toString(), '433', 'current');

  final ItemScrollController itemScrollController = ItemScrollController();

  List<Languages> originList = [];
  List<Languages> dataList = [];

  // late TextEditingController textEditingController;

  @override
  void initState() {
    // super.initState();
    // textEditingController = TextEditingController();
    //loadData();
  }

  // @override
  // void dispose() {
  //   textEditingController.dispose();
  //   super.dispose();
  // }

  void loadGroupsClerkData() async {
    originList = _settingController.groupsClerks().map((v) {
      Languages model = Languages.fromJson(v.toJson());
      final String tag = PinyinHelper.getFirstWordPinyin(model.name)
          .substring(0, 1)
          .toUpperCase();
      model.id = v.id;
      model.headimg = v.headimg;
      model.merchantCode = v.merchantCode;
      model.userId = v.userId;
      print(tag);
      if (RegExp("[A-Z]").hasMatch(tag)) {
        model.tagIndex = tag;
      } else {
        model.tagIndex = "#";
      }
      return model;
    }).toList();

    _handleList(originList);
  }

  void _handleList(List<Languages> list) {
    dataList.clear();
    if (ObjectUtil.isEmpty(list)) {
      return;
    }
    dataList.addAll(list);

    // A-Z sort.
    SuspensionUtil.sortListBySuspensionTag(dataList);

    // show sus tag.
    SuspensionUtil.setShowSuspensionStatus(dataList);

    // setState(() {});

    if (itemScrollController.isAttached) {
      itemScrollController.jumpTo(index: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    // loadData();
    return Scaffold(
      appBar: const DSNavBar(
        titleText: '添加成员',
      ),
      body: _getContent(context),
    );
  }

  Widget _getContent(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: AzListView(
              data: dataList,
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: dataList.length,
              itemBuilder: (BuildContext context, int index) {
                Languages model = dataList[index];
                return getListItem(context, model);
              },
              itemScrollController: itemScrollController,
              susItemBuilder: (BuildContext context, int index) {
                Languages model = dataList[index];
                return getSusItem(context, model.getSuspensionTag());
              },
              indexBarOptions: IndexBarOptions(
                needRebuild: true,
                selectTextStyle: const TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                    fontWeight: FontWeight.w500),
                selectItemDecoration: const BoxDecoration(
                    shape: BoxShape.circle, color: Color(0xFF333333)),
                indexHintWidth: 96,
                indexHintHeight: 97,
                indexHintDecoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                        Utils.getImgPath('ic_index_bar_bubble_white')),
                    fit: BoxFit.contain,
                  ),
                ),
                indexHintAlignment: Alignment.centerRight,
                indexHintTextStyle:
                    const TextStyle(fontSize: 24.0, color: Colors.black87),
                indexHintOffset: const Offset(-30, 0),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget getSusItem(BuildContext context, String tag, {double susHeight = 40}) {
    return Container(
      height: susHeight,
      width: MediaQuery.of(context).size.width,
      padding: const EdgeInsets.only(left: 16.0),
      color: const Color(0xFFF3F4F5),
      alignment: Alignment.centerLeft,
      child: Text(
        '$tag',
        softWrap: false,
        style: const TextStyle(
          fontSize: 14.0,
          color: Color(0xFF666666),
        ),
      ),
    );
  }

  Widget getListItem(BuildContext context, Languages model,
      {double susHeight = 40}) {
    return ListTile(
      title: Text(model.name),
      onTap: () {
        LogUtil.v("onItemClick : $model");
        Utils.showSnackBar(context, "onItemClick : $model");
      },
    );
  }
}
