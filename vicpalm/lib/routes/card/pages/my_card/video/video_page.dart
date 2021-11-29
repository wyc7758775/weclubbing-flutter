import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/all_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/shopping_panel_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/video_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/placard/placard_commodity_item.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/shopping_panel_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/customize_pop_ups_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/share_card_page.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/ali_player.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/ali_player_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:video_player/video_player.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/all_details_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// create by 韦斌 on 2021/7/30 15:13
/// 说明: 视频名片
@GetXRouteGetPage(name: CardPageKeys.video, binding: AllDetailsBinding)
class VideoPage extends StatefulWidget {
  /// item 数据项
  final CardInfoResponseData? item;

  /// 编辑回调
  final Function? editCallBack;

  /// 删除回调
  final Function? delCallBack;

  /// 名片商城回调
  final Function? clerkMallCallBack;

  /// 构造函数
  const VideoPage({
    this.item,
    this.editCallBack,
    this.delCallBack,
    this.clerkMallCallBack,
    Key? key,
  }) : super(key: key);

  @override
  _VideoPageState createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage> {
  VideoPlayerController? _videoPlayerController;

  AliPlayerController? _controller;

  String? _snapshot;

  ///
  final _otherCardDetailsController = Get.find<OtherCardDetailsController>();

  final _shoppingPanelController = Get.find<ShoppingPanelController>();

  @override
  void initState() {
    super.initState();

    Future.delayed(Duration.zero, () {
      _otherCardDetailsController.getBrowseByClerkIds();
    });

    if ((widget.item?.videoUrl ?? "").isNotEmpty) {
      _controller = AliPlayerController(
        url: widget.item!.videoUrl!,
        autoPlay: true,
        looping: true,
      );
      _snapshot = OssHelper.snapshotVideo(_controller!.url);
      setState(() {});
    }

    // Future.delayed(Duration.zero, () {
    //   _otherCardDetailsController.getBrowseByClerkIds();
    // });
    // _videoPlayerController = VideoPlayerController.network(
    //   widget.item?.videoUrl ??
    //       ""
    //           'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
    // )..initialize().then((_) {
    //     /// 确保在视频初始化后显示第一帧，甚至在按下播放按钮之前。
    //     setState(() {});
    //
    //     _videoPlayerController!.play();
    //   });
    // Future.delayed(Duration.zero, () {
    //   _otherCardDetailsController.getCardDetails().then((value) {
    //     _videoPlayerController = VideoPlayerController.network(
    //         widget.item?.cardDetails?.videoUrl ?? ""
    //         // 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
    //         )
    //       ..initialize().then((_) {
    //         /// 确保在视频初始化后显示第一帧，甚至在按下播放按钮之前。
    //         setState(() {});
    //
    //         _videoPlayerController!.play();
    //       });
    //
    //     // _videoPlayerController.setLooping(true);
    //   });
    // });
  }

  // @override
  // void didUpdateWidget(VideoPage oldWidget) {
  //   super.didUpdateWidget(oldWidget);
  //   if ((widget.item?.videoUrl ?? "").isNotEmpty) {
  //     if (widget.item?.videoUrl != oldWidget.item?.videoUrl) {
  //       _controller = AliPlayerController(
  //         url: widget.item!.videoUrl!,
  //         autoPlay: true,
  //         looping: true,
  //       );
  //       _snapshot = OssHelper.snapshotVideo(_controller!.url);
  //       setState(() {});
  //     }
  //   }
  // }

  /// 编辑/删除
  final editOrDeleteList = <DSActionSheetItem>[
    DSActionSheetItem(name: '编辑名片', color: DSColors.blue),
    DSActionSheetItem(name: '删除名片', color: DSColors.red),
  ];

  /// 分享名片
  Widget shareCardView(DSOverlayFutureFunc cancel) {
    return SafeArea(
      child: ShareCardPage(
        headimg: widget.item?.headimg,
        name: widget.item?.name,
        position: widget.item?.position,
        phone: widget.item?.phone,
        wx: widget.item?.wx,
        merchantName: widget.item?.merchantName,
        merchantAddr: widget.item?.merchantAddr,
        onPhonePress: handlePhonePanel,
        onShareCard: () async {
          await cancel();
        },
      ),
    );
  }

  ///
  Widget peopleView() {
    if ((_otherCardDetailsController.browseRecord).isNotEmpty) {
      return Container(
        height: 30,
        // color: Colors.red,
        child: Stack(
          children: List.generate(
            _otherCardDetailsController.browseRecord.length >= 6
                ? 7
                : _otherCardDetailsController.browseRecord.length,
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
                  child: DSImage.network(
                    _otherCardDetailsController.browseRecord[index].headimg ??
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

    return Container();
  }

  /// 处理icon点击事件
  void handleIconTap({int? index}) {
    if (index == 0) {
      handleEditOrDelete();
    } else if (index == 1) {
      CustomizePopUpsPage.popUps(builder: shareCardView);
    } else if (index == 2) {
      handlePhonePanel();
    } else if (index == 3) {}
  }

  /// icon列表
  Widget handleIconList() {
    final List<IconData> iconList = [
      Icons.more_horiz,
      Icons.contact_phone_sharp,
      Icons.smartphone_sharp,
      Icons.screen_share_rounded,
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: iconList.asMap().keys.map((index) {
        return DSTouchable(
          onPress: () {
            handleIconTap(index: index);
          },
          child: Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.black12,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Icon(
              iconList[index],
              size: 22,
              color: DSColors.white,
            ),
          ),
        );
      }).toList(),
    );
  }

  /// 处理商品弹出
  void handleMallGoods() {
    CardMallPopup.show();
    // CustomizePopUpsPage.popUps(
    //   builder: (DSOverlayFutureFunc cancel) {
    //     return SafeArea(
    //       bottom: false,
    //       child: ClipRRect(
    //         borderRadius: const BorderRadius.only(
    //           topLeft: Radius.circular(10),
    //           topRight: Radius.circular(10),
    //         ),
    //         child: SizedBox(
    //           height: MediaQuery.of(context).size.height / 1.5,
    //           child: const ShoppingPanelPage(),
    //         ),
    //       ),
    //     );
    //   },
    // );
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
          // Container(
          //   height: 45,
          //   // color: Colors.orange,
          //   color: Colors.black.withAlpha(22),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //     children: [
          //       Icon(
          //         Icons.arrow_back_ios,
          //         color: DSColors.white,
          //       ),
          //       DSText(
          //         data: "视频名片",
          //         style: TextStyle(
          //           color: DSColors.white,
          //         ),
          //       ),
          //       const Icon(
          //         Icons.arrow_back_ios,
          //         color: Colors.transparent,
          //       ),
          //     ],
          //   ),
          // ),
          Column(
            children: [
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
                  Obx(() {
                    return peopleView();
                  }),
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
                            child: Text(
                              "已有${widget.item?.hot ?? 0}人浏览",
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
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: MediaQuery.of(context).size.width - 100,
                height: 100,
                padding: const EdgeInsets.all(10),
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  widget.item?.blessing ?? "",
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: DSColors.white,
                  ),
                ),
              ),
              Obx(
                () => _otherCardDetailsController.isShowMerchandiseItem &&
                        _shoppingPanelController.cardMallGoodsList.isNotEmpty
                    ? DSTouchable(
                        onPress: () {
                          // handleMallGoods();
                          if (widget.clerkMallCallBack != null) {
                            widget.clerkMallCallBack!();
                          }
                        },
                        child: Container(
                          width: MediaQuery.of(context).size.width - 100,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            color: DSColors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: PlacardCommodityItem(
                            item: _shoppingPanelController.cardMallGoodsList[0],
                          ),
                        ),
                      )
                    : Container(),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Flexible(
                    flex: 3,
                    child: DSTouchable(
                      onPress: () {
                        if (_shoppingPanelController
                            .cardMallGoodsList.isEmpty) {
                          DSToast.show(text: "该商家没有发布商品!");
                          return;
                        }
                        _otherCardDetailsController.isShowMerchandiseItem =
                            !_otherCardDetailsController.isShowMerchandiseItem;
                      },
                      child: Icon(
                        Icons.shopping_bag_outlined,
                        size: 50,
                        color: DSColors.white,
                      ),
                    ),
                  ),
                  Flexible(
                    flex: 3,
                    child: handleIconList(),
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
          if (widget.editCallBack != null) {
            widget.editCallBack!();
          }
          _controller!.pause();
        } else if (index == 1) {
          if (widget.delCallBack != null) {
            widget.delCallBack!();
          }
        }
      },
    );
  }

  /// 电话面板
  void handlePhonePanel() {
    DSActionSheet.show(
      actions: <DSActionSheetItem>[
        DSActionSheetItem(
          name: '呼叫 ${widget.item?.phone}',
          color: DSColors.blue,
        ),
      ],
      cancelText: '取消',
      fullWidth: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    print('print 16:20: ${widget.item?.videoUrl}');

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: PageWidget(
        backgroundColor: DSColors.black,
        showAppBar: false,
        body: Stack(
          children: [
            DSTouchable(
              onPress: () {
                if (_videoPlayerController != null) {
                  _videoPlayerController!.value.isPlaying
                      ? _videoPlayerController!.pause()
                      : _videoPlayerController!.play();
                  setState(() {});
                }
              },
              child: AliPlayer(
                controller: _controller!,
                allowFullScreen: false,
                showControlsBottomBar: false,
                deviceOrientationsOnEnterFullScreen: const [
                  DeviceOrientation.landscapeLeft,
                  DeviceOrientation.landscapeRight,
                ],
                deviceOrientationsAfterFullScreen: const [
                  DeviceOrientation.portraitUp,
                ],
                firstFrameImage: _snapshot,
              ),
              // child: _videoPlayerController == null
              //     ? Container()
              //     : Center(
              //         child: _videoPlayerController!.value.isInitialized
              //             ? AliPlayer(
              //                 controller: _controller!,
              //                 allowFullScreen: false,
              //                 deviceOrientationsOnEnterFullScreen: const [
              //                   DeviceOrientation.landscapeLeft,
              //                   DeviceOrientation.landscapeRight,
              //                 ],
              //                 deviceOrientationsAfterFullScreen: const [
              //                   DeviceOrientation.portraitUp,
              //                 ],
              //                 firstFrameImage: _snapshot,
              //               )
              //             : Container(),
              //       ),
            ),
            operationLayer(),
            // Positioned(
            //   top: (MediaQuery.of(context).size.height - 5) / 2,
            //   left: (MediaQuery.of(context).size.width - 5) / 2,
            //   child: DSTouchable(
            //     onPress: () {
            //       setState(() {
            //         _videoPlayerController.value.isPlaying
            //             ? _videoPlayerController.pause()
            //             : _videoPlayerController.play();
            //       });
            //     },
            //     child: Container(
            //       padding: EdgeInsets.all(10),
            //       decoration: BoxDecoration(
            //         color: DSColors.black.withOpacity(0.5),
            //         borderRadius: BorderRadius.circular(100),
            //       ),
            //       child: Icon(
            //         _videoPlayerController.value.isPlaying
            //             ? Icons.pause
            //             : Icons.play_arrow,
            //         color: DSColors.white,
            //       ),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _videoPlayerController?.dispose();

    _controller?.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(VideoPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    _controller?.setUrl(widget.item!.videoUrl!);
  }
}
