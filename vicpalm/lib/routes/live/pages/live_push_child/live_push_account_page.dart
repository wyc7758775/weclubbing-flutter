import 'dart:convert';

import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_account_manage_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_video_manage_entity.dart';

import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

/// 直播-主播端-预播管理
@GetXRouteGetPage(
    name: LivePageKeys.LiveAccountManage, binding: LivePushBinding)
class LivePushAccountManagePage extends StatefulWidget {
  ///
  const LivePushAccountManagePage({Key? key}) : super(key: key);

  @override
  _LivePushAccountManagePageState createState() =>
      _LivePushAccountManagePageState();
}

class _LivePushAccountManagePageState extends State<LivePushAccountManagePage>
    with WidgetsBindingObserver {
  /// 控制器
  final _livePushController = Get.find<LivePushController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
        titleText: '未审核金额',
      ),
      body: _getContent(context),
    );
  }

  Widget _getContent(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: DSList<LivePushAccountManageList>.list(
            refreshable: true,
            itemBuilder: _itemBuilder,
            requestNetworkData: _livePushController.getRequestAccountManage,
          ),
        ),
        // const IMChatSendWidget(),
      ],
    );
  }

  Widget _itemBuilder(LivePushAccountManageList item, int index) {
    return Container(
      // color: Colors.yellow,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 0,
          horizontal: 0,
        ),
        child: DSCellGroup(
          border: false,
          children: [
            DSCell(
              leftIconWidget: _imageLeft(item),
              titleWidget: _titleContent(item),
              onPress: () => _handlePress(item, index),
            ),
          ],
        ),
      ),
    );
  }

  Widget _imageLeft(LivePushAccountManageList item) {
    String imageurl = _getGoodsImage(item);
    return Container(
      decoration: BoxDecoration(
        color: CustomTheme.gray_3,
        borderRadius: BorderRadius.circular(
          CustomTheme.borderWidthBase * 20,
        ),
      ),
      clipBehavior: Clip.hardEdge,
      child: imageurl != null
          ? DSImage.network(
              imageurl,
              width: 40,
              height: 40,
            )
          : null,
    );
  }

  String _getGoodsImage(LivePushAccountManageList item) {
    String _image = '';
    try {
      if (item.relationType == "relation_type_customer_order") {
        if (item.picture != null) {
          final Map _goodsImages = json.decode(
            item.picture.toString(),
          ) as Map;
          final images = (_goodsImages["illustration"] ??
              _goodsImages["longPicture"]) as List?;
          _image =
              images != null && images.isNotEmpty ? images[0].toString() : "";
        }
      } else if (item.picture != null && item.picture!.isNotEmpty) {
        _image = item.picture.toString();
      }
    } catch (_) {}
    return _image;
  }

  Widget _titleContent(LivePushAccountManageList item) {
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

  Widget _getTitle(LivePushAccountManageList item) {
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

  void _handlePress(LivePushAccountManageList item, int index) {
    // Get.toNamed<void>(
    //   IMPageKeys.imChatDetail,
    //   arguments: IMChatDetailPageProps(
    //     id: item.groupId!,
    //     type: EMConversationType.GroupChat,
    //   ),
    // );
  }
}
