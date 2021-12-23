import 'dart:convert';
import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/short_video_page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_short_video_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_get_short_video_list_entity.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/ali_player.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/ali_player_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/live/constants/short_video_page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';

///  视频预览
@GetXRouteGetPage(
  name: LiveShortVideoPageKeys.liveShortVideoPreviewPage,
)
class VoidPreviewPage extends StatefulWidget {
  ///  构造
  const VoidPreviewPage({Key? key}) : super(key: key);

  @override
  _VoidPreviewPageState createState() => _VoidPreviewPageState();
}

class _VoidPreviewPageState extends State<VoidPreviewPage> {
  ///  item
  late LiveGetShortVideoListItem item;

  ///  阿里播放控制器
  late AliPlayerController playController;

  ///  控制器
  final controller = Get.find<LiveStartShortVideoController>();

  String url = "";

  @override
  void initState() {
    super.initState();
    item = Get.arguments as LiveGetShortVideoListItem;
    try {
      final map = json.decode(item.jsonUrl ?? "") as List<dynamic>;
      url = map[0]["value"] as String;
    } on Exception catch (e) {
      Logger().debug("URL 转化失败", error: e);
    }
    if (url != "") {
      playController = AliPlayerController(
          url: url,
          autoPlay: true,
          looping: true,
          playerId: item.id.toString());
    }
  }

  @override
  void dispose() {
    super.dispose();
    playController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DSColors.black,
      body: AliPlayer(
        controller: playController,
        deviceOrientationsOnEnterFullScreen: const [
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ],
        deviceOrientationsAfterFullScreen: const [
          DeviceOrientation.portraitUp,
        ],
        // firstFrameImage: _snapshot,
        controls: getStack(),
      ),
    );
  }

  ///  遮罩层
  Widget getStack() {
    return DSTouchable(
      onPress: () {
        playController.isPlaying
            ? playController.pause()
            : playController.play();
      },
      child: Stack(
        children: [
          //返回键
          Positioned(
              top: 20,
              left: 0,
              child: DSTouchable(
                onPress: () {
                  Get.back<dynamic>();
                },
                child: SizedBox(
                  width: 50,
                  height: 50,
                  child: Icon(
                    Icons.arrow_back_ios,
                    color: DSColors.white,
                    size: 16,
                  ),
                ),
              )),
          Positioned(
              bottom: MediaQueryData.fromWindow(window).padding.bottom + 12,
              left: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommodityItem(orderEvent: item.orderEvent),
                  if (item.title != null)
                    Container(
                      margin: const EdgeInsets.only(top: 20),
                      child: Text(
                        item.title!,
                        style: context.t16.color_white(context),
                      ),
                    ),
                ],
              )),
          Positioned(
              right: 12,
              bottom: MediaQueryData.fromWindow(window).padding.bottom + 12,
              child: delete()),
        ],
      ),
    );
  }

  ///  删除
  Widget delete() {
    return DSTouchable(
      onPress: () {
        DSDialog.show(
            titleText: "温馨提示",
            contentWidget: const Text("删除选中视频?"),
            onConfirm: () {
              controller.shortVoidDelete(id: item.id.toString());
              Get.back<dynamic>(result: true);
            });
      },
      child: Column(
        children: [
          Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: DSColors.black.withOpacity(0.5)),
              child: Icon(Icons.delete, color: DSColors.white)),
          Text("删除", style: context.t14.color_white(context))
        ],
      ),
    );
  }
}

///  商品item
class CommodityItem extends StatelessWidget {
  ///
  const CommodityItem({Key? key, this.orderEvent}) : super(key: key);

  ///
  final LiveGetShortVideoListItemOrderEvent? orderEvent;

  @override
  Widget build(BuildContext context) {
    String headImg = "";
    String? typeCode = orderEvent?.typeCode;
    if (orderEvent?.image != "") {
      headImg = Commons.getGoodsImg(orderEvent?.image)[0].toString();
    }
    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
            parameters: {"code": orderEvent?.code ?? ""});
      },
      child: orderEvent?.code != null
          ? Container(
              width: MediaQuery.of(context).size.width * 0.75,
              height: 80,
              decoration: BoxDecoration(
                color: DSColors.white,
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Row(
                children: [
                  Container(
                    margin: const EdgeInsets.all(5),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: DSImage.network(headImg, width: 75, height: 75),
                    ),
                  ),
                  Expanded(
                      child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),
                      Text(
                        orderEvent?.name ?? "",
                        style: context.t14.color_black(context),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "¥${((orderEvent?.minPrice) ?? 0) / 100}0",
                        style: context.t13.color_red(context),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        typeCode == 'virtual'
                            ? '虚拟商品'
                            : typeCode == 'deposit'
                                ? '定金商品'
                                : typeCode == 'logistics'
                                    ? '物流商品'
                                    : typeCode == 'service'
                                        ? '到店商品'
                                        : typeCode == 'estate'
                                            ? '定金商品'
                                            : "",
                        style:
                            context.t12.copyWith(color: DSColors.color_FFB74D),
                      ),
                    ],
                  ))
                ],
              ),
            )
          : Container(),
    );
  }
}
