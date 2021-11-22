import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/all_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/card_common_type_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/edit_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/shopping_panel_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/festival/play_music_item_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/festival/translate_container_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/shopping_panel_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/customize_pop_ups_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_plugin_record/flutter_plugin_record.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/all_details_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// create by 韦斌 on 2021/7/23 11:01
/// 说明: 贺卡名片
@GetXRouteGetPage(
  name: CardPageKeys.festival,
  binding: AllDetailsBinding,
)
class FestivalPage extends StatefulWidget {
  /// item 数据项
  final CardInfoResponseData? item;

  /// 页面类型
  final CardJumpType type;

  /// 编辑回调
  final Function? editCallBack;

  /// 删除回调
  final Function? delCallBack;

  /// 名片商城回调
  final Function? clerkMallCallBack;

  /// 构造函数
  const FestivalPage({
    Key? key,
    this.item,
    this.type = CardJumpType.card,
    this.editCallBack,
    this.delCallBack,
    this.clerkMallCallBack,
  }) : super(key: key);

  @override
  _FestivalPageState createState() => _FestivalPageState();
}

class _FestivalPageState extends State<FestivalPage>
    with SingleTickerProviderStateMixin {
  /// 控制器
  final _otherCardDetailsController = Get.find<OtherCardDetailsController>();

  final _shoppingPanelController = Get.find<ShoppingPanelController>();

  /// 音频录制
  FlutterPluginRecord recordPlugin = FlutterPluginRecord();

  /// 动画控制器
  late AnimationController _animationController;

  ///  页面类型,card,名片详情,edit,编辑
  final type = CardJumpType.card.obs;

  /// 名片展示数据
  final _cardDetails = CardInfoResponseData().obs;

  /// 标题栏
  late AppBar appBar;

  /// 是否是正面
  final _isBack = true.obs;

  /// 编辑/删除
  final editOrDeleteList = <DSActionSheetItem>[
    DSActionSheetItem(name: '编辑名片', color: DSColors.blue),
    DSActionSheetItem(name: '删除名片', color: DSColors.red),
  ];

  @override
  void initState() {
    super.initState();
    // _cardDetails(widget.item);
    // type(Get.arguments["type"]! as CardJumpType);
    //
    // if (type.value == CardJumpType.card) {
    //   Future.delayed(Duration.zero, () {
    //     _otherCardDetailsController.getCardDetails().then((value) {
    //       if (value != null) {
    //         _cardDetails(value.cardDetails);
    //       }
    //     });
    //   });
    // } else {
    //   _cardDetails(Get.arguments["params"] as CardInfoResponseData);
    // }

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();

    recordPlugin.initRecordMp3();

    recordPlugin.responsePlayStateController.listen((data) {
      if (data.playState == "complete") {
        recordPlugin.playByPath(
          widget.item!.bgmUrl!,
          "url",
        );
      }
    });

    if (widget.item?.bgmUrl != null) {
      recordPlugin.playByPath(
        widget.item!.bgmUrl!,
        "url",
      );
    }
  }

  /// icon点击处理栏
  Widget iconView() {
    final List<IconData> iconList = [
      Icons.contact_phone_sharp,
      Icons.smartphone_sharp,
      Icons.screen_share_rounded,
      Icons.shopping_bag_outlined,
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: iconList.asMap().keys.map((index) {
        return DSTouchable(
          onPress: () {
            if (index == 0) {
              _isBack(!_isBack.value);
            } else if (index == 1) {
              handlePhonePanel();
            } else if (index == 2) {
              handleSharingPanelView();
            } else if (index == 3) {
              // handleShoppingPanel();
              // handleMallGoods();
              if (widget.clerkMallCallBack != null) {
                widget.clerkMallCallBack!();
              }
            }
          },
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
            child: Icon(
              iconList[index],
              color: Colors.white,
            ),
          ),
        );
      }).toList(),
    );
  }

  /// 点击翻转视图
  Widget pressFlipView() {
    return DSButton(
      onPress: () {
        _isBack(!_isBack.value);
      },
      text: "点击翻转",
    );
  }

  /// 头像
  Widget avatarView() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: DSColors.white,
          width: 3,
        ),
        borderRadius: BorderRadius.circular(100),
      ),
      child: widget.item?.headimg != null
          ? ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: DSImage.network(
                widget.item?.headimg ?? "",
                width: 80,
                height: 80,
                fit: BoxFit.fill,
              ),
            )
          : Container(),
    );
  }

  /// 列表item视图
  Widget listItemView({String? title, String? text}) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 40,
      ),
      padding: const EdgeInsets.only(
        bottom: 10,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: DSColors.color_EE,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title ?? '--',
          ),
          const SizedBox(
            width: 10,
          ),
          Expanded(
            child: Text(
              text ?? '--',
            ),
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
          // if (widget.editCallBack != null) {
          //   widget.editCallBack!();
          // }
          _animationController.stop();
          recordPlugin.stopPlay();
          Get.toNamed<dynamic>(CardPageKeys.chooseCardTemplate)!
              .then((dynamic value) {
            recordPlugin.playByPath(
              widget.item!.bgmUrl!,
              "url",
            );
            _animationController.repeat();
          });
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

  /// 分享面板
  void handleSharingPanelView() {
    late DSOverlayFutureFunc cancel;
    cancel = DSActionSheet.show(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DSGrid(
            scrollable: true,
            showScrollBar: false,
            scrollableLineNum: 10,
            children: List<DSGridItem>.filled(
              10,
              DSGridItem(
                text: "文字",
                icon: DSIcons.photoO,
                onPress: () {
                  cancel();
                },
                onLongPress: () {
                  cancel();
                },
              ),
            ),
          ),
          const DSDivider(),
          DSGrid(
            scrollable: true,
            showScrollBar: false,
            scrollableLineNum: 10,
            children: List<DSGridItem>.filled(
              10,
              DSGridItem(
                text: "文字",
                icon: DSIcons.photoO,
                onPress: () {},
                onLongPress: () {},
              ),
            ),
          ),
        ],
      ),
      titleText: '分享名片',
      cancelText: '取消',
      fullWidth: true,
    );
  }

  /// 购物面板
  void handleShoppingPanel() {
    showBarModalBottomSheet<dynamic>(
      expand: true,
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => const ShoppingPanelPage(),
    );
  }

  /// 处理商品弹出
  void handleMallGoods() {
    CustomizePopUpsPage.popUps(
      builder: (DSOverlayFutureFunc cancel) {
        return SafeArea(
          bottom: false,
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
            child: SizedBox(
              height: MediaQuery.of(context).size.height / 1.5,
              child: const ShoppingPanelPage(),
            ),
          ),
        );
      },
    );
  }

  /// 编辑和保存按钮
  Widget editAndSaveView() {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: DSCommonStyles.spacingMd,
      ),
      child: Row(
        children: [
          DSTouchable(
            onPress: () {
              Navigator.pop(context);
            },
            child: Container(
              height: 45,
              padding: EdgeInsets.symmetric(
                horizontal: DSCommonStyles.spcingLg,
              ),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: DSColors.primaryColor,
                borderRadius: BorderRadius.circular(DSCommonStyles.borderLg),
              ),
              child: const Text(
                "返回编辑",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ),
          SizedBox(
            width: DSCommonStyles.spcingLg,
          ),
          Expanded(
            child: DSTouchable(
              onPress: () async {
                Get.put(EditCardController()).handleData().then((value) {
                  if (value) {
                    Get.back<dynamic>();
                    Get.back<dynamic>();
                    Get.back<dynamic>(result: "refresh");
                  }
                });
              },
              child: Container(
                height: 45,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: DSColors.primaryColor,
                  borderRadius: BorderRadius.circular(DSCommonStyles.borderLg),
                ),
                child: const Text(
                  "保存",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget getTemp() {
  //   return Stack(
  //     children: [
  //       Image.network(
  //         CardCommon.longImage,
  //         fit: BoxFit.cover,
  //         width: MediaQuery.of(context).size.width,
  //         height: MediaQuery.of(context).size.height,
  //       ),
  //       SafeArea(
  //         child: Column(
  //           children: [
  //             appBar = AppBar(
  //               elevation: 0,
  //               backgroundColor: Colors.transparent,
  //               title: const Text(
  //                 "智能名片",
  //                 style: TextStyle(
  //                   fontSize: 16,
  //                 ),
  //               ),
  //               actions: [
  //                 if (_otherCardDetailsController.info["type"] == "card")
  //                   GestureDetector(
  //                     onTap: () {},
  //                     child: Container(
  //                       alignment: Alignment.center,
  //                       padding: const EdgeInsets.only(
  //                         right: 16,
  //                       ),
  //                       child: DSTouchable(
  //                         onPress: handleEditOrDelete,
  //                         child: Text(
  //                           "编辑/删除",
  //                           style: TextStyle(
  //                             color: DSColors.white,
  //                           ),
  //                         ),
  //                       ),
  //                     ),
  //                   )
  //                 else
  //                   const SizedBox(),
  //               ],
  //             ),
  //             Expanded(
  //                 child: SingleChildScrollView(
  //               child: Column(
  //                 children: [
  //                   IntrinsicHeight(
  //                     child: Stack(
  //                       alignment: Alignment.topCenter,
  //                       children: [
  //                         Positioned(
  //                           left: 0,
  //                           right: 0,
  //                           top: 0,
  //                           bottom: 0,
  //                           child: Image.network(
  //                             _otherCardDetailsController
  //                                     .otherCardDetails.cardDetails?.boxUrl ??
  //                                 "",
  //                           ),
  //                         ),
  //                         Container(
  //                           padding: EdgeInsets.only(top: 50),
  //                           color: Colors.blue,
  //                           child: Column(
  //                             children: [
  //                               Container(
  //                                 height: 100,
  //                                 color: Colors.yellow,
  //                               ),
  //                               Container(
  //                                 height: 100,
  //                                 color: Colors.blueGrey,
  //                               ),
  //                               Container(
  //                                 height: 100,
  //                                 color: Colors.yellow,
  //                               ),
  //                               Container(
  //                                 height: 100,
  //                                 color: Colors.blueGrey,
  //                               ),
  //                               Container(
  //                                 height: 100,
  //                                 color: Colors.yellow,
  //                               ),
  //                               Container(
  //                                 height: 100,
  //                                 color: Colors.blueGrey,
  //                               ),
  //                               Container(
  //                                 height: 100,
  //                                 color: Colors.yellow.withAlpha(10),
  //                               ),
  //                               Container(
  //                                 height: 100,
  //                                 color: Colors.blueGrey,
  //                               ),
  //                               Container(
  //                                 height: 100,
  //                                 color: Colors.yellow,
  //                               ),
  //                               Container(
  //                                 height: 100,
  //                                 color: Colors.blueGrey,
  //                               ),
  //                             ],
  //                           ),
  //                         ),
  //                         avatarViews(),
  //                         Positioned(
  //                           top: 0,
  //                           right: 0,
  //                           child: Icon(Icons.music_note),
  //                         )
  //                       ],
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             )),
  //             editAndSaveView(),
  //           ],
  //         ),
  //       ),
  //       // PlayMusicItemPage(),
  //     ],
  //   );
  // }

  /// 大背景图片
  Widget bigBgView() {
    return widget.item?.bgskinUrl != null
        ? DSImage.network(
            widget.item?.bgskinUrl ?? "",
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            fit: BoxFit.cover,
          )
        : const SizedBox();
  }

  /// 正面
  Widget frontView() {
    return Column(
      children: [
        IntrinsicHeight(
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              /// 主要信息
              Padding(
                padding: const EdgeInsets.only(
                  top: 40,
                ),
                child: Stack(
                  children: [
                    if (widget.item?.boxUrl != null)
                      DSImage.network(
                        widget.item?.boxUrl ?? "",
                        fit: BoxFit.contain,
                        width: MediaQuery.of(context).size.width,
                        // height: MediaQuery.of(context).size.height,
                      )
                    else
                      const SizedBox(),
                    Padding(
                      padding: const EdgeInsets.only(top: 40),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    widget.item?.name ?? "",
                                    style: const TextStyle(
                                      fontSize: 20,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  Text(
                                    widget.item?.position ?? "",
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 10,
                                ),
                                child: Text(
                                  widget.item?.merchantName ?? "",
                                  style: const TextStyle(
                                    color: Colors.blue,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          DSImage.network(
                            widget.item?.imgUrl ?? "",
                            // widget.item?.imgUrl ?? CardCommon.imgUrlTwo,
                            width: MediaQuery.of(context).size.width - 200,
                            height: MediaQuery.of(context).size.width - 200,
                            fit: BoxFit.fill,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15,
                            ),
                            child: Text(
                              widget.item?.blessing ?? "",
                              maxLines: 2,
                              style: const TextStyle(
                                height: 2,
                              ),
                            ),
                          ),
                          pressFlipView(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              /// 头像
              avatarView(),
            ],
          ),
        ),

        /// icon列表视图
        iconView(),
      ],
    );
  }

  /// 反面
  Widget backView() {
    return Column(
      children: [
        IntrinsicHeight(
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              /// 主要信息
              Padding(
                padding: const EdgeInsets.only(
                  top: 40,
                ),
                child: Stack(
                  children: [
                    if (widget.item?.boxUrl != null)
                      DSImage.network(
                        widget.item?.boxUrl ?? "",
                        fit: BoxFit.contain,
                        width: MediaQuery.of(context).size.width,
                        // height: MediaQuery.of(context).size.height,
                      )
                    else
                      const SizedBox(),
                    Padding(
                      padding: const EdgeInsets.only(top: 40),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    widget.item?.name ?? "",
                                    style: const TextStyle(
                                      fontSize: 20,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  Text(
                                    widget.item?.position ?? "",
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 10,
                                ),
                                child: Text(
                                  widget.item?.merchantName ?? "",
                                  style: TextStyle(
                                    color: DSColors.blue,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          listItemView(
                            title: "电话",
                            text: widget.item?.phone,
                          ),
                          listItemView(
                            title: "微信",
                            text: widget.item?.wx,
                          ),
                          listItemView(
                            title: "地址",
                            text: widget.item?.merchantAddr,
                          ),
                          listItemView(
                            title: "签名",
                            text: widget.item?.signature,
                          ),
                          pressFlipView(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              /// 头像
              avatarView(),
            ],
          ),
        ),

        /// icon列表视图
        iconView(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // return getTemp();

    return Scaffold(
      body: Stack(
        children: [
          /// 大背景图片
          bigBgView(),
          SafeArea(
            child: Column(
              children: [
                /// 标题栏
                appBar = AppBar(
                  elevation: 0,
                  backgroundColor: Colors.transparent,
                  title: const Text(
                    "智能名片",
                    style: TextStyle(
                      fontSize: 16,
                    ),
                  ),
                  actions: [
                    if (widget.type == CardJumpType.card)
                      Container(
                        alignment: Alignment.center,
                        padding: const EdgeInsets.only(
                          right: 16,
                        ),
                        child: DSTouchable(
                          onPress: handleEditOrDelete,
                          child: Text(
                            "编辑/删除",
                            style: TextStyle(
                              color: DSColors.white,
                            ),
                          ),
                        ),
                      )
                    else
                      const SizedBox(),
                  ],
                ),

                /// 中间旋转体部分
                Expanded(
                  child: SingleChildScrollView(
                    child: Stack(
                      children: [
                        Obx(() {
                          return TranslateContainerPage(
                            isTranslate: _isBack.value,
                            frontView: frontView(),
                            backView: backView(),
                          );
                        }),
                      ],
                    ),
                  ),
                ),

                /// 底部预览保存按钮
                if (widget.type == CardJumpType.edit) editAndSaveView(),
              ],
            ),
          ),

          Positioned(
            top: MediaQuery.of(context).padding.top +
                appBar.preferredSize.height,
            right: 20,
            child: widget.item?.bgmUrl != null
                ? DSTouchable(
                    onPress: () {
                      if (_animationController.isAnimating) {
                        _animationController.stop();
                      } else {
                        _animationController.repeat();
                      }
                      recordPlugin.pausePlay();
                    },
                    child: RotationTransition(
                      turns: _animationController,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.white,
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(100),
                          color: Colors.deepOrangeAccent,
                        ),
                        child: const Icon(
                          Icons.music_note,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  )
                : Container(),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    recordPlugin.stopPlay();
    recordPlugin.dispose();
    _animationController.dispose();
    super.dispose();
  }
}
