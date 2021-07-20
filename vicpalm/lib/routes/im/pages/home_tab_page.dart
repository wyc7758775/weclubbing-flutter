import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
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
      // center: true,
      leftIconWidget: _getLeft(item),
      titleWidget: _getContent(item),
      // title: _getTitle(item),
      // label: _getLabel(item),
      // value: _getValue(item),
    );
  }

  Widget _placeholderBuilder(IMConversationEntity? item, int index) {
    return const SizedBox.shrink();
  }

  Widget _getContent(IMConversationEntity item) {
    return Padding(
      padding: const EdgeInsets.only(left: CustomTheme.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _getTitle(item),
              const SizedBox(width: CustomTheme.space12),
              _getValue(item),
            ],
          ),
          _getLabel(item),
        ],
      ),
    );
  }

  Widget _getLeft(IMConversationEntity item) {
    Widget _leftIconWidget = Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: CustomTheme.gray_3,
        borderRadius: BorderRadius.circular(
          CustomTheme.borderWidthBase * 4,
        ),
      ),
      clipBehavior: Clip.hardEdge,
      child: item.info?.headimg != null
          ? DSImage(
              item.info!.headimg!,
              width: 48,
              height: 48,
            )
          : null,
    );
    final _unreadCount = item.conversation?.unreadCount;
    if (_unreadCount != null && _unreadCount > 0) {
      _leftIconWidget = DSBadge(
        content: _unreadCount.toString(),
        max: 99,
        child: _leftIconWidget,
      );
    }
    return _leftIconWidget;
  }

  Widget _getTitle(IMConversationEntity item) {
    return Expanded(
      child: DSText(
        type: DSTextType.title3,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        data: (item.info?.name ?? '') +
            'adsfasdfasdfasdfasdfasdfsadadsfasdfasdfasdfasdfasdfsad',
      ),
    );
  }

  Widget _getLabel(IMConversationEntity item) {
    return DSText(
      type: DSTextType.subheadline,
      data: 'label',
      style: CustomTheme.subheadline.copyWith(color: CustomTheme.gray_1),
    );
  }

  Widget _getValue(IMConversationEntity item) {
    return DSText(
      type: DSTextType.subheadline,
      data: 'time',
      style: CustomTheme.subheadline.copyWith(color: CustomTheme.gray_1),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
