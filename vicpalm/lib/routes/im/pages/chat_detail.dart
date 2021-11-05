import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/im/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/im/controllers/chat_detail_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/im/widgets/message_item.dart';
import 'package:com_weclubbing_vicpalm/routes/im/widgets/send.dart';
import 'package:extended_text/extended_text.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import 'chat_setting.dart';

export 'package:com_weclubbing_vicpalm/routes/im/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/im/constants/page_keys.dart';

/// 跳转聊天详情界面路由参数
class IMChatDetailPageProps {
  /// 构造
  IMChatDetailPageProps({
    required this.id,
    required this.type,
  });

  /// 会话id
  final String id;

  /// 会话类型
  final EMConversationType type;
}

double _pointerValue = 0;

/// 聊天详情界面
@GetXRouteGetPage(name: IMPageKeys.imChatDetail, binding: IMChatDetailBinding)
class IMChatDetailPage extends StatefulWidget {
  /// 构造
  const IMChatDetailPage({Key? key}) : super(key: key);

  @override
  _IMChatDetailPageState createState() => _IMChatDetailPageState();
}

class _IMChatDetailPageState extends State<IMChatDetailPage> {
  final controller = Get.find<IMChatDetailController>();

  bool _inInit = false;

  @override
  void initState() {
    super.initState();
    ever<bool>(controller.isInit, (value) {
      setState(() {
        _inInit = value;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Column(
        children: [
          Expanded(
            child: ExtendedTextSelectionPointerHandler(
              builder: (List<ExtendedTextSelectionState> selectionStates) {
                return Listener(
                  behavior: HitTestBehavior.translucent,
                  onPointerDown: (PointerDownEvent value) {
                    controller.sendState?.hideKeyboard();
                    for (final ExtendedTextSelectionState state
                        in selectionStates) {
                      if (!state.containsPosition(value.position)) {
                        // clear other selection
                        state.clearSelection();
                      }
                    }
                  },
                  onPointerMove: (PointerMoveEvent value) {
                    controller.sendState?.hideKeyboard();
                    // clear other selection
                    for (final ExtendedTextSelectionState state
                        in selectionStates) {
                      state.clearSelection();
                    }
                  },
                  child: Scaffold(
                    resizeToAvoidBottomInset: false,
                    appBar: DSNavBar(
                      title:
                          Obx(() => DSText(data: controller.conversation.name)),
                      actions: [
                        _actionsSetting(),
                        const SizedBox(
                          width: 16,
                        )
                      ],
                    ),
                    body: Listener(
                      behavior: HitTestBehavior.translucent,
                      onPointerDown: (PointerDownEvent value) {
                        _pointerValue = 0;
                      },
                      onPointerMove: (PointerMoveEvent value) {
                        _pointerValue += value.delta.dy;
                        if (_pointerValue > 50) {
                          controller.sendState?.hidePanel();
                        }
                      },
                      child: Column(
                        children: [
                          Expanded(
                            child: _inInit
                                ? DSList<EMMessage>.list(
                                    listController: controller.listController,
                                    scrollController:
                                        controller.scrollController,
                                    cacheExtent: 2000,
                                    reverse: true,
                                    refreshable: false,
                                    frameRendering: true,
                                    cacheable: false,
                                    enableCheckConnect: false,
                                    emptyWidget: const SizedBox.shrink(),
                                    frameRenderingPlaceholderBuilder:
                                        _placeholderBuilder,
                                    itemBuilder: _itemBuilder,
                                    requestNetworkData:
                                        controller.requestMessages,
                                  )
                                : const SizedBox.shrink(),
                          ),
                          // const IMChatSendWidget(),
                        ],
                      ),
                    ),
                    // bottomNavigationBar: const IMChatSendWidget(),
                  ),
                );
              },
            ),
          ),
          const IMChatSendWidget(),
        ],
      ),
    );
  }

  Widget _actionsSetting() {
    final _props = Get.arguments as IMChatDetailPageProps;
    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(IMPageKeys.imChatSet,
            arguments: IMChatSettingPageProps(groupId: _props.id));
      },
      child: Icon(
        Icons.more_horiz_sharp,
        size: 25,
        color: DSColors.black,
      ),
    );
  }

  Widget _placeholderBuilder(EMMessage? item, int index) {
    return const SizedBox.shrink();
  }

  Widget _itemBuilder(EMMessage? item, int index) {
    if (item == null) {
      return const SizedBox.shrink();
    }
    return IMMessageItem(
      message: item,
      index: index,
      onRefresh: _setState,
    );
  }

  void _setState() {
    setState(() {});
  }
}
