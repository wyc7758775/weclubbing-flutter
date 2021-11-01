import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/im/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_detail_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';

export 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/im/bindings/bindings.dart';

@GetXRouteGetPage(name: IMPageKeys.imChatSet, binding: IMChatDetailBinding)

/// 主页聊天标签页
class IMChatSetPage extends GetView<IMChatDetailController> {
  ///
  IMChatSetPage({Key? key}) : super(key: key);

  /// 表单控制器
  final _detailController = Get.put(IMChatDetailController());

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
                      // const SizedBox(height: 10),
                      DSCell(
                        onPress: () {
                          Get.toNamed<dynamic>(IMPageKeys.imChatGroupNameChange,
                              parameters: {
                                "name": _detailController.groupName.value
                              }, arguments: (dynamic value) {
                            print('=====返回值');
                            // Navigator.pop(context, "我是返回值");
                            _detailController.changeGroupName =
                                value['name'].toString();
                          });
                        },
                        title: "群聊名称",
                        rightIconWidget: _getRightIconWidget(
                            _detailController.groupName.value),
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
                          value: _detailController.switchBanValue,
                          onChange: ({required bool value}) {
                            _detailController.switchBanValue = value;
                          },
                        ),
                      ),
                      DSCell(
                        title: "屏蔽群信息",
                        rightIconWidget: DSSwitch(
                          value: _detailController.switchShieldingValue,
                          onChange: ({required bool value}) {
                            _detailController.switchShieldingValue = value;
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
  Widget _buildDSGrid() {
    final List<Map<String, String>> list = [
      {'title': '小铭', 'image': '小铭'},
      {'title': '小红', 'image': '小铭'},
      {'title': '小撒', 'image': '小铭'},
      {'title': '小白', 'image': '小铭'},
      {'title': '小黑', 'image': '小铭'},
      {'title': '小紫', 'image': '小铭'},
      {'title': '小紫', 'image': '小铭'},
      {'title': '小紫', 'image': '小铭'},
      {'title': '小紫', 'image': '小铭'},
      {'title': '小紫', 'image': '小铭'},
      {'title': '小紫', 'image': '小铭'},
      {'title': '小紫', 'image': '小铭'},
      {'title': '小紫', 'image': '小铭'},
      {'title': '小紫', 'image': '小铭'},
      {'title': '小紫', 'image': '小铭'},
      {'title': '小紫', 'image': '小铭'},
      {'title': '小紫', 'image': '小铭'},
      {'title': '小紫', 'image': '小铭'},
      {'title': '小蓝', 'image': '小铭'},
      {'title': '小艾草', 'image': '小铭'},
    ];
    final _slivers = <Widget>[];
    for (var i = 0; i < list.length; i++) {
      _slivers.add(
        DSGridItem(
          iconWidget: DSImage.asset(
            'assets/images/home/zc_recommended.png',
            width: 50,
            height: 50,
          ),
          text: list[i]['title'],
          onPress: () {
            Get.toNamed<dynamic>(IMPageKeys.imDeleteMember);
          },
        ),
      );
    }
    return DSGrid(
      columnNum: 5,
      children: _slivers,
    );
  }

  /// 群成员宫格
  Widget _buildGrid() {
    return Container(
      // height: _gridHeight,
      // padding: const EdgeInsets.symmetric(horizontal: 0),
      margin: const EdgeInsets.only(bottom: 10),
      child: Container(
        // decoration: BoxDecoration(borderRadius: BorderRadius.circular(0)),
        // clipBehavior: Clip.hardEdge,
        child: DSGridTheme.merge(
          data: const DSGridThemeData(itemHeight: 100),
          child: _buildDSGrid(),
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
