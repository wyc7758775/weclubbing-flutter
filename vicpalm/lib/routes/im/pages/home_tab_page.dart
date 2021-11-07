import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/im_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/im_conversations_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/im/pages/home_head/home_head.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

import 'chat_detail.dart';

/// 主页聊天标签页
class IMHomeTabPage extends StatefulWidget {
  ///
  const IMHomeTabPage({Key? key}) : super(key: key);

  @override
  _IMHomeTabPageState createState() => _IMHomeTabPageState();
}

class _IMHomeTabPageState extends State<IMHomeTabPage>
    with AutomaticKeepAliveClientMixin, WidgetsBindingObserver {
  @override
  bool get wantKeepAlive => true;

  /// 聊天控制器
  final _imController = Get.find<IMController>();

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.inactive: // 处于这种状态的应用程序应该假设它们可能在任何时候暂停。
        break;
      case AppLifecycleState.resumed: //从后台切换前台，界面可见
        SchedulerBinding.instance!.addPostFrameCallback((timeStamp) {
          _imController.refreshConversations();
        });
        break;
      case AppLifecycleState.paused: // 界面不可见，后台
        break;
      case AppLifecycleState.detached: // APP结束时调用
        break;
    }
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    super.build(context);
    final _safe = MediaQuery.of(context).padding.bottom;
    return Scaffold(
      appBar: DSNavBar(
        titleText: '消息',
        showLeading: false,
        // title: Container(
        //   width: 100,
        //   height: 40,
        //   color: Colors.red,
        // ),
        actions: [
          DSTouchable(
              onPress: () {
                Get.toNamed<dynamic>(
                  IMPageKeys.imChatSet,
                  arguments: {"title": "海报", "type": "placard", "params": ""},
                );
              },
              child: Row(
                children: const [
                  DSText(
                    data: '设置',
                    style: TextStyle(color: Color(0xff000000), fontSize: 14),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                ],
              ))
        ],
      ),
      body: DSList<IMConversationEntity>.list(
        padding: EdgeInsets.only(bottom: _safe + 88 + 16),
        listController: _imController.conversationListController,
        cacheable: false,
        // refreshable: false,
        loadable: false,
        frameRendering: true,
        enableCheckConnect: false,
        header: const IMHomeHeadWidget(),
        emptyWidget: const IMHomeHeadWidget(),
        frameRenderingPlaceholderBuilder: _placeholderBuilder,
        requestNetworkData: _imController.getConversations,
        itemBuilder: _itemBuilder,
      ),
    );
  }

  void handlePress(IMConversationEntity item, int index) {
    if (item.conversation?.id != null &&
        item.conversation!.id != '' &&
        item.emcType != null) {
      Get.toNamed<void>(
        IMPageKeys.imChatDetail,
        arguments: IMChatDetailPageProps(
          id: item.conversation!.id!,
          type: item.emcType!,
        ),
      );
    }
  }

  Widget _itemBuilder(IMConversationEntity? item, int index) {
    if (item == null) {
      return const SizedBox.shrink();
    }

    return DSCell(
      leftIconWidget: _getLeft(item),
      titleWidget: _getContent(item),
      onPress: () => handlePress(item, index),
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
              _getTime(item),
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
      child: item.avatar != null && item.avatar!.isNotEmpty
          ? DSImage.network(
              item.avatar!,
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
        softWrap: false,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        data: item.name ?? '',
      ),
    );
  }

  Widget _getLabel(IMConversationEntity item) {
    final _latestMessage = item.conversation?.latestMessage;
    final _body = _latestMessage?.body;
    String? _result;
    if (_body != null) {
      switch (_body.type) {
        case EMMessageBodyType.TXT:
          _result = (_body as EMTextMessageBody).content;
          break;
        case EMMessageBodyType.IMAGE:
          _result = '[图片]';
          break;
        case EMMessageBodyType.VIDEO:
          _result = '[视频]';
          break;
        case EMMessageBodyType.LOCATION:
          _result = '[位置]';
          break;
        case EMMessageBodyType.VOICE:
          _result = '[语音]';
          break;
        case EMMessageBodyType.FILE:
          _result = '[文件]';
          break;
        case EMMessageBodyType.CMD:
          break;
        case EMMessageBodyType.CUSTOM:
          break;
      }
    }
    return DSText(
      type: DSTextType.subheadline,
      softWrap: false,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      data: _result,
      style: CustomTheme.subheadline.copyWith(color: CustomTheme.gray_1),
    );
  }

  Widget _getTime(IMConversationEntity item) {
    final _latestMessage = item.conversation?.latestMessage;
    final _time = _latestMessage?.localTime;
    String? _result;
    if (_time != null) {
      final _dateTime = _time.milliseconds.dateTime;
      if (_dateTime.isToday) {
        _result = _dateTime.format(format: 'HH:mm');
      } else if (_dateTime.wasYesterday) {
        _result = '昨天 ${_dateTime.format(format: 'HH:mm')}';
      } else if (_dateTime.isSameYear) {
        _result = _dateTime.format(format: 'MM-dd');
      } else {
        _result = _dateTime.format(format: 'YY-MM-dd');
      }
    }
    return DSText(
      type: DSTextType.subheadline,
      data: _result,
      style: CustomTheme.subheadline.copyWith(color: CustomTheme.gray_1),
    );
  }
}
