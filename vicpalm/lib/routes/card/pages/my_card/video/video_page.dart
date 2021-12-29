import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/router/observer.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/all_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/shopping_panel_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/card_icon_show.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/placard/placard_commodity_item.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/ali_player.dart';
import 'package:com_weclubbing_vicpalm/widgets/ali_player/ali_player_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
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

  /// 显示模块
  final CardIconShow? show;

  /// 编辑回调
  final Function? editCallBack;

  /// 删除回调
  final Function? delCallBack;

  /// 打电话回调
  final Function? callUpCallBack;

  /// 分享回调
  final Function? shareCallBack;

  /// 卡片分享
  final Function? cardShareCallBack;

  /// 企业回调
  final Function? companyCallBack;

  /// 名片商城回调
  final Function? clerkMallCallBack;

  /// 构造函数
  const VideoPage({
    this.item,
    this.show,
    this.editCallBack,
    this.delCallBack,
    this.callUpCallBack,
    this.shareCallBack,
    this.cardShareCallBack,
    this.companyCallBack,
    this.clerkMallCallBack,
    Key? key,
  }) : super(key: key);

  @override
  _VideoPageState createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage>
    with WidgetsBindingObserver, RouteAware {
  /// 控制器
  final _otherCardDetailsController = Get.find<OtherCardDetailsController>();

  /// 名片商城控制器
  final _shoppingPanelController = Get.find<ShoppingPanelController>();

  /// 阿里云播放器控制器
  AliPlayerController? _controller;

  /// 第一帧封面
  String? _snapshot;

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
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routerObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void didUpdateWidget(VideoPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.item?.videoUrl != null) {
      _controller?.setUrl(widget.item!.videoUrl!);
    }
  }

  @override
  void didPushNext() {
    _controller?.pause();
  }

  @override
  void didPopNext() {
    _controller?.play();
  }

  @override
  void dispose() {
    _controller?.dispose();
    routerObserver.unsubscribe(this);
    super.dispose();
  }

  /// 编辑/删除
  final editOrDeleteList = <DSActionSheetItem>[
    DSActionSheetItem(name: '编辑名片', color: DSColors.blue),
    DSActionSheetItem(name: '删除名片', color: DSColors.red),
  ];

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

  /// icon列表
  Widget handleIconList() {
    final iconList = <Map<String, Object>>[];

    if (widget.show != null) {
      if (widget.show!.isEditBtn) {
        iconList.add(<String, Object>{
          "icon": Icons.more_horiz,
          "onTap": () {
            handleEditOrDelete();
          },
        });
      }
      if (widget.show!.isShare) {
        iconList.add(<String, Object>{
          "icon": Icons.contact_phone_sharp,
          "onTap": () {
            if (widget.cardShareCallBack != null) {
              widget.cardShareCallBack!();
            }
          },
        });
      }
      if (widget.show!.isPhone) {
        iconList.add(<String, Object>{
          "icon": Icons.smartphone_sharp,
          "onTap": () {
            if (widget.callUpCallBack != null) {
              widget.callUpCallBack!();
            }
          },
        });
      }
      if (widget.show!.isShare) {
        iconList.add(<String, Object>{
          "icon": Icons.screen_share_rounded,
          "onTap": () {
            if (widget.shareCallBack != null) {
              widget.shareCallBack!();
            }
          },
        });
      }
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: iconList.asMap().keys.map((index) {
        return DSTouchable(
          onPress: () {
            /// 暂停播放
            // _controller!.pause();
            // widget.aliPlayerController?.pause();
            final onTap = iconList[index]['onTap'] as Function();
            onTap();
          },
          child: Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Colors.black12,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Icon(
              iconList[index]["icon"] as IconData,
              size: 22,
              color: DSColors.white,
            ),
          ),
        );
      }).toList(),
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
        } else if (index == 1) {
          if (widget.delCallBack != null) {
            widget.delCallBack!();
          }
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: PageWidget(
        backgroundColor: DSColors.black,
        showAppBar: false,
        body: Stack(
          children: [
            Container(
              child: _controller != null
                  ? AliPlayer(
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
                    )
                  : Container(
                      alignment: Alignment.center,
                      child: Text(
                        "视频加载失败",
                        style: context.t14.color_ffffff(context),
                      ),
                    ),
            ),
            operationLayer(),
          ],
        ),
      ),
    );
  }
}
