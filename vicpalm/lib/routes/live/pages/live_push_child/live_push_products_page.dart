import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_prepare_entity.dart';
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
  const LivePushProductsPage({Key? key}) : super(key: key);

  @override
  _LivePushproductsPageState createState() => _LivePushproductsPageState();
}

class _LivePushproductsPageState extends State<LivePushProductsPage>
    with WidgetsBindingObserver {
  /// 控制器
  final _livePushController = Get.find<LivePushController>();

  @override
  Widget build(BuildContext context) {
    return _getContent();
  }

  Widget _getContent() {
    return Container(
      height: 500,
      color: Colors.white,
      child: Column(
        children: [
          Container(
            width: 375,
            height: 50,
            child: Padding(
              padding: const EdgeInsets.only(left: CustomTheme.space16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "商品列表",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Colors.black,
                    ),
                  )
                ],
              ),
            ),
          ),

          Expanded(
            child: DSList<LivePushProductsList>.list(
              refreshable: true,
              itemBuilder: _itemBuilder,
              requestNetworkData: _livePushController.getRequestInrewardPage,
            ),
          ),
          // const IMChatSendWidget(),
        ],
      ),
    );
  }

  Widget _placeholderBuilder(LivePushPrepareEntity item, int index) {
    return const SizedBox.shrink();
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

  // Widget getPushTab() {
  //   return Obx(() {
  //     if (controller.tabList.isEmpty) {
  //       return Container();
  //     }
  //     tabController ??=
  //         TabController(length: controller.tabList.length, vsync: this);
  //     return Container(
  //       // height: 50,
  //       color: DSColors.white,
  //       child: Column(
  //         children: [
  //           Row(
  //             children: [
  //               Expanded(
  //                 child: TabBar(
  //                   isScrollable: true,
  //                   labelColor: DSColors.primaryColor,
  //                   unselectedLabelColor: DSColors.black,
  //                   indicatorSize: TabBarIndicatorSize.label,
  //                   controller: tabController,
  //                   onTap: (val) {
  //                     controller.tabIndex = val;
  //                     getData();
  //                   },
  //                   tabs: controller.tabList.map((item) {
  //                     return Tab(
  //                       text: item.name,
  //                     );
  //                   }).toList(),
  //                 ),
  //               ),
  //               const SizedBox(
  //                 width: 8,
  //               ),
  //               DSTouchable(
  //                 onPress: () {
  //                   print('more');
  //                 },
  //                 child: Icon(
  //                   Icons.clear_all,
  //                   size: 15,
  //                   color: DSColors.black9,
  //                 ),
  //               ),
  //               const SizedBox(
  //                 width: 8,
  //               ),
  //             ],
  //           ),
  //         ],
  //       ),
  //     );
  //   });
  // }
}
