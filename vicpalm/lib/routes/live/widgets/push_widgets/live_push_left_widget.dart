import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_get_file_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_products_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'live_push_more_widget.dart';

import 'dart:ui';

import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///
class LivePushLeftWidget extends GetView<LivePushController> {
  ///
  LivePushLeftWidget({Key? key}) : super(key: key);

  ///  上下文
  final _context = Get.context!.obs;

  ///  上下文
  BuildContext get context => _context.value;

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
}
