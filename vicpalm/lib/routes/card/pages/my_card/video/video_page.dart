import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/all_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/video_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/placard/placard_commodity_item.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:video_player/video_player.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/7/30 15:13
/// 说明: 视频名片
@GetXRouteGetPage(name: CardPageKeys.video, binding: AllDetailsBinding)
class VideoPage extends StatefulWidget {
  const VideoPage({Key? key}) : super(key: key);

  @override
  _VideoPageState createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage> {
  late VideoPlayerController _videoPlayerController;

  ///
  final _otherCardDetailsController = Get.find<OtherCardDetailsController>();

  @override
  void initState() {
    super.initState();
    _videoPlayerController = VideoPlayerController.network(
        'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4')
      ..initialize().then((_) {
        // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
        setState(() {});
      });
  }

  /// 编辑/删除
  final editOrDeleteList = <DSActionSheetItem>[
    DSActionSheetItem(name: '编辑名片', color: DSColors.blue),
    DSActionSheetItem(name: '删除名片', color: DSColors.red),
  ];

  Widget peopleView() {
    return Container(
      height: 30,
      // color: Colors.red,
      child: Stack(
        children: List.generate(
          7,
          (index) {
            if (index == 6) {
              return Container(
                width: 28,
                height: 28,
                margin: EdgeInsets.only(left: index * 20),
                decoration: BoxDecoration(
                  color: DSColors.color_9E,
                  border: Border.all(
                    color: DSColors.white,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Icon(
                  Icons.more_horiz,
                  color: DSColors.white,
                ),
              );
            }
            return Container(
              margin: EdgeInsets.only(left: index * 20),
              decoration: BoxDecoration(
                border: Border.all(
                  color: DSColors.white,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(100),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Image.network(
                  CardCommon.imgUrlTwo,
                  width: 26,
                  height: 26,
                  fit: BoxFit.cover,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  /// 操作层
  Widget operationLayer() {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQueryData.fromWindow(window).padding.top,
        left: 16,
        right: 16,
        bottom: MediaQueryData.fromWindow(window).padding.bottom,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            children: [
              // Container(
              //   height: 45,
              //   // color: Colors.orange,
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //     children: [
              //       Icon(
              //         Icons.arrow_back_ios,
              //         color: DSColors.white,
              //       ),
              //       DSText(
              //         data: "海报名片",
              //         style: TextStyle(
              //           color: DSColors.white,
              //         ),
              //       ),
              //       Container(),
              //     ],
              //   ),
              // ),
              Row(
                children: [
                  DSTouchable(
                    onPress: () {
                      // Navigator.pop(context);
                      Get.back<dynamic>();
                    },
                    child: const Padding(
                      padding: EdgeInsets.only(
                        right: 10,
                      ),
                      child: Icon(
                        Icons.arrow_back_ios,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  peopleView(),
                  Flexible(
                    child: Container(
                      height: 30,
                      margin: const EdgeInsets.symmetric(
                        horizontal: 10,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                      ),
                      decoration: BoxDecoration(
                        color: DSColors.black.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: DSText(
                              data: "已有689999人浏览",
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                              style: TextStyle(
                                color: DSColors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  DSTouchable(
                    onPress: handleEditOrDelete,
                    child: Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.black12,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Icon(
                        Icons.more_horiz,
                        size: 22,
                        color: DSColors.white,
                      ),
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(16, 16, 0, 16),
                margin: EdgeInsets.only(
                  top: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Image.network(
                          CardCommon.imgUrlTwo,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        ),
                        Container(
                          height: 50,
                          padding: const EdgeInsets.only(left: 10),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              DSText(
                                data: "韦斌",
                                style: TextStyle(
                                  fontSize: 16,
                                ),
                              ),
                              DSText(
                                data: "软件开发工程师",
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: const BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(100),
                          bottomLeft: Radius.circular(100),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.account_balance_wallet_outlined,
                            color: DSColors.white,
                          ),
                          DSText(
                            data: "进入企业",
                            style: TextStyle(
                              color: DSColors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: MediaQuery.of(context).size.width - 100,
                height: 100,
                padding: EdgeInsets.all(10),
                margin: EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: DSText(
                  data:
                      "这是私人定制的这是私人定制的这是私人定制的这是私人定制的这是私人定制的这是私人定制的这是私人定制的这是私人定制的这是私人定制的这是私人定制的",
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: DSColors.white,
                  ),
                ),
              ),
              Container(
                width: MediaQuery.of(context).size.width - 100,
                padding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: DSColors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: PlacardCommodityItem(),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Flexible(
                    flex: 3,
                    child: Icon(
                      Icons.shopping_bag_outlined,
                      size: 50,
                      color: DSColors.white,
                    ),
                  ),
                  Flexible(
                    flex: 3,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        DSTouchable(
                          onPress: handleEditOrDelete,
                          child: Container(
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: Colors.black12,
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Icon(
                              Icons.more_horiz,
                              size: 22,
                              color: DSColors.white,
                            ),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: Colors.black12,
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Icon(
                            Icons.contact_phone_sharp,
                            size: 22,
                            color: DSColors.white,
                          ),
                        ),
                        DSTouchable(
                          onPress: handlePhonePanel,
                          child: Container(
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: Colors.black12,
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Icon(
                              Icons.smartphone_sharp,
                              size: 22,
                              color: DSColors.white,
                            ),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: Colors.black12,
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Icon(
                            Icons.screen_share_rounded,
                            size: 22,
                            color: DSColors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 编辑/删除面板
  void handleEditOrDelete() {
    DSActionSheet.show(
      actions: editOrDeleteList,
      cancelText: '取消',
      fullWidth: true,
      onSelect: (item, index) {
        if (index == 0) {
          Get.toNamed<dynamic>(CardPageKeys.chooseCardTemplate);
        } else if (index == 1) {
          DSDialog.show(
            titleText: '提示',
            messageText: '是否要删除该名片',
          );
        }
      },
    );
  }

  /// 电话面板
  void handlePhonePanel() {
    DSActionSheet.show(
      actions: <DSActionSheetItem>[
        DSActionSheetItem(
          name: '呼叫 18593996892',
          color: DSColors.blue,
        ),
      ],
      cancelText: '取消',
      fullWidth: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: Stack(
          children: [
            DSTouchable(
              onPress: () {
                setState(() {
                  _videoPlayerController.value.isPlaying
                      ? _videoPlayerController.pause()
                      : _videoPlayerController.play();
                });
              },
              child: Center(
                child: _videoPlayerController.value.isInitialized
                    ? AspectRatio(
                        aspectRatio: _videoPlayerController.value.aspectRatio,
                        child: VideoPlayer(_videoPlayerController),
                      )
                    : Container(),
              ),
            ),
            operationLayer(),
            Positioned(
              top: (MediaQuery.of(context).size.height - 5) / 2,
              left: (MediaQuery.of(context).size.width - 5) / 2,
              child: DSTouchable(
                onPress: () {
                  setState(() {
                    _videoPlayerController.value.isPlaying
                        ? _videoPlayerController.pause()
                        : _videoPlayerController.play();
                  });
                },
                child: Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: DSColors.black.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Icon(
                    _videoPlayerController.value.isPlaying
                        ? Icons.pause
                        : Icons.play_arrow,
                    color: DSColors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    super.dispose();
  }
}
