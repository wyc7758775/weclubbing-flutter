import 'dart:math';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_chat_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_chat_send_product_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_chat_send_red_envelope_entity.dart';
import 'package:extended_text_field/extended_text_field.dart';
import 'package:flutter/material.dart';
import 'package:im_flutter_sdk/im_flutter_sdk.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/list/list_library.dart';
import 'package:weclubbing_design/widgets/list/widgets/list_view.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 直播资料库
class LivePushChatWidget extends GetView<LiveChatController> {
  static DSOverlayFutureFunc? _cancel;

  /// 显示
  static Future<void> show() async {
    await hide();
    _cancel = DSPopup.show(
      child: const LivePushChatWidget(),
      onCloseEnd: () async {
        _cancel = null;
      },
    );
  }

  /// 隐藏
  static Future<void> hide() async {
    if (_cancel != null) {
      try {
        await _cancel!();
      } catch (_) {}
      _cancel = null;
    }
  }

  static final _textFieldKey = UniqueKey();

  ///
  const LivePushChatWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final _width = MediaQuery.of(context).size.width;
    final _height =
        min<double>(600, MediaQuery.of(context).size.height * 4 / 5);
    return Container(
      width: _width,
      height: _height,
      constraints: BoxConstraints(
        minWidth: _width,
        minHeight: _height,
        maxWidth: _width,
        maxHeight: _height,
      ),
      child: Material(
        color: Colors.transparent,
        child: Scaffold(
          backgroundColor: context.color_black_70,
          body: Column(
            children: [
              Expanded(
                child: Listener(
                  behavior: HitTestBehavior.translucent,
                  onPointerDown: (PointerDownEvent value) {
                    controller.focusNode.unfocus();
                  },
                  onPointerMove: (PointerMoveEvent value) {
                    controller.focusNode.unfocus();
                  },
                  child: Obx(
                    () {
                      final _messages = controller.messages;
                      return DSListView.builder(
                        controller: controller.scrollController,
                        physics: const ClampingScrollPhysics(),
                        itemCount: _messages.length,
                        itemBuilder: _messageItemBuilder,
                        listDelegate: const DSListDelegate(),
                      );
                    },
                  ),
                ),
              ),
              Container(
                color: context.color_white,
                child: SafeArea(
                  left: false,
                  top: false,
                  right: false,
                  bottom: true,
                  child: Row(
                    children: [
                      Expanded(
                        child: _getTextField(context),
                      ),
                      DSButton(
                        text: '发送',
                        type: DSButtonType.primary,
                        onPress: controller.sendTextMessage,
                      ),
                      const SizedBox(width: 10),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _messageItemBuilder(BuildContext context, int index) {
    final _item = controller.messages[index];
    bool _isFromMe = _item.isFromMe;
    if (_item.body == null) {
      return const SizedBox.shrink();
    }
    print(_item);
    Widget? _widget;
    switch (_item.body!.type) {
      case EMMessageBodyType.TXT:
        _widget = _messageTextItemBuilder(context, _item, index);
        break;
      case EMMessageBodyType.CUSTOM:
        _widget = _messageCustomItemBuilder(context, _item, index);
        break;
      default:
        _widget = const SizedBox.shrink();
    }
    if (_widget == null) {
      return const SizedBox.shrink();
    }
    final _avatar = Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(18)),
      clipBehavior: Clip.hardEdge,
      child: DSImage.asset(
        'assets/images/im/session_chatIcon.png',
        width: 40,
        height: 40,
      ),
    );
    return Padding(
      padding: const EdgeInsets.only(left: 8, right: 8, bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!_isFromMe) _avatar,
          Expanded(
            child: Container(
              margin: EdgeInsets.only(
                left: !_isFromMe ? 8 : 44,
                right: _isFromMe ? 8 : 44,
              ),
              child: Column(
                crossAxisAlignment: _isFromMe
                    ? CrossAxisAlignment.end
                    : CrossAxisAlignment.start,
                children: [
                  if (_item.from != null && _item.from!.isNotEmpty)
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 8, right: 8, bottom: 4),
                      child: Text(
                        _item.from!,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  DSBubbleTheme.merge(
                    data: DSBubbleThemeData(
                      borderWidth: 0,
                      arrowHeight: 8,
                      arrowWidth: 8,
                      arrowRadius: 2,
                      arrowOffset: 8,
                      radius: 8,
                      padding: const EdgeInsets.all(4),
                      backgroundColor:
                          _isFromMe ? CustomTheme.secondary : CustomTheme.white,
                    ),
                    child: DSBubble(
                      arrow: _isFromMe
                          ? DSBubbleArrow.rightTop
                          : DSBubbleArrow.leftTop,
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: _widget,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_isFromMe) _avatar,
        ],
      ),
    );
  }

  /// 文字消息
  Widget _messageTextItemBuilder(
      BuildContext context, EMMessage item, int index) {
    final _body = item.body as EMTextMessageBody;
    if (_body.content == null || _body.content!.isEmpty) {
      return const SizedBox.shrink();
    }
    return Container(
      child: Text(
        _body.content!,
        style: context.t13.color_white(context),
      ),
    );
  }

  /// 自定义消息
  Widget _messageCustomItemBuilder(
      BuildContext context, EMMessage item, int index) {
    final _body = item.body as EMCustomMessageBody;
    final _params = _body.params;
    if (_body.event == null || _body.event!.isEmpty) {
      return const SizedBox.shrink();
    }
    // 商品消息
    if (_body.event == LiveChatCustomMessageEvent.product && _params != null) {
      final _product = LiveChatSendProductEntity().fromJson(_params);
      return Container(
        child: Text(
          '商品---${_product.title}',
          style: context.t13.color_white(context),
        ),
      );
    }
    // 红包消息
    if (_body.event == LiveChatCustomMessageEvent.redEnvelope &&
        _params != null) {
      final _redEnvelope = LiveChatSendRedEnvelopeEntity().fromJson(_params);
      return Container(
        child: Text(
          '${_redEnvelope.fromUserName}🧧赠送了${_redEnvelope.giftName}红包',
          style: context.t13.color_white(context),
        ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _getTextField(BuildContext context) {
    return ExtendedTextField(
      key: _textFieldKey,
      focusNode: controller.focusNode,
      controller: controller.textController,
      minLines: 1,
      maxLines: 5,
      textInputAction: TextInputAction.done,
      keyboardType: TextInputType.multiline,
      decoration: InputDecoration(
        isDense: true,
        filled: true,
        fillColor: context.color_white,
        contentPadding: const EdgeInsets.all(10),
        border: InputBorder.none,
      ),
      onSubmitted: (_) {
        controller.sendTextMessage();
      },
    );
  }
}
