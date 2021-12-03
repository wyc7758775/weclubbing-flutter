import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/base/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/base/pages/simple_video.dart';
import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_detail_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_play_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_detail_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

/// 路由参数
class LiveDetailPageProps {
  /// 构造
  const LiveDetailPageProps({
    required this.roomId,
    required this.merchantCode,
    this.onStar,
    this.onGotoVideo,
  });

  /// 房间id
  final String roomId;

  /// 商家code
  final String merchantCode;

  /// 收藏回调处理
  final ValueChanged<bool>? onStar;

  /// 录播回调处理
  final VoidCallback? onGotoVideo;
}

/// 直播详情
@GetXRouteGetPage(
  name: LivePageKeys.LiveDetailPage,
  binding: LiveDetailBinding,
  popGesture: false,
)
class LiveDetailPage extends GetView<LiveDetailController> {
  /// 构造
  LiveDetailPage({Key? key}) : super(key: key);

  ///  控制器
  final playController = Get.find<LivePlayController>();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final _headImg = controller.info.merchant?.headimg ?? '';
    final _name = controller.info.merchant?.name ?? '';
    final _liveItem = LiveDetailList()
      ..fileBg = _headImg
      ..fileName = _name;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: DSList<LiveDetailList>.sliver(
        requestNetworkData: controller.getData,
        itemBuilder: (LiveDetailList liveDetailList, int index) {
          return _itemBuilder(context, size, liveDetailList, index);
        },
        sliversBuilder: (_, list) {
          return [
            DSSliverNavBar(
              titleText: '直播详情',
              showSafeArea: true,
              toolbarInactiveIconColor: context.color_white,
              toolbarActiveIconColor: context.color_black,
              toolbarInactiveTextColor: context.color_white,
              toolbarActiveTextColor: context.color_black,
              transparencyFactor: (150 + 180) / 200 + 1,
              background: Stack(
                children: [
                  Container(
                    height: 150 + 180,
                    alignment: Alignment.topLeft,
                    child: Stack(
                      children: [
                        Container(
                          width: size.width,
                          height: 200,
                          color: DSColors.green,
                          child: Obx(() {
                            return controller.info.merchant?.headimg != null ||
                                    controller.info.merchant?.bgUrls![0] != null
                                ? DSImage.network(
                                    controller.info.merchant?.headimg ??
                                        controller.info.merchant?.bgUrls![0] ??
                                        "",
                                    fit: BoxFit.fill,
                                  )
                                : const SizedBox.shrink();
                          }),
                        ),
                        Positioned.fill(
                          child: ClipRect(
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.06),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // 头部
                  Positioned(
                    top: 150,
                    child: headerShow(size, context),
                  ),
                  // 头像
                  Positioned(
                    top: 150 - 68 / 2,
                    left: (size.width - 68) / 2,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Obx(() {
                        return controller.info.merchant?.headimg != null ||
                                controller.info.merchant?.bgUrls![0] != null
                            ? DSImage.network(
                                controller.info.merchant?.headimg ??
                                    controller.info.merchant?.bgUrls![0] ??
                                    "",
                                width: 68,
                                height: 68,
                                fit: BoxFit.fill,
                              )
                            : const SizedBox.shrink();
                      }),
                    ),
                  ),
                ],
              ),
            ),
            SliverToBoxAdapter(
              child: Obx(() {
                _liveItem.fileBg = controller.info.merchant?.headimg ??
                    controller.info.merchant?.bgUrls![0];
                return _itemBuilder(context, size, _liveItem, 0, isLive: true);
              }),
            ),
            list,
          ];
        },
      ),
    );
  }

  ///  头部
  Widget headerShow(Size size, BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(12.0)),
          color: Colors.white),
      height: 180,
      width: size.width - 24,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Expanded(child: Container()),
              Image.network(
                "https://oss.vicpalm.com/static/weclubbing/checkin/img/${controller.info.merchant?.merchantType}/icon.png",
                height: 17,
                width: 55,
                fit: BoxFit.fill,
              ),
            ],
          ),
          Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.only(top: 40),
            child: Text(
              controller.info.merchant?.name ?? "",
              overflow: TextOverflow.ellipsis,
              softWrap: true,
              style: context.t15.fw600,
              maxLines: 1,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 9, right: 7, left: 7),
                padding: const EdgeInsets.fromLTRB(7, 3, 7, 2),
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                    color: DSColors.black26),
                child: Text(
                  controller.info.merchant?.tagName ?? "",
                  style: context.t11.color_black_50(context),
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(7, 3, 7, 2),
                margin: const EdgeInsets.only(top: 9),
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                    color: DSColors.black26),
                child: Obx(
                  () => Text(
                    controller.count == 0 ? "" : "${controller.count}关注",
                    style: context.t11.color_black_50(context),
                  ),
                ),
              )
            ],
          ),
          Container(
            padding: const EdgeInsets.only(top: 24, bottom: 21),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                if (!controller.selfMerchant)
                  DSTouchable(
                    onPress: controller.toggleStart,
                    child: Row(
                      children: [
                        Obx(() {
                          return DSImage.asset(
                              controller.info.merchant?.isFavorites == 0
                                  ? "assets/images/live/icon_collect@3x.png"
                                  : "assets/images/live/icon_collect_complete@3x.png",
                              height: 25,
                              width: 25);
                        }),
                        const SizedBox(width: 4),
                        Obx(
                          () => Text(
                            controller.info.merchant?.isFavorites == 0
                                ? "收藏"
                                : "已收藏",
                            style: context.t12,
                          ),
                        )
                      ],
                    ),
                  ),
                DSTouchable(
                  onPress: () {
                    launch("tel:${controller.info.merchant?.phone}");
                  },
                  child: Row(
                    children: [
                      Image.asset(
                        "assets/images/icon_call.png",
                        width: 20,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        "致电",
                        style: TextStyle(color: DSColors.black6, fontSize: 13),
                      )
                    ],
                  ),
                ),
                DSTouchable(
                  onPress: () {
                    Get.toNamed<dynamic>(
                      CompanyPageKeys.companyDetailsPage,
                      arguments: controller.props.merchantCode,
                    );
                  },
                  child: Row(
                    children: [
                      Image.asset(
                        "assets/images/icon_earth.png",
                        width: 20,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        "企业",
                        style: TextStyle(color: DSColors.black6, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _itemBuilder(
    BuildContext context,
    Size size,
    LiveDetailList item,
    int index, {
    bool isLive = false,
  }) {
    return Container(
      height: 88,
      width: size.width - 24,
      margin: const EdgeInsets.only(right: 12.0, left: 12.0, top: 12.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: DSColors.white,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 64,
            height: 64,
            margin: const EdgeInsets.only(right: 12.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: item.fileBg != null && item.fileBg!.isNotEmpty
                  ? DSImage.network(
                      item.fileBg!,
                      width: 64,
                      height: 64,
                      fit: BoxFit.cover,
                    )
                  : const SizedBox.shrink(),
            ),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isLive
                      ? controller.info.merchant?.name ?? ""
                      : item.fileName ?? "",
                  style: context.t14.color_black(context),
                  maxLines: 1,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Text(
                        isLive
                            ? "${playController.chatroomInfo.affiliationsCount ?? 0}人观看"
                            : "已开播:${DateTime.fromMillisecondsSinceEpoch(int.parse(item.endTime.toString()) * 1000).format(format: "yyyy-MM-dd HH:mm")}",
                        style: context.t12.color_black_50(context),
                        maxLines: 1,
                      ),
                    ),
                    DSTouchable(
                      onPress: () {
                        if (isLive) {
                          Get.back<void>();
                          return;
                        }
                        DSDialog.show(
                            titleText: "提示",
                            titleTextStyle: context.t16.bold,
                            confirmText: "前往",
                            confirmTextStyle: context.t14.color_black(context),
                            contentWidget:
                                const Text("当前正在观看直播中，前往观看录播会关闭当前直播，是否前往?"),
                            onConfirm: () {
                              controller.props.onGotoVideo?.call();
                              Get.toNamed<void>(
                                BasePageKeys.simpleVideo,
                                arguments: SimpleVideoProps(
                                  url: item.videoUrl,
                                  splashUrl: item.fileBg,
                                ),
                              );
                            });
                      },
                      child: Container(
                        height: 20,
                        width: 56,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: DSColors.white,
                          borderRadius: BorderRadius.circular(10.0),
                          border: Border.all(
                            color: DSColors.main_color_blue,
                          ),
                        ),
                        child: Text(
                          isLive ? "进入直播" : "查看录播",
                          style: context.t11.color_2e6dff(context),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
