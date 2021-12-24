import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';

import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:flutter/material.dart';
import 'dart:math';

import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_chat_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_chat_send_product_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_chat_send_red_envelope_entity.dart';
import 'package:extended_text_field/extended_text_field.dart';

import 'package:im_flutter_sdk/im_flutter_sdk.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/list/list_library.dart';
import 'package:weclubbing_design/widgets/list/widgets/list_view.dart';

///
class LivePushLeftWidget extends GetView<LivePushController> {
  ///
  LivePushLeftWidget({Key? key}) : super(key: key);

  final _liveChatController = Get.find<LiveChatController>();

  ///  上下文
  final _context = Get.context!.obs;

  ///  上下文
  BuildContext get context => _context.value;

  static final _textFieldKey = UniqueKey();

  ///
  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 80,
      left: 12,
      child: SafeArea(
        left: false,
        top: false,
        right: false,
        bottom: true,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          margin: const EdgeInsets.only(right: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              fileAndProducts(),
            ],
          ),
        ),
      ),
    );
  }

  ///  聊天室
  Widget fileAndProducts() {
    return Container(
      width: 208,
      color: DSColors.white.withOpacity(0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() => chatWidget()),
          Obx(() => showFile()),
          Obx(() => showGoods()),
        ],
      ),
    );
  }

  ///  展示文件
  Widget showFile() {
    if (controller.fileMsg.typeId != null) {
      String url = "";
      switch (controller.fileMsg.typeId) {
        case "1": //视频类型
          url = "assets/images/estate/video.png";
          break;
        case "2": //图片类型
          url = "assets/images/estate/picture.png";
          break;
        case "3": //文档类型
          controller.fileMsg.suffix == "txt" ||
                  controller.fileMsg.suffix == "rtf"
              ? url = "assets/images/estate/word.png"
              : controller.fileMsg.suffix == "pptx"
                  ? url = "assets/images/estate/ppt.png"
                  : url =
                      "assets/images/estate/${controller.fileMsg.suffix}.png";
          break;
        case "4": //音乐类型
          url = "assets/images/estate/music.png";
          break;
        case "5": //3D类型
          url = "assets/images/estate/panorama.png";
          break;
      }
      return DSTouchable(
        onPress: () {},
        child: Container(
            height: 61,
            width: 192,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              color: DSColors.white,
            ),
            child: Stack(
              children: [
                Row(
                  children: [
                    Container(
                        margin: const EdgeInsets.fromLTRB(6, 0, 6, 0),
                        child: DSImage.asset(url, width: 48, height: 48)),
                    Flexible(
                      child: Text(
                          controller.fileMsg.title?.substring(
                                  0, controller.fileMsg.title?.indexOf(".")) ??
                              "",
                          maxLines: 2,
                          style: context.t12.color_black(context),
                          overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
                // Positioned(
                //     right: 6,
                //     top: 0,
                //     child: DSTouchable(
                //         onPress: () {
                //           controller.fileMsg = LivePushGetFileListItem();
                //         },
                //         child: Icon(
                //           Icons.close,
                //           size: 16,
                //           color: DSColors.black,
                //         )))
              ],
            )),
      );
    }
    return Container();
  }

  ///  展示商品
  Widget showGoods() {
    if (controller.productsMsg.code != null) {
      return Stack(
        children: [
          DSTouchable(
            onPress: () {
              Get.toNamed<dynamic>("page");
            },
            child: Container(
              width: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
                color: DSColors.white,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(8.0),
                        topRight: Radius.circular(8.0)),
                    child: DSImage.network(
                      Commons.getGoodsImg(
                              controller.productsMsg.fileJson ?? "")[0]
                          .toString(),
                      // width: 90,
                      // height: 90,
                    ),
                  ),
                  Container(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 4, vertical: 5),
                    child: Text(
                      controller.productsMsg.title ?? "",
                      overflow: TextOverflow.ellipsis,
                      style: context.t12.color_black(context),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(4.0, 12.0, 4.0, 4.0),
                    decoration: BoxDecoration(
                        color: DSColors.color_FF3B30,
                        borderRadius: BorderRadius.circular(4.0)),
                    child: Row(
                      children: [
                        const SizedBox(width: 5),
                        Text(
                          "¥",
                          style: context.t12.color_white(context),
                        ),
                        Text(
                          controller.productsMsg.minPriceYuan ?? "",
                          style: context.t12.color_white(context),
                        ),
                        Expanded(child: Container()),
                        Container(
                          padding: const EdgeInsets.fromLTRB(12, 2, 6, 2),
                          child: Text(
                            "抢",
                            style: context.t12.color_white(context),
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
              top: 4,
              child: SizedBox(
                width: 100,
                child: Row(
                  children: [
                    Text("·讲解中", style: context.t11.color_white(context)),
                    // Expanded(child: Container()),
                    // DSTouchable(
                    //     onPress: () {
                    //       controller.productsMsg = LivePushProductsList();
                    //     },
                    //     child: Icon(
                    //       Icons.close,
                    //       size: 16,
                    //       color: DSColors.white,
                    //     )),
                  ],
                ),
              )),
        ],
      );
    }
    return Container();
  }

  Widget chatWidget() {
    final _width = MediaQuery.of(context).size.width;
    final _height = min<double>(controller.isPortrait ? 260 : 0,
        MediaQuery.of(context).size.height * 4 / 5);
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
          backgroundColor: Colors.transparent,
          body: Column(
            children: [
              Expanded(
                child: Listener(
                  behavior: HitTestBehavior.translucent,
                  onPointerDown: (PointerDownEvent value) {
                    _liveChatController.focusNode.unfocus();
                  },
                  onPointerMove: (PointerMoveEvent value) {
                    _liveChatController.focusNode.unfocus();
                  },
                  child: Obx(
                    () {
                      final _messages = _liveChatController.messages;
                      return DSListView.builder(
                        controller: _liveChatController.scrollController,
                        physics: const ClampingScrollPhysics(),
                        itemCount: _messages.length,
                        itemBuilder: _messageItemBuilder,
                        listDelegate: const DSListDelegate(),
                      );
                    },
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
    final _item = _liveChatController.messages[index];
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
    return Padding(
      padding: const EdgeInsets.only(left: 8, right: 8, bottom: 4),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: context.color_black_60,
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 4, bottom: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_item.from != null && _item.from!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(left: 8, right: 0, bottom: 4),
                  child: Text(
                    '${_item.from!}:',
                    style: const TextStyle(
                      color: Color(0xFF52CBF7),
                      fontSize: 14,
                    ),
                  ),
                ),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(
                    left: 8,
                  ),
                  child: _widget,
                ),
              ),
              // if (_isFromMe) _avatar,
            ],
          ),
        ),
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
        style: context.t14.color_white(context),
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
      focusNode: _liveChatController.focusNode,
      controller: _liveChatController.textController,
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
        _liveChatController.sendTextMessage();
      },
    );
  }
}
