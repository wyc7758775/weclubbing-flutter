import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/router/observer.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/alert_dialogs.dart';
import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_play_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_get_file_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_products_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/paly_widgets/live_not_network.dart';
import 'package:com_weclubbing_vicpalm/routes/live/widgets/paly_widgets/live_play_stack.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:com_weclubbing_vicpalm/routes/wb_socket/utils/types.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/index.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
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

  // 定义事件
  dynamic subscription;
  // 网络提示
  String _stateText = "";

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routerObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void initState() {
    super.initState();
    initData();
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

    // 网络状态监听
    subscription = Connectivity()
        .onConnectivityChanged
        .listen((ConnectivityResult result) {
      // WIFI网络
      if (result == ConnectivityResult.wifi) {
        _stateText = "当前为WIFI网络";
        // 移动网络
      } else if (result == ConnectivityResult.mobile) {
        _stateText = "当前为手机网络";
        // 没有网络
      } else {
        _stateText = "当前没有网络";
        DSPopup.show(
            child: LiveNotNetWork(
          cancel: () {
            Get.back<dynamic>();
            Get.back<dynamic>();
          },
          refresh: () {
            DSToast.show(text: "refresh");
          },
        ));
      }
      DSToast.show(text: _stateText);
    });
  }

  @override
  void dispose() {
    super.dispose();
    //路由监听
    routerObserver.unsubscribe(this);
    // 消毁组件
    subscription.cancel();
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
                controls: LivePlayStack(),
              );
            },
          );
        }
        return Container();
      }),
    );
  }
}
