import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/router/observer.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/constants/urls.dart';
import 'package:com_weclubbing_vicpalm/routes/base/pages/simple_preview_file.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/apply/apply_request.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/alert_dialogs.dart';
import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_play_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_get_file_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_products_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/live_products_view.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/push_widgets/live_push_chat_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/pages/third_party_pay_popups.dart';
import 'package:com_weclubbing_vicpalm/routes/share/widget/share.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_socket/utils/types.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import 'live_detail_page.dart';

export 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

/// 直播-用户端-播放界面
@GetXRouteGetPage(
  name: LivePageKeys.livePlay,
  binding: LivePlayBinding,
  middlewares: [MustSignIn],
)
class LivePlayPage extends StatefulWidget {
  ///
  const LivePlayPage({Key? key}) : super(key: key);

  @override
  _LivePlayPageState createState() => _LivePlayPageState();
}

class _LivePlayPageState extends State<LivePlayPage>
    with WidgetsBindingObserver, RouteAware {
  ///  控制器
  final controller = Get.find<LivePlayController>();

  ///  专注模式
  final focusModel = false.obs;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routerObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void initState() {
    initData();
    super.initState();
  }

  void initData() async {
    final cancel = DSToast.show(type: DSToastType.loading);
    //URL监听
    ever<String>(controller.urlValue, (v) {
      if (v != "") {
        controller.aliPlayerController = AliPlayerController(
          url: controller.url,
          autoPlay: true,
          looping: true,
        );
      }
    });
    //初始化直播间信息
    await controller.initChatroomInfo(
        id: Get.parameters["userId"] == null ? "" : Get.parameters["userId"]!);
    //初始化商家信息
    await controller.initMerchantInfo(
        code: Get.parameters["code"] == null ? "" : Get.parameters["code"]!);
    // 私密直播间输入密码
    if (controller.chatroomInfo.isPrivate == 1) {
      await cancel();
      String passWord = "";
      showDialog<dynamic>(
          context: Get.context!,
          builder: (BuildContext context) {
            return AlertDialogs(
                actionHidden: true,
                leftText: "忽略",
                view: Container(
                  height: 160,
                  width: 250,
                  alignment: Alignment.center,
                  color: context.color_white,
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      Text('房间密码', style: context.t16.fw500),
                      Container(
                        height: 30,
                        margin: const EdgeInsets.fromLTRB(12, 20, 12, 20),
                        // alignment: Alignment.center,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                                color: context.color_black_50, width: 0.5)),
                        child: TextField(
                          onChanged: (v) {
                            passWord = v;
                          },
                          maxLines: 1,
                          maxLength: 6,
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            contentPadding:
                                const EdgeInsets.symmetric(vertical: 0.0),
                            hintText: '请输入0~6位密码',
                            counterText: "",
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide.none),
                          ),
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            DSTouchable(
                                onPress: () {
                                  Get.back<dynamic>();
                                  Get.back<dynamic>();
                                },
                                child: const Text("忽略")),
                            DSTouchable(
                                onPress: () async {
                                  if (passWord ==
                                      controller.chatroomInfo.password) {
                                    Get.back<dynamic>();
                                    controller.url = await controller.getUrl(
                                        chatroomId:
                                            controller.chatroomInfo.id ?? "");
                                  } else {
                                    DSToast.show(text: '密码错误');
                                  }
                                },
                                child: const Text("确定")),
                          ],
                        ),
                      )
                    ],
                  ),
                ));
          });
    } else {
      controller.url =
          await controller.getUrl(chatroomId: controller.chatroomInfo.id ?? "");
      await cancel();
    }

    // socket 加入群组
    controller.socketController.onStatus((status) {
      if (status == WBSocketStatus.signed) {
        controller.socketController.joinGroup(controller.chatroomInfo.id ?? "");
      }
    });
    //监听文件推送  sid唯一 与上一次不一样才处理 置空商品
    var sid = 0;
    controller.socketController.onFileFromGroup((old, next, json) {
      if (next.textData != null && next.sid != sid) {
        sid = next.sid ?? 0;
        try {
          controller.msg = LivePushGetFileListItem().fromJson(next.textData!);
          controller.products = LivePushProductsList();
        } on Exception catch (e) {
          Logger().debug(
              "LivePushGetFileListItem().fromJson(next.textData!) error",
              error: e);
        }
      }
    });
    // 监听商品推送 sid唯一 与上一次不一样才处理 置空文件
    controller.socketController.onProductFromGroup((old, next, json) {
      if (next.textData != null && next.sid != sid) {
        sid = next.sid ?? 0;
        try {
          controller.products = LivePushProductsList().fromJson(next.textData!);
          controller.msg = LivePushGetFileListItem();
        } on Exception catch (e) {
          Logger().debug("onProductFromGroup error", error: e);
        }
      }
    });
    // 开启socket
    controller.socketController.start();
  }

  @override
  void dispose() {
    //路由监听
    routerObserver.unsubscribe(this);
    super.dispose();
  }

  /// 跳转到下一页
  @override
  void didPushNext() {
    controller.aliPlayerController.pause();
  }

  /// 跳转当前页
  @override
  void didPopNext() {
    controller.aliPlayerController.play();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DSColors.black,
      resizeToAvoidBottomInset: false,
      body: Obx(() {
        if (controller.url != "" && controller.aliPlayerController.url != "") {
          final _snapshot =
              OssHelper.snapshotVideo(controller.aliPlayerController.url);
          return OrientationBuilder(
            builder: (BuildContext context, Orientation orientation) {
              return AliPlayer(
                controller: controller.aliPlayerController,
                // showControls: false,
                deviceOrientationsOnEnterFullScreen: const [
                  DeviceOrientation.landscapeLeft,
                  DeviceOrientation.landscapeRight,
                ],
                deviceOrientationsAfterFullScreen: const [
                  DeviceOrientation.portraitUp,
                ],
                firstFrameImage: _snapshot,
                controls: getStack(),
              );
            },
          );
        }
        return Container();
      }),
    );
  }

  ///  遮罩层
  Widget getStack() {
    return Obx(() => focusModel.value
        ? Stack(
            children: [
              Positioned(
                bottom: 30,
                right: 12,
                child: DSTouchable(
                  onPress: () {
                    focusModel(false);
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
              // gestrue
              //头部
              Positioned(
                top: 12 + MediaQuery.of(context).padding.top,
                left: 12,
                right: 12,
                child: head(),
              ),

              //  底部
              Positioned(bottom: 0, left: 0, right: 0, child: bottom()),
            ],
          ));
  }

  ///  头部
  Widget head() {
    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(
          LivePageKeys.LiveDetailPage,
          arguments: LiveDetailPageProps(
            roomId: controller.chatroomInfo.id!,
            merchantCode: controller.merchantInfo.merchant!.code!,
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 40,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.0),
                    color: Colors.black.withOpacity(0.5)),
                padding: const EdgeInsets.fromLTRB(4, 4, 8, 4),
                child: Row(
                  children: [
                    ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Obx(() {
                          var headUrl = "";
                          if (controller.chatroomInfo.bgUrl != null) {
                            headUrl = controller.chatroomInfo.bgUrl!;
                          } else {
                            if (controller.merchantInfo.merchant != null &&
                                controller.merchantInfo.merchant!.bgUrls !=
                                    null) {
                              headUrl = controller
                                      .merchantInfo.merchant?.bgUrls![0] ??
                                  "";
                            }
                          }
                          return DSImage.network(
                            headUrl,
                            width: 32,
                            height: 32,
                            fit: BoxFit.fill,
                          );
                        })),
                    Container(
                      padding: const EdgeInsets.only(left: 8, right: 24),
                      width: 140,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(() => Text(
                                (controller.chatroomInfo.description == "未设置"
                                        ? controller.chatroomInfo.name
                                        : controller
                                            .chatroomInfo.description) ??
                                    "",
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: context.t14.color_white(context).fw600,
                              )),
                          Obx(() => Text(
                                "${controller.chatroomInfo.affiliationsCount ?? 0}观看",
                                maxLines: 1,
                                overflow: TextOverflow.clip,
                                style: context.t11.color_white(context),
                              )),
                        ],
                      ),
                    ),
                    DSTouchable(
                        onPress: () {
                          controller.merchantInfo.merchant?.isFavorites == 0
                              ? controller.collect()
                              : Get.toNamed<dynamic>(
                                  LivePageKeys.LiveDetailPage,
                                  arguments: LiveDetailPageProps(
                                    roomId: controller.chatroomInfo.id!,
                                    merchantCode:
                                        controller.merchantInfo.merchant!.code!,
                                  ),
                                );
                        },
                        child: Container(
                          width: 48,
                          height: 24,
                          padding: const EdgeInsets.only(top: 4, bottom: 3),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.0),
                            color: DSColors.main_color_blue,
                          ),
                          alignment: Alignment.center,
                          child: Obx(() => Text(
                                controller.merchantInfo.merchant?.isFavorites ==
                                        0
                                    ? "收藏"
                                    : "店铺",
                                style: context.t12.color_white(context),
                              )),
                        )),
                  ],
                ),
              ),
              Expanded(child: Container()),
              DSTouchable(
                onPress: () {
                  //  刷新
                  DSToast.show(text: controller.products.title);
                },
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.black.withOpacity(0.5)),
                  padding: const EdgeInsets.all(6),
                  margin: EdgeInsets.only(
                      right:
                          controller.aliPlayerController.isFullScreen ? 50 : 0),
                  child: DSImage.asset(
                    "assets/images/im/iconReflash@3x.png",
                    width: 20,
                    height: 20,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 40,
            width: 100,
            child: Obx(() {
              return Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  if (controller.url.endsWith('mp4'))
                    Container(
                      height: 18,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: DSColors.color_FF6300,
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                      child: Text(
                        '回放中',
                        style: context.t11.color_white(context),
                      ),
                    ),
                  if (controller.chatroomInfo.isPrivate == 1)
                    DSImage.asset("assets/images/live/icon_private.png",
                        height: 18, width: 43),
                ],
              );
            }),
          )
        ],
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
    // 资料库是否有数据 有就显示功能 没有就不显示
    var widget1 = Container().obs;
    controller
        .getFile(index: 1)
        .then((value) => value.data != null && value.data!.isNotEmpty
            ? widget1(Container(
                child: littleIcon("assets/images/im/icon_database.png", "资料库"),
              ))
            : null);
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
                    // 资料库不为空才有入口
                    Obx(
                      () => DSTouchable(
                        onPress: () {
                          showDatabase();
                        },
                        child: widget1.value,
                      ),
                    ),
                    // 没有身份才显示申请名片入口
                    DSTouchable(
                      onPress: () {
                        Get.toNamed<dynamic>(
                          CardPageKeys.applyCard,
                          arguments: {
                            "item": ApplyRequest(
                                merchantCode:
                                    controller.merchantInfo.merchant?.code ??
                                        "",
                                company:
                                    controller.merchantInfo.merchant?.name ??
                                        ""),
                          },
                        );
                      },
                      child: Obx(() {
                        return controller.merchantInfo.role == "-1"
                            ? littleIcon(
                                "assets/images/im/icon_manager.png", "成为合伙人")
                            : Container();
                      }),
                    ),
                    DSTouchable(
                        onPress: () {
                          Share.shareLive(
                              liveMerchantInfo: controller.merchantInfo,
                              chatroomInfo: controller.chatroomInfo);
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
                  showRedBag();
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
                  focusModel(true);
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

  ///  弹出红包
  void showRedBag() {
    DSPopup.show(
      child: Container(
        height: 300,
        width: MediaQuery.of(Get.context!).size.width,
        decoration: BoxDecoration(
          color: DSColors.white,
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12.0), topRight: Radius.circular(12.0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.all(12.0),
              child: Text("红包", style: context.t17.color_black(context)),
            ),
            Container(
                padding: const EdgeInsets.only(left: 16),
                child: Obx(() {
                  return Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: controller.gift
                          .asMap()
                          .keys
                          .map((e) => DSTouchable(onPress: () {
                                controller.redBagIndex = e;
                              }, child: Obx(() {
                                return Container(
                                  height: 80,
                                  width: 80,
                                  decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(6)),
                                      border: Border.all(
                                          color: e == controller.redBagIndex
                                              ? DSColors.red
                                              : DSColors.white)),
                                  child: redBagIcon(
                                      controller.gift[e].icon ?? "",
                                      ((controller.gift[e].price ?? 0) / 100)
                                          .toString()),
                                );
                              })))
                          .toList());
                })),
            Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: const ThirdPartyPayPopups()),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                DSTouchable(
                  onPress: () {
                    controller.sendGift();
                  },
                  child: Container(
                    height: 28,
                    width: 64,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        color: DSColors.main_color_blue,
                        borderRadius: BorderRadius.circular(14.0)),
                    child: Text(
                      "赠送",
                      style: context.t14.color_white(context),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
              ],
            ),
          ],
        ),
      ),
    );
  }

  ///  资料库弹出
  void showDatabase() {
    DSPopup.show(
      child: Container(
        height: MediaQuery.of(Get.context!).size.height * 574 / 812,
        decoration: BoxDecoration(
          color: DSColors.white.withOpacity(0.4),
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12.0), topRight: Radius.circular(12.0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.all(12.0),
              child: Text("资料库", style: context.t17.color_white(context)),
            ),
            Expanded(
              child: Container(
                margin: const EdgeInsets.only(left: 12, right: 12, bottom: 26),
                child: DSList<LivePushGetFileListItem>.waterfallFlow(
                    waterfallFlowCrossAxisCount: 3,
                    waterfallFlowCrossAxisSpacing: 12,
                    waterfallFlowMainAxisSpacing: 12,
                    dataToJson: (item) => item.toJson(),
                    dataFromJson: (item) =>
                        LivePushGetFileListItem().fromJson(item),
                    requestNetworkData: (int index) async {
                      return controller.getFile(index: index);
                    },
                    itemBuilder: _itemBuilder),
              ),
            ),
          ],
        ),
      ),
    );
  }

  ///  资料库item
  Widget _itemBuilder(LivePushGetFileListItem item, int index) {
    String url = "";
    switch (item.typeId) {
      case "1": //视频类型
        url = "assets/images/estate/video.png";
        break;
      case "2": //图片类型
        url = "assets/images/estate/picture.png";
        break;
      case "3": //文档类型
        item.suffix == "txt" || item.suffix == "rtf"
            ? url = "assets/images/estate/word.png"
            : item.suffix == "pptx"
                ? url = "assets/images/estate/ppt.png"
                : url = "assets/images/estate/${item.suffix}.png";
        break;
      case "4": //音乐类型
        url = "assets/images/estate/music.png";
        break;
      case "5": //3D类型
        url = "assets/images/estate/panorama.png";
        break;
    }
    return DSTouchable(
      onPress: () {
        SimplePreviewFile.open(
          SimplePreviewFileProps(
            title: item.title,
            fileUrl: item.url ?? '',
          ),
        );
        // Get.toNamed<dynamic>(
        //   BasePageKeys.simplePreviewFile,
        //   arguments: SimplePreviewFileProps(
        //     title: item.title,
        //     fileUrl: item.url ?? '',
        //   ),
        // );
      },
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0), color: DSColors.white),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.only(
                top: 32,
                left: 30,
                right: 30,
              ),
              child: DSImage.asset(url, height: 48, width: 48),
            ),
            Container(
              height: 45,
              padding: const EdgeInsets.fromLTRB(6, 16, 6, 4),
              child: Text(
                item.title?.substring(0, item.title?.indexOf('.')) ?? "",
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: context.t12.color_27292b(context),
              ),
            ),
            Container(
              padding: const EdgeInsets.only(left: 8, bottom: 5),
              child: Text(
                DateTime.fromMillisecondsSinceEpoch(item.modifiedTime ?? 0)
                    .format(format: "yyyy.MM.dd"),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.t11.color_858c96(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  ///  红包组件
  Widget redBagIcon(String url, String money) {
    url.startsWith("http")
        ? null
        : url = "${Urls.mediaPrefix}${url.substring(url.indexOf("o") - 1)}";
    return SizedBox(
      height: 80,
      width: 80,
      child: Column(
        children: [
          DSImage.network(url, width: 56, height: 56),
          Text("¥$money", style: context.t12.color_black_50(context)),
        ],
      ),
    );
  }
}
