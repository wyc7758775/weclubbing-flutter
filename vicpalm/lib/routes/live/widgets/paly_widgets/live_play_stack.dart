import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/apply/apply_request.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_play_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_get_file_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_products_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/pages/live_detail_page.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/live_products_view.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/paly_widgets/live_play_database_item.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/push_widgets/live_push_chat_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/share/widget/share.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/popup/popup.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import 'live_play_head.dart';
import 'live_play_red_bag.dart';

///  C端直播遮罩层
class LivePlayStack extends StatelessWidget {
  ///  构造
  LivePlayStack({Key? key}) : super(key: key);

  ///  控制器
  final controller = Get.find<LivePlayController>();

  ///  专注模式
  final _focusModel = false.obs;

  ///  专注模式
  bool get focusModel => _focusModel.value;

  ///  专注模式
  set focusModel(bool value) {
    _focusModel(value);
  }

  ///  分享商家
  final _shareIndex = 0.obs;

  ///
  int get shareIndex => _shareIndex.value;

  ///
  set shareIndex(int value) {
    _shareIndex(value);
  }

  ///  上下文
  final _context = Get.context!.obs;

  ///  上下文
  BuildContext get context => _context.value;

  @override
  Widget build(BuildContext context) {
    return Obx(() => focusModel
        ? Stack(
            children: [
              Positioned(
                bottom: 30,
                right: 12,
                child: DSTouchable(
                  onPress: () {
                    focusModel = !focusModel;
                  },
                  child: Container(
                    width: 32,
                    height: 32,
                    padding: const EdgeInsets.fromLTRB(6, 6, 4, 4),
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      color: DSColors.black.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child:
                        DSImage.asset("assets/images/im/icon_danmaku_on.png"),
                  ),
                ),
              ),
            ],
          )
        : Stack(
            children: [
              // gesTrue
              //头部
              Positioned(
                top: 12 + MediaQuery.of(context).padding.top,
                left: 12,
                right: 12,
                child: head(),
              ),
              //  下半部
              Positioned(bottom: 0, left: 0, right: 0, child: bottom()),
            ],
          ));
  }

  ///  头部
  Widget head() {
    var headUrl = "";
    if (controller.chatroomInfo.bgUrl != null) {
      headUrl = controller.chatroomInfo.bgUrl!;
    } else {
      if (controller.merchantInfo.merchant != null &&
          controller.merchantInfo.merchant!.bgUrls != null) {
        headUrl = controller.merchantInfo.merchant?.bgUrls![0] ?? "";
      }
    }
    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(
          LivePageKeys.LiveDetailPage,
          arguments: LiveDetailPageProps(
            roomId: controller.chatroomInfo.id ?? "",
            merchantCode: controller.merchantInfo.merchant?.code ?? "",
          ),
        );
      },
      child: LivePlayHead(
        headUrl: headUrl,
        isFullScreen: controller.aliPlayerController.isFullScreen,
        replay: controller.url.endsWith('mp4'),
        isCollect: controller.merchantInfo.merchant?.isFavorites == 0,
        count: "${controller.chatroomInfo.affiliationsCount ?? 0}",
        isPrivate: controller.chatroomInfo.isPrivate == 1,
        title: (controller.chatroomInfo.description == "未设置"
                ? controller.chatroomInfo.name
                : controller.chatroomInfo.description) ??
            "",
        refresh: () {
          //刷新
          DSToast.show(text: "shuaxin ${controller.showDatabase}");
        },
        collect: () {
          controller.merchantInfo.merchant?.isFavorites == 0
              ? controller.collect()
              : Get.toNamed<dynamic>(
                  LivePageKeys.LiveDetailPage,
                  arguments: LiveDetailPageProps(
                    roomId: controller.chatroomInfo.id!,
                    merchantCode: controller.merchantInfo.merchant!.code!,
                  ),
                );
        },
      ),
    );
  }

  ///  展示文件
  Widget showFile() {
    if (controller.msg.typeId != null) {
      String url = "";
      switch (controller.msg.typeId) {
        case "1": //视频类型
          url = "assets/images/estate/video.png";
          break;
        case "2": //图片类型
          url = "assets/images/estate/picture.png";
          break;
        case "3": //文档类型
          controller.msg.suffix == "txt" || controller.msg.suffix == "rtf"
              ? url = "assets/images/estate/word.png"
              : controller.msg.suffix == "pptx"
                  ? url = "assets/images/estate/ppt.png"
                  : url = "assets/images/estate/${controller.msg.suffix}.png";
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
                          controller.msg.title?.substring(
                                  0, controller.msg.title?.indexOf(".")) ??
                              "",
                          maxLines: 2,
                          style: context.t12.color_black(context),
                          overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
                Positioned(
                    right: 6,
                    top: 0,
                    child: DSTouchable(
                        onPress: () {
                          controller.msg = LivePushGetFileListItem();
                        },
                        child: Icon(
                          Icons.close,
                          size: 16,
                          color: DSColors.black,
                        )))
              ],
            )),
      );
    }
    return Container();
  }

  ///  展示商品
  Widget showGoods() {
    if (controller.products.code != null) {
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
                      Commons.getGoodsImg(controller.products.fileJson ?? "")[0]
                          .toString(),
                      // width: 90,
                      // height: 90,
                    ),
                  ),
                  Container(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 4, vertical: 5),
                    child: Text(
                      controller.products.title ?? "",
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
                          controller.products.minPriceYuan ?? "",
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
                    Expanded(child: Container()),
                    DSTouchable(
                        onPress: () {
                          controller.products = LivePushProductsList();
                        },
                        child: Icon(
                          Icons.close,
                          size: 16,
                          color: DSColors.white,
                        )),
                  ],
                ),
              )),
        ],
      );
    }
    return Container();
  }

  ///  底部区域
  Widget bottom() {
    return Container(
      width: MediaQuery.of(context).size.width - 12,
      margin: const EdgeInsets.only(left: 12, bottom: 30),
      child: Column(
        children: [
          Row(
            children: [
              //聊天室
              chatroom(),
              Expanded(child: Container()),
              //右侧按钮
              Container(
                margin: const EdgeInsets.only(right: 12),
                child: Column(
                  children: [
                    // 资料库入口 资料库是否有数据 有就显示功能 没有就不显示
                    DSTouchable(
                      onPress: () {
                        DataBase.showDatabase();
                      },
                      child: Obx(() {
                        return controller.showDatabase
                            ? littleIcon(
                                "assets/images/im/icon_database.png", "资料库")
                            : Container();
                      }),
                    ),

                    DSTouchable(
                      onPress: () {
                        Get.toNamed<dynamic>(
                          CardPageKeys.applyCard,
                          arguments: {
                            "item": ApplyRequest(
                              merchantCode:
                                  controller.merchantInfo.merchant?.code ?? "",
                              company:
                                  controller.merchantInfo.merchant?.name ?? "",
                              bNeedAudit: true,
                              parentUserId: controller.chatroomInfo.owner,
                            ),
                          },
                        );
                      },
                      child: Obx(() {
                        return littleIcon(
                            "assets/images/im/icon_manager.png",
                            controller.merchantInfo.role == "-1"
                                ? "成为合伙人"
                                : "已是合伙人");
                      }),
                    ),
                    DSTouchable(
                        onPress: () async {
                          await showDialog<dynamic>(
                              context: context,
                              builder: (BuildContext context) {
                                return Dialog(
                                  alignment: Alignment.topCenter,
                                  backgroundColor:
                                      const Color.fromARGB(255, 246, 244, 245),
                                  insetPadding:
                                      const EdgeInsets.fromLTRB(12, 40, 12, 0),
                                  child: Container(
                                    width: MediaQuery.of(context).size.width,
                                    height: MediaQuery.of(context).size.height *
                                        0.5,
                                    decoration: BoxDecoration(
                                        color: const Color.fromARGB(
                                            255, 246, 244, 245),
                                        borderRadius:
                                            BorderRadius.circular(24.0)),
                                    child: Column(
                                      children: [
                                        Container(
                                          height: 50,
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .width -
                                              24,
                                          alignment: Alignment.center,
                                          color: DSColors.white,
                                          child: Text(
                                            "请选择分享直播间",
                                            style: context.t16.copyWith(
                                                color:
                                                    DSColors.main_color_blue),
                                          ),
                                        ),
                                        Expanded(
                                            child: SingleChildScrollView(
                                                child: dialogBody())),
                                      ],
                                    ),
                                  ),
                                );
                              });

                          Share.shareLive(
                            liveMerchantInfo: controller.merchantInfo,
                            chatroomInfo: controller.chatroomInfo,
                            merchantCode: controller
                                    .merchantList[shareIndex].merchant?.code ??
                                "",
                          );
                        },
                        child: littleIcon(
                            "assets/images/im/icon_videotape.png", "分享")),
                    DSTouchable(
                        onPress: () {
                          shorMore();
                        },
                        child:
                            littleIcon("assets/images/im/icon_more.png", "更多")),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // 底部功能
          Row(
            children: [
              DSTouchable(
                onPress: () {
                  DSPopup.show(
                    child: Container(
                      decoration: BoxDecoration(
                          color: DSColors.white,
                          borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(12),
                              topRight: Radius.circular(12))),
                      height: MediaQuery.of(context).size.height * 0.6,
                      margin: EdgeInsets.only(
                          bottom:
                              MediaQueryData.fromWindow(window).padding.bottom),
                      child: LiveProductsView(),
                    ),
                  );
                },
                child: DSImage.asset("assets/images/im/icon_goods.png",
                    width: 38, height: 38),
              ),
              DSTouchable(
                onPress: () {
                  LivePushChatWidget.show();
                },
                child: Container(
                  width: 129,
                  height: 30,
                  padding: const EdgeInsets.fromLTRB(8, 5, 0, 5),
                  decoration: BoxDecoration(
                    color: DSColors.black.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    "聊点啥吧..",
                    style: context.t14.color_white(context),
                  ),
                ),
              ),
              Expanded(child: Container()),
              DSTouchable(
                onPress: () {
                  LivePushChatWidget.show();
                },
                child: Container(
                  width: 32,
                  height: 32,
                  padding: const EdgeInsets.all(4),
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    color: DSColors.black.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: DSImage.asset("assets/images/im/icon_chat_room.png"),
                ),
              ),
              DSTouchable(
                onPress: () {
                  // 弹出红包
                  LivePlayRedBag().showRedBag();
                },
                child: Container(
                  width: 32,
                  height: 32,
                  padding: const EdgeInsets.all(5),
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    color: DSColors.black.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: DSImage.asset("assets/images/im/iconRedbag.png"),
                ),
              ),
              DSTouchable(
                onPress: () {
                  focusModel = !focusModel;
                },
                child: Container(
                  width: 32,
                  height: 32,
                  padding: const EdgeInsets.fromLTRB(6, 6, 4, 4),
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    color: DSColors.black.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: DSImage.asset("assets/images/im/icon_danmaku_on.png"),
                ),
              ),
              DSTouchable(
                onPress: () {
                  controller.aliPlayerController.isFullScreen
                      ? controller.aliPlayerController.exitFullScreen()
                      : controller.aliPlayerController.enterFullScreen();
                  controller.aliPlayerController.isPlaying
                      ? null
                      : controller.aliPlayerController.play();
                },
                child: Container(
                  width: 32,
                  height: 32,
                  padding: const EdgeInsets.all(5),
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    color: DSColors.black.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: DSImage.asset("assets/images/im/icon_scan.png"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  ///  聊天室
  Widget chatroom() {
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

  ///  右侧功能组件
  Widget littleIcon(String url, String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        children: [
          Container(
            width: 36,
            height: 36,
            padding: const EdgeInsets.all(6),
            margin: const EdgeInsets.only(bottom: 2),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18.0),
                color: Colors.black.withOpacity(0.5)),
            child: DSImage.asset(url),
          ),
          Text(text, style: context.t12.color_white(context)),
        ],
      ),
    );
  }

  ///  弹出更多
  void shorMore() {
    DSPopup.show(
        child: Container(
      height: 100,
      decoration: BoxDecoration(
        color: DSColors.white,
        borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(12.0), topRight: Radius.circular(12.0)),
      ),
      child: DSTouchable(
        onPress: () {
          Get.toNamed<dynamic>(UserPageKeys.promoter, parameters: {
            "code": controller.merchantInfo.merchant?.code ?? ""
          });
        },
        child: Container(
          margin: const EdgeInsets.all(20.0),
          alignment: Alignment.centerLeft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.comment_outlined,
                size: 35,
                color: DSColors.black,
              ),
              Text(
                "投诉",
                style: context.t14.bold,
              ),
            ],
          ),
        ),
      ),
    ));
  }

  ///  分享选择商家dialog
  Widget dialogBody() {
    return Column(
        children: controller.merchantList
            .asMap()
            .entries
            .map((e) => DSTouchable(
                  onPress: () {
                    shareIndex = e.key;
                    Get.back<dynamic>();
                  },
                  child: Obx(() {
                    e.key == shareIndex ? BorderRadius.circular(8) : null;
                    return Container(
                        alignment: Alignment.center,
                        margin: const EdgeInsets.fromLTRB(12, 6, 12, 6),
                        padding: const EdgeInsets.fromLTRB(8, 20, 12, 20),
                        decoration: BoxDecoration(
                          color: DSColors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: e.key != shareIndex
                              ? const Border()
                              : Border.all(color: DSColors.main_color_blue),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(4),
                                  child: DSImage.network(
                                    e.value.merchant?.headimg ?? "",
                                    width: 30,
                                    height: 30,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width:
                                          MediaQuery.of(context).size.width / 2,
                                      child: Text(
                                        e.value.clerk?.merchantName ?? "",
                                        overflow: TextOverflow.ellipsis,
                                        style: context.t14,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 200,
                                      height: 20,
                                      child: Row(
                                        children: [
                                          Flexible(
                                            child: Text(
                                              e.value.clerk?.name ?? "",
                                              overflow: TextOverflow.ellipsis,
                                              style: context.t12
                                                  .color_858c96(context),
                                            ),
                                          ),
                                          if (e.value.clerk?.role != 2)
                                            Container(
                                              margin: const EdgeInsets.only(
                                                  left: 4),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 4),
                                              alignment: Alignment.center,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  border: Border.all(
                                                      color: DSColors
                                                          .color_FF6300)),
                                              child: Text(
                                                // 0 代表合伙人  1 代表事业合伙人
                                                e.value.clerk?.role == 0
                                                    ? "共享合伙人"
                                                    : e.value.clerk?.role == 1
                                                        ? "事业合伙人"
                                                        : "",
                                                style: context.t11
                                                    .color_ff6300(context),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ],
                        ));
                  }),
                ))
            .toList());
  }
}
