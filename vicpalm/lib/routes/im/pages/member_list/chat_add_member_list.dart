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

export 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/im/bindings/chat_setting_binding.dart';

@GetXRouteGetPage(name: IMPageKeys.imAddMember, binding: IMChatSettingBinding)

/// 主页聊天标签页
class IMChatAddMemberList extends GetView<IMChatSettingController> {
  ///
  IMChatAddMemberList({Key? key}) : super(key: key);

  /// 表单控制器
  final _settingController = Get.put(IMChatSettingController());

  final ItemScrollController itemScrollController = ItemScrollController();

  List<Languages> originList = [];
  List<Languages> dataList = [];

  // late TextEditingController textEditingController;

  @override
  void initState() {
    // super.initState();
    // textEditingController = TextEditingController();
    loadData();
  }

  // @override
  // void dispose() {
  //   textEditingController.dispose();
  //   super.dispose();
  // }

  void loadData() async {
    for (GetImMemberClerkInfoEntityDataList data
        in _settingController.groupsClerks) {
      Languages model = Languages.fromJson(data.toJson());
      String tag = model.name.substring(0, 1).toUpperCase();
      if (RegExp("[A-Z]").hasMatch(tag)) {
        model.tagIndex = tag;
      } else {
        model.tagIndex = "#";
      }
    }

    _handleList(originList);
  }

  void _handleList(List<Languages> list) {
    dataList.clear();
    // if (ObjectUtil.isEmpty(list)) {
    //   setState(() {});
    //   return;
    // }
    dataList.addAll(list);

    // A-Z sort.
    SuspensionUtil.sortListBySuspensionTag([]);

    // show sus tag.
    SuspensionUtil.setShowSuspensionStatus([]);

    // setState(() {});

    if (itemScrollController.isAttached) {
      itemScrollController.jumpTo(index: 0);
    }
  }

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
    // print('_settingController.groupsClerks');
    // List<GetImMemberClerkInfoEntityDataList> list =
    //     _settingController.groupsClerks;
    // print(_settingController.groupsClerks[0].name);
    return SafeArea(
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                border: Border.all(
                    color: const Color.fromARGB(255, 225, 226, 230),
                    width: 0.33),
                color: const Color.fromARGB(255, 239, 240, 244),
                borderRadius: BorderRadius.circular(12)),
            child: TextField(
              autofocus: false,
              onChanged: (value) {
                _search(value);
              },
              // controller: textEditingController,
              decoration: InputDecoration(
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Color(0xFF333333),
                  ),
                  suffixIcon: Offstage(
                    // offstage: textEditingController.text.isEmpty,
                    child: InkWell(
                      onTap: () {
                        // textEditingController.clear();
                        _search('');
                      },
                      child: const Icon(
                        Icons.cancel,
                        color: Color.fromARGB(255, 239, 240, 244),
                      ),
                    ),
                  ),
                  border: InputBorder.none,
                  hintText: 'Search language',
                  hintStyle: const TextStyle(
                      color: Color.fromARGB(255, 239, 240, 244))),
            ),
          ),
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
                return getSusItem(context, '1');
              },
              indexBarOptions: const IndexBarOptions(
                needRebuild: true,
                selectTextStyle: TextStyle(
                    fontSize: 12,
                    color: Color.fromARGB(255, 239, 240, 244),
                    fontWeight: FontWeight.w500),
                selectItemDecoration: BoxDecoration(
                    shape: BoxShape.circle, color: Color(0xFF333333)),
                indexHintWidth: 96,
                indexHintHeight: 97,
                indexHintDecoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(''),
                    fit: BoxFit.contain,
                  ),
                ),
                indexHintAlignment: Alignment.centerRight,
                indexHintTextStyle:
                    TextStyle(fontSize: 24.0, color: Color(0xFF333333)),
                indexHintOffset: Offset(-30, 0),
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
    return const ListTile(
      title: Text('haha'),
      // onTap: () {
      //   LogUtil.v("onItemClick : $model");
      //   Utils.showSnackBar(context, "onItemClick : $model");
      // },
    );
  }

  void _search(String text) {
    // if (ObjectUtil.isEmpty(text)) {
    //   _handleList(originList);
    // } else {
    //   List<Languages> list = originList.where((v) {
    //     return 'ssss'.toLowerCase().contains(text.toLowerCase());
    //   }).toList();
    //   _handleList(list);
    // }
  }
}
