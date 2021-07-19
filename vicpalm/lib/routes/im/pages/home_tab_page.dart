import 'package:flutter/material.dart';

import 'package:im_flutter_sdk/im_flutter_sdk.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/im/controllers/im_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/im_conversations_entity.dart';

/// 主页聊天标签页
class IMHomeTabPage extends StatefulWidget {
  ///
  const IMHomeTabPage({Key? key}) : super(key: key);

  @override
  _IMHomeTabPageState createState() => _IMHomeTabPageState();
}

class _IMHomeTabPageState extends State<IMHomeTabPage>
    with AutomaticKeepAliveClientMixin {
  /// 聊天控制器
  final _imController = Get.find<IMController>();

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      appBar: const DSNavBar(
        titleText: '消息',
        showLeading: false,
      ),
      body: DSList<IMConversationEntity>.list(
        listController: _imController.conversationListController,
        cacheable: false,
        firstRefreshWidget: const SizedBox.shrink(),
        frameRenderingPlaceholderBuilder: _placeholderBuilder,
        requestNetworkData: _imController.getConversations,
        itemBuilder: _itemBuilder,
      ),
    );
  }

  Widget _itemBuilder(IMConversationEntity? item, int index) {
    if (item == null) {
      return const SizedBox.shrink();
    }
    return DSCell(
      title: item.info.name ?? '未知',
    );
  }

  Widget _placeholderBuilder(IMConversationEntity? item, int index) {
    return Container(color: Colors.red);
  }

  @override
  bool get wantKeepAlive => true;
}
