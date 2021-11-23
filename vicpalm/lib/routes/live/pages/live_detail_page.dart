import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_detail_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_play_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

@GetXRouteGetPage(name: LivePageKeys.LiveDetailPage, binding: LiveDetailBinding)

///直播详情
class LiveDetailPage extends StatelessWidget {
  /// 构造
  LiveDetailPage({Key? key}) : super(key: key);

  ///  直播详情控制器
  final liveDetailController = Get.find<LiveDetailController>();

  ///  直播控制器
  final livePlayController = Get.find<LivePlayController>();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    liveDetailController.roomId = livePlayController.chatroomInfo.id ?? "";
    liveDetailController.getFollow(
        code: livePlayController.merchantInfo.merchant?.code ?? "");

    return Scaffold(
      body: Stack(
        children: [
          // 背景
          Container(),
          //APP Bar
          Container(
            color: const Color.fromRGBO(50, 107, 204, 1),
            width: size.width,
            height: size.height * 208 / 812,
            alignment: Alignment.topLeft,
            padding: const EdgeInsets.only(top: 40),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.only(left: 12),
                  child: DSTouchable(
                    onPress: () {
                      Get.back<dynamic>();
                    },
                    child: Icon(Icons.arrow_back_ios,
                        size: 20, color: DSColors.white),
                  ),
                ),
                Text("直播详情", style: context.t17.fw500.color_white(context)),
                const SizedBox(width: 12),
              ],
            ),
          ),
          // 头部
          Positioned(
            top: 131,
            child: headerShow(size, context),
          ),
          // 头像
          Positioned(
            top: 98,
            left: (size.width - 68) / 2,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12.0),
              child: Image.network(
                livePlayController.merchantInfo.merchant?.headimg ?? "",
                width: 68,
                height: 68,
                fit: BoxFit.fill,
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.only(top: 300),
            padding: const EdgeInsets.only(top: 12),
            width: size.width,
            height: size.height - 230,
            color: DSColors.green,
            child: Container(),
            // child: item("img", "name", "time", 1, context, "40", size),
          ),
          // Positioned(
          //   top: 294,
          //   child: Container(
          //     width: size.width,
          //     height: size.height - 230,
          //     color: DSColors.green,
          //     // child: item("img", "name", "time", 1, context, "40", size),
          //   ),
          // ),
        ],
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
      height: 170,
      width: size.width - 40,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: Container()),
              Image.network(
                "https://oss.vicpalm.com/static/weclubbing/checkin/img/${livePlayController.merchantInfo.merchant?.merchantType}/icon.png",
                height: 17,
                width: 55,
              ),
            ],
          ),
          Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.only(top: 40),
            child: Text(
              livePlayController.merchantInfo.merchant?.name ?? "",
              overflow: TextOverflow.ellipsis,
              softWrap: true,
              style: context.t15.fw600,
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
                  livePlayController.merchantInfo.merchant?.tagName ?? "",
                  style: context.t11.color_black_50(context),
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(7, 3, 7, 2),
                margin: const EdgeInsets.only(top: 9),
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(8.0)),
                    color: DSColors.black26),
                child: Obx(() => Text(
                      liveDetailController.count == 0
                          ? ""
                          : "${liveDetailController.count}关注",
                      style: context.t11.color_black_50(context),
                    )),
              )
            ],
          ),
          Container(
            padding: const EdgeInsets.only(top: 24, bottom: 21),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                DSTouchable(
                  onPress: () {
                    livePlayController.collect();
                  },
                  child: Row(
                    children: [
                      Obx(
                        () => Icon(
                            livePlayController
                                        .merchantInfo.merchant?.isFavorites ==
                                    0
                                ? Icons.star_outline
                                : Icons.star_outlined,
                            size: 20),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        livePlayController.merchantInfo.merchant?.isFavorites ==
                                0
                            ? "收藏"
                            : "已收藏",
                        style: context.t12,
                      )
                    ],
                  ),
                ),
                DSTouchable(
                  onPress: () {
                    launch(
                        "tel:${livePlayController.merchantInfo.merchant?.phone}");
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
                    Get.toNamed<dynamic>(CompanyPageKeys.companyDetailsPage,
                        arguments:
                            livePlayController.merchantInfo.merchant?.code ??
                                "");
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

  ///  直播列表
  Widget liveList(BuildContext context) {
    return Container(
        margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
        decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(8.0)),
            color: Colors.white),
        width: MediaQuery.of(context).size.width - 24,
        child: Container());
  }
}

///  item
Widget item(String img, String name, String time, int live,
    BuildContext context, String? count, Size size) {
  return Container(
    height: 88,
    width: size.width - 24,
    padding: const EdgeInsets.all(12.0),
    decoration: BoxDecoration(
      color: DSColors.white,
      borderRadius: BorderRadius.circular(12.0),
    ),
    child: Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8.0),
          child: DSImage.network(img, width: 64, height: 64),
        ),
        const SizedBox(width: 12),
        Column(
          children: [
            Text(name, style: context.t14.black),
            const SizedBox(height: 4),
            live == 0
                ? Text(time)
                : Row(
                    children: [
                      Text("直播中", style: context.t13.color_2e6dff(context)),
                      const Icon(Icons.monochrome_photos),
                    ],
                  ),
            const SizedBox(height: 4),
            Row(
              children: [
                if (live == 1)
                  Text("$count人观看", style: context.t11.color_858c96(context)),
                Expanded(child: Container()),
                Container(
                  height: 20,
                  width: 56,
                  padding: const EdgeInsets.only(bottom: 12, right: 12),
                  decoration: BoxDecoration(
                      color: DSColors.main_color_blue,
                      borderRadius: BorderRadius.circular(10.0),
                      border: Border.all(color: DSColors.main_color_blue)),
                  child: Text(
                    live == 1 ? "进入直播" : "查看录播",
                    style: live == 1
                        ? context.t11.color_white(context)
                        : context.t11.color_2e6dff(context),
                  ),
                ),
              ],
            ),
          ],
        )
      ],
    ),
  );
}
