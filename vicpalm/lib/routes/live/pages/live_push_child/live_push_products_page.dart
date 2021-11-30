import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_products_entity.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
// json
import 'dart:convert';

export 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

/// 直播-主播端-预播管理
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
    return _getContent();
  }

  Widget _getContent() {
    return Container(
      child: Column(
        children: [
          // getPushTab(),
          Expanded(
            child: DSList<LivePushProductsList>.list(
              itemBuilder: _itemBuilder,
              requestNetworkData: (index) => _livePushController
                  .getRequestInrewardPage(index, widget.typeCode),
            ),
          ),
          // const IMChatSendWidget(),
        ],
      ),
    );
  }

  Widget _itemBuilder(LivePushProductsList item, int index) {
    return Container(
      child: Column(
        children: <Widget>[
          DSCell(
            leftIconWidget: _imageLeft(item),
            titleWidget: _titleContent(item),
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

  Widget _titleContent(LivePushProductsList item) {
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
                children: const [
                  DSText(
                    type: DSTextType.title3,
                    softWrap: false,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    data: '¥200',
                  ),
                  SizedBox(width: 8),
                  DSText(
                    type: DSTextType.title3,
                    softWrap: false,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    data: '3人已购',
                  ),
                ],
              )),
              DSTouchable(
                onPress: () {},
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
                onPress: () {},
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    DSImage.asset(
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
}
