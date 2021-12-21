// json
import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_chat_send_product_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_products_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_socket/controllers/controller.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

/// 直播-主播端-商品列表
class LivePushProductsPage extends StatefulWidget {
  ///
  final String? typeCode;

  ///
  const LivePushProductsPage({Key? key, this.typeCode}) : super(key: key);

  @override
  _LivePushproductsPageState createState() => _LivePushproductsPageState();
}

class _LivePushproductsPageState extends State<LivePushProductsPage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  /// 控制器
  final _livePushController = Get.find<LivePushController>();

  TabController? tabController;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return _getContent(context);
  }

  Widget _getContent(BuildContext context) {
    return Container(
      child: Column(
        children: [
          // getPushTab(),
          Expanded(
            child: DSList<LivePushProductsList>.list(
              header: _headerBuilder(context),
              // itemBuilder: _itemBuilder,
              requestNetworkData: (index) => _livePushController
                  .getRequestInrewardPage(index, widget.typeCode),
              itemBuilder: (item, index) => _itemBuilder(context, item, index),
            ),
          ),
          // const IMChatSendWidget(),
        ],
      ),
    );
  }

  Widget? _headerBuilder(BuildContext context) {
    return Obx(() {
      final _item = _livePushController.pushProducts;
      if (_item.id == null) {
        return const SizedBox.shrink();
      }
      return Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 36,
            padding: EdgeInsets.only(left: context.wbSize.iconSize12),
            alignment: Alignment.centerLeft,
            child: Text('首页展示', style: context.t16),
          ),
          _itemBuilder(context, _item, 0, fromHeader: true),
          Container(height: 4, color: context.color_grey5),
          Container(
            height: 36,
            padding: EdgeInsets.only(left: context.wbSize.iconSize12),
            alignment: Alignment.centerLeft,
            child: Text('商品列表', style: context.t16),
          ),
        ],
      );
    });
  }

  Widget _itemBuilder(
    BuildContext context,
    LivePushProductsList item,
    int index, {
    bool fromHeader = false,
  }) {
    return Container(
      child: Column(
        children: <Widget>[
          DSCell(
            leftIconWidget: _imageLeft(item),
            titleWidget: _titleContent(item, fromHeader),
            onPress: () => _handlePress(item, index),
          ),
        ],
      ),
    );
  }

  Widget _imageLeft(LivePushProductsList item) {
    String imageurl = _getGoodsImage(item);
    return Container(
      decoration: BoxDecoration(
        color: CustomTheme.gray_3,
        borderRadius: BorderRadius.circular(
          CustomTheme.borderWidthBase * 4,
        ),
      ),
      clipBehavior: Clip.hardEdge,
      child: imageurl != ''
          ? DSImage.network(
              imageurl,
              width: 88,
              height: 88,
            )
          : null,
    );
  }

  String _getGoodsImage(LivePushProductsList item) {
    String _image = '';
    try {
      final Map _goodsImages = json.decode(
        item.fileJson.toString(),
      ) as Map;
      final images = (_goodsImages["illustration"] ??
          _goodsImages["longPicture"]) as List?;
      _image = images != null && images.isNotEmpty ? images[0].toString() : "";
    } catch (_) {}
    return _image;
  }

  Widget _titleContent(LivePushProductsList item, bool fromHeader) {
    return Padding(
      padding: const EdgeInsets.only(left: CustomTheme.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _getTitle(item),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                  child: Row(
                children: [
                  DSText(
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 16,
                    ),
                    softWrap: false,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    data:
                        '¥${_livePushController.fen2Yuan(item.minPrice as int)}',
                  ),
                  const SizedBox(width: 8),
                  DSText(
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 10,
                    ),
                    softWrap: false,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    data: '${item.totalNum}人已购',
                  ),
                ],
              )),
              if (!fromHeader)
                DSTouchable(
                  onPress: () {
                    final _product = LiveChatSendProductEntity()
                      ..id = item.id
                      ..code = item.code
                      ..title = item.title
                      ..imgUrl = _getGoodsImage(item)
                      ..maxPrice = item.maxPrice
                      ..minPrice = item.minPrice
                      ..total = item.total
                      ..totalNum = item.totalNum;
                    _livePushController.chatController
                        .sendProductMessage(_product);
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      DSImage.asset(
                        'assets/images/live/live_goodslist_send.png',
                        width: 24,
                        height: 24,
                      ),
                      const SizedBox(height: 4),
                    ],
                  ),
                ),
              const SizedBox(width: 16),
              DSTouchable(
                onPress: () {
                  if (fromHeader) {
                    _livePushController.pushProducts = LivePushProductsList();
                    _livePushController.onPressPushProducts(null);
                    return;
                  }
                  _pushToGroup(item);
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    fromHeader
                        ? DSImage.asset(
                            'assets/images/live/live_socket_push_close.png',
                            width: 24,
                            height: 24,
                          )
                        : DSImage.asset(
                            'assets/images/live/live_goodslist_push.png',
                            width: 24,
                            height: 24,
                          ),
                    const SizedBox(height: 4),
                  ],
                ),
              ),
              const SizedBox(width: 16),
            ],
          ),
        ],
      ),
    );
  }

  Widget _getTitle(LivePushProductsList item) {
    return Expanded(
      child: DSText(
        type: DSTextType.title3,
        softWrap: false,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        data: item.title ?? '',
      ),
    );
  }

  void _handlePress(LivePushProductsList item, int index) {
    // Get.toNamed<void>(
    //   IMPageKeys.imChatDetail,
    //   arguments: IMChatDetailPageProps(
    //     id: item.groupId!,
    //     type: EMConversationType.GroupChat,
    //   ),
    // );
  }

  /// [WBSocketController] 推送
  Future<void> _pushToGroup(LivePushProductsList item) async {
    DSOverlayFutureFunc? _cancelToast;
    bool _success = false;
    try {
      final _groupId = Get.find<LiveStartPushController>().chatroomData.id;
      if (_groupId == null || _groupId.isEmpty) {
        return;
      }
      _cancelToast = DSToast.show(type: DSToastType.loading);
      _success = await Get.find<WBSocketController>().pushProductToGroup(
        _groupId,
        data: item.toJson(),
      );
    } catch (error, stackTrace) {
      Logger().error(
        'live push file error',
        error: error,
        stackTrace: stackTrace,
      );
    }
    if (_success) {
      _livePushController.pushProducts = item;
      _livePushController.onPressPushProducts(item);
    }
    await _cancelToast?.call();
    DSToast.show(text: '推送${_success ? '成功' : '失败'}');
  }
}
