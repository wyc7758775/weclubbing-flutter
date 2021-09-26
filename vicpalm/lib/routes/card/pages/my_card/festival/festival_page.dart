import 'dart:ui';
import 'dart:math';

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
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/shopping_panel_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/customize_pop_ups_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:get/get.dart';

/// create by 韦斌 on 2021/7/23 11:01
/// 说明: 贺卡名片
@GetXRouteGetPage(
  name: CardPageKeys.festival,
  binding: AllDetailsBinding,
)
class FestivalPage extends StatefulWidget {
  /// 构造函数
  const FestivalPage({Key? key}) : super(key: key);

  @override
  _FestivalPageState createState() => _FestivalPageState();
}

class _FestivalPageState extends State<FestivalPage>
    with SingleTickerProviderStateMixin {
  /// 控制器
  final _otherCardDetailsController = Get.find<OtherCardDetailsController>();

  final _shoppingPanelController = Get.find<ShoppingPanelController>();

  ///  页面类型,card,名片详情,edit,编辑
  final type = CardJumpType.card.obs;

  /// 名片展示数据
  final _cardDetails = CardInfoResponseData().obs;

  /// 标题栏
  late AppBar appBar;

  /// 动画控制器
  late AnimationController _animationController;

  /// 正面动画
  late Animation<double> _animation;

  /// 背面动画
  late Animation<double> _animation1;

  /// 是否是正面
  bool isBack = false;

  final isPlayMusic = true.obs;

  /// 编辑/删除
  final editOrDeleteList = <DSActionSheetItem>[
    DSActionSheetItem(name: '编辑名片', color: DSColors.blue),
    DSActionSheetItem(name: '删除名片', color: DSColors.red),
  ];

  @override
  void initState() {
    super.initState();
    type(Get.arguments["type"]! as CardJumpType);

    if (type.value == CardJumpType.card) {
      _otherCardDetailsController.getCardDetails().then((value) {
        if (value != null) {
          _cardDetails(value.cardDetails);
        }
      });
    } else {
      _cardDetails(Get.arguments["params"] as CardInfoResponseData);
    }

    _animationController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..addListener(() {
        setState(() {});
      });

    _animation = Tween(begin: 0.0, end: pi / 2).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.5),
      ),
    );

    _animation1 = Tween(begin: -pi / 2, end: 0.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.5, 1.0),
      ),
    );
  }

  /// 变换模板
  Widget transformMethodView({double? animation, Widget? widget}) {
    return Transform(
      transform: Matrix4.identity()..rotateY(animation ?? 0.0),
      alignment: FractionalOffset.center,
      child: widget,
    );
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
              handleOnPressFlip();
            } else if (index == 1) {
              handlePhonePanel();
            } else if (index == 2) {
              handleSharingPanelView();
            } else if (index == 3) {
              // handleShoppingPanel();
              handleMallGoods();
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
      onPress: handleOnPressFlip,
      text: "点击翻转",
    );
  }

  /// 处理点击翻转事件
  void handleOnPressFlip() {
    _animationController.stop();
    if (isBack) {
      _animationController.reverse();
    } else {
      _animationController.forward();
    }
    isBack = !isBack;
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
      child: Obx(
        () {
          if (_cardDetails.value.headimg != null) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: Image.network(
                _cardDetails.value.headimg ?? "",
                width: 80,
                height: 80,
                fit: BoxFit.fill,
              ),
            );
          } else {
            return Container();
          }
        },
      ),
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
          DSText(
            data: title ?? '--',
          ),
          const SizedBox(
            width: 10,
          ),
          Expanded(
            child: DSText(
              data: text ?? '--',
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
          Get.toNamed<dynamic>(CardPageKeys.chooseCardTemplate);
          isPlayMusic(false);
        } else if (index == 1) {
          DSDialog.show(
            titleText: '提示',
            messageText: '是否要删除该名片',
            onConfirm: () {
              Navigator.of(context).pop();
            },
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
          name: '呼叫 ${_cardDetails.value.phone}',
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
              child: const DSText(
                data: "返回编辑",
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
              onPress: () {
                Get.put(EditCardController()).handleData();
              },
              child: Container(
                height: 45,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: DSColors.primaryColor,
                  borderRadius: BorderRadius.circular(DSCommonStyles.borderLg),
                ),
                child: const DSText(
                  data: "保存",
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
  //                         child: DSText(
  //                           data: "编辑/删除",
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
    return _cardDetails.value.bgskinUrl != null
        ? Image.network(
            _cardDetails.value.bgskinUrl ?? "",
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
                    if (_cardDetails.value.boxUrl != null)
                      Image.network(
                        _cardDetails.value.boxUrl ?? "",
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
                                  DSText(
                                    data: _cardDetails.value.name,
                                    style: const TextStyle(
                                      fontSize: 20,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  DSText(
                                    data: _cardDetails.value.position,
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 10,
                                ),
                                child: DSText(
                                  data: _cardDetails.value.merchantName,
                                  style: const TextStyle(
                                    color: Colors.blue,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Image.network(
                            _cardDetails.value.imgUrl ?? CardCommon.imgUrlTwo,
                            width: MediaQuery.of(context).size.width - 200,
                            height: MediaQuery.of(context).size.width - 200,
                            fit: BoxFit.fill,
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 15,
                            ),
                            child: DSText(
                              data:
                                  "签名: 快乐似神仙,快乐似神仙,快乐似神仙,快乐似神仙,快乐似神仙,,快乐似神仙,快乐似神仙,快乐似神仙,快乐似神仙,快乐似神仙,",
                              maxLines: 2,
                              style: TextStyle(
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
                    if (_cardDetails.value.boxUrl != null)
                      Image.network(
                        _cardDetails.value.boxUrl ?? "",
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
                                  DSText(
                                    data: _cardDetails.value.name,
                                    style: const TextStyle(
                                      fontSize: 20,
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  DSText(
                                    data: _cardDetails.value.position,
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                  top: 10,
                                ),
                                child: DSText(
                                  data: _cardDetails.value.merchantName,
                                  style: TextStyle(
                                    color: DSColors.blue,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          listItemView(
                              title: "电话", text: _cardDetails.value.phone),
                          listItemView(
                              title: "微信", text: _cardDetails.value.wx),
                          listItemView(
                              title: "地址",
                              text: _cardDetails.value.merchantAddr),
                          listItemView(
                              title: "签名", text: _cardDetails.value.signature),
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

    print('print 20:15: ${isPlayMusic.value}');

    return Scaffold(
      body: Obx(() {
        return Stack(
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
                      if (type.value == CardJumpType.card)
                        Container(
                          alignment: Alignment.center,
                          padding: const EdgeInsets.only(
                            right: 16,
                          ),
                          child: DSTouchable(
                            onPress: handleEditOrDelete,
                            child: DSText(
                              data: "编辑/删除",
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
                          transformMethodView(
                            animation: _animation.value,
                            widget: frontView(),
                          ),
                          transformMethodView(
                            animation: _animation1.value,
                            widget: backView(),
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// 底部预览保存按钮
                  if (type.value == CardJumpType.edit) editAndSaveView(),
                ],
              ),
            ),
            Positioned(
              top: MediaQuery.of(context).padding.top +
                  appBar.preferredSize.height,
              right: 20,
              child: _cardDetails.value.bgmUrl != null
                  ? PlayMusicItemPage(
                      isPlays: isPlayMusic.value,
                      url: _cardDetails.value.bgmUrl ?? "",
                      callBack: (v) {
                        print('print 20:09: ${v}');
                      },
                    )
                  : Container(),
            ),
          ],
        );
      }),
    );
    // return SizedBox.expand(
    //   child: Obx(
    //     () => Container(
    //       decoration: BoxDecoration(
    //         color: Colors.white,
    //         image: DecorationImage(
    //           image: NetworkImage(
    //             _otherCardDetailsController
    //                     .otherCardDetails.cardDetails?.bgskinUrl ??
    //                 "",
    //           ),
    //           fit: BoxFit.cover,
    //         ),
    //       ),
    //       child: Scaffold(
    //         backgroundColor: Colors.transparent,
    //         appBar: appBar = AppBar(
    //           elevation: 0,
    //           backgroundColor: Colors.transparent,
    //           title: const Text(
    //             "智能名片",
    //             style: TextStyle(
    //               fontSize: 16,
    //             ),
    //           ),
    //           actions: [
    //             if (_otherCardDetailsController.info["type"] == "card")
    //               GestureDetector(
    //                 onTap: () {},
    //                 child: Container(
    //                   alignment: Alignment.center,
    //                   padding: const EdgeInsets.only(
    //                     right: 16,
    //                   ),
    //                   child: DSTouchable(
    //                     onPress: handleEditOrDelete,
    //                     child: DSText(
    //                       data: "编辑/删除",
    //                       style: TextStyle(
    //                         color: DSColors.white,
    //                       ),
    //                     ),
    //                   ),
    //                 ),
    //               )
    //             else
    //               const SizedBox(),
    //           ],
    //         ),
    //         body: Padding(
    //           padding: EdgeInsets.only(
    //             bottom: MediaQuery.of(context).padding.bottom,
    //           ),
    //           child: Column(
    //             children: [
    //               Expanded(
    //                 child: SingleChildScrollView(
    //                   child: Container(
    //                     color: Colors.purple,
    //                     child: Column(
    //                       children: [
    //                         Stack(
    //                           // alignment: Alignment.center,
    //                           children: [
    //                             transformMethodView(
    //                               animation: _animation.value,
    //                               widget: Column(
    //                                 // mainAxisAlignment: MainAxisAlignment.center,
    //                                 children: [
    //                                   Container(
    //                                     width:
    //                                         MediaQuery.of(context).size.width -
    //                                             40,
    //                                     height: MediaQuery.of(context)
    //                                             .size
    //                                             .height -
    //                                         MediaQueryData.fromWindow(window)
    //                                             .padding
    //                                             .top -
    //                                         MediaQueryData.fromWindow(window)
    //                                             .padding
    //                                             .bottom -
    //                                         appBar.preferredSize.height -
    //                                         110,
    //                                     decoration: BoxDecoration(
    //                                       image: DecorationImage(
    //                                         image: NetworkImage(
    //                                           _otherCardDetailsController
    //                                                   .otherCardDetails
    //                                                   .cardDetails
    //                                                   ?.boxUrl ??
    //                                               "",
    //                                         ),
    //                                         fit: BoxFit.fitHeight,
    //                                       ),
    //                                     ),
    //                                     child: Stack(
    //                                       // clipBehavior: Clip.none,
    //                                       alignment: Alignment.center,
    //                                       children: [
    //                                         Padding(
    //                                           padding: const EdgeInsets.only(
    //                                             top: 50,
    //                                           ),
    //                                           child: Column(
    //                                             mainAxisAlignment:
    //                                                 MainAxisAlignment
    //                                                     .spaceAround,
    //                                             children: [
    //                                               Column(
    //                                                 children: [
    //                                                   Row(
    //                                                     mainAxisAlignment:
    //                                                         MainAxisAlignment
    //                                                             .center,
    //                                                     crossAxisAlignment:
    //                                                         CrossAxisAlignment
    //                                                             .end,
    //                                                     children: [
    //                                                       DSText(
    //                                                         data: _otherCardDetailsController
    //                                                             .otherCardDetails
    //                                                             .cardDetails
    //                                                             ?.name,
    //                                                         style:
    //                                                             const TextStyle(
    //                                                           fontSize: 20,
    //                                                         ),
    //                                                       ),
    //                                                       const SizedBox(
    //                                                         width: 10,
    //                                                       ),
    //                                                       DSText(
    //                                                         data: _otherCardDetailsController
    //                                                             .otherCardDetails
    //                                                             .cardDetails
    //                                                             ?.position,
    //                                                       ),
    //                                                     ],
    //                                                   ),
    //                                                   Padding(
    //                                                     padding:
    //                                                         const EdgeInsets
    //                                                             .only(
    //                                                       top: 10,
    //                                                     ),
    //                                                     child: DSText(
    //                                                       data: _otherCardDetailsController
    //                                                           .otherCardDetails
    //                                                           .cardDetails
    //                                                           ?.merchantName,
    //                                                       style:
    //                                                           const TextStyle(
    //                                                         color: Colors.blue,
    //                                                       ),
    //                                                     ),
    //                                                   ),
    //                                                 ],
    //                                               ),
    //                                               Image.network(
    //                                                 _otherCardDetailsController
    //                                                         .otherCardDetails
    //                                                         .cardDetails
    //                                                         ?.imgUrl ??
    //                                                     CardCommon.imgUrlTwo,
    //                                                 width:
    //                                                     MediaQuery.of(context)
    //                                                             .size
    //                                                             .width -
    //                                                         200,
    //                                                 height:
    //                                                     MediaQuery.of(context)
    //                                                             .size
    //                                                             .width -
    //                                                         200,
    //                                                 fit: BoxFit.fill,
    //                                               ),
    //                                               const Padding(
    //                                                 padding:
    //                                                     EdgeInsets.symmetric(
    //                                                   horizontal: 15,
    //                                                 ),
    //                                                 child: DSText(
    //                                                   data:
    //                                                       "签名: 快乐似神仙,快乐似神仙,快乐似神仙,快乐似神仙,快乐似神仙,,快乐似神仙,快乐似神仙,快乐似神仙,快乐似神仙,快乐似神仙,",
    //                                                   maxLines: 2,
    //                                                   style: TextStyle(
    //                                                     height: 2,
    //                                                   ),
    //                                                 ),
    //                                               ),
    //                                               pressFlipView(),
    //                                             ],
    //                                           ),
    //                                         ),
    //                                         // avatarView(),
    //                                       ],
    //                                     ),
    //                                   ),
    //                                   // iconView(),
    //                                 ],
    //                               ),
    //                             ),
    //                             transformMethodView(
    //                               animation: _animation1.value,
    //                               widget: Column(
    //                                 mainAxisAlignment: MainAxisAlignment.center,
    //                                 children: [
    //                                   Container(
    //                                     width:
    //                                         MediaQuery.of(context).size.width -
    //                                             40,
    //                                     height: MediaQuery.of(context)
    //                                             .size
    //                                             .height -
    //                                         MediaQueryData.fromWindow(window)
    //                                             .padding
    //                                             .top -
    //                                         MediaQueryData.fromWindow(window)
    //                                             .padding
    //                                             .bottom -
    //                                         appBar.preferredSize.height -
    //                                         110,
    //                                     decoration: BoxDecoration(
    //                                       // color: Colors.green,
    //                                       image: DecorationImage(
    //                                         image: NetworkImage(
    //                                           _otherCardDetailsController
    //                                                   .otherCardDetails
    //                                                   .cardDetails
    //                                                   ?.boxUrl ??
    //                                               "",
    //                                         ),
    //                                         fit: BoxFit.fitHeight,
    //                                       ),
    //                                     ),
    //                                     child: Stack(
    //                                       // clipBehavior: Clip.none,
    //                                       alignment: Alignment.center,
    //                                       children: [
    //                                         Padding(
    //                                           padding: const EdgeInsets.only(
    //                                             top: 50,
    //                                           ),
    //                                           child: Column(
    //                                             mainAxisAlignment:
    //                                                 MainAxisAlignment
    //                                                     .spaceAround,
    //                                             children: [
    //                                               Column(
    //                                                 children: [
    //                                                   Row(
    //                                                     mainAxisAlignment:
    //                                                         MainAxisAlignment
    //                                                             .center,
    //                                                     crossAxisAlignment:
    //                                                         CrossAxisAlignment
    //                                                             .end,
    //                                                     children: [
    //                                                       DSText(
    //                                                         data: _otherCardDetailsController
    //                                                             .otherCardDetails
    //                                                             .cardDetails
    //                                                             ?.name,
    //                                                         style:
    //                                                             const TextStyle(
    //                                                           fontSize: 20,
    //                                                         ),
    //                                                       ),
    //                                                       const SizedBox(
    //                                                         width: 10,
    //                                                       ),
    //                                                       DSText(
    //                                                         data: _otherCardDetailsController
    //                                                             .otherCardDetails
    //                                                             .cardDetails
    //                                                             ?.position,
    //                                                       ),
    //                                                     ],
    //                                                   ),
    //                                                   Padding(
    //                                                     padding:
    //                                                         const EdgeInsets
    //                                                             .only(
    //                                                       top: 10,
    //                                                     ),
    //                                                     child: DSText(
    //                                                       data: _otherCardDetailsController
    //                                                           .otherCardDetails
    //                                                           .cardDetails
    //                                                           ?.merchantName,
    //                                                       style: TextStyle(
    //                                                         color:
    //                                                             DSColors.blue,
    //                                                       ),
    //                                                     ),
    //                                                   ),
    //                                                 ],
    //                                               ),
    //                                               listItemView(
    //                                                   title: "电话",
    //                                                   text:
    //                                                       _otherCardDetailsController
    //                                                           .otherCardDetails
    //                                                           .cardDetails
    //                                                           ?.phone),
    //                                               listItemView(
    //                                                   title: "微信",
    //                                                   text:
    //                                                       _otherCardDetailsController
    //                                                           .otherCardDetails
    //                                                           .cardDetails
    //                                                           ?.wx),
    //                                               listItemView(
    //                                                   title: "地址",
    //                                                   text:
    //                                                       _otherCardDetailsController
    //                                                           .otherCardDetails
    //                                                           .cardDetails
    //                                                           ?.merchantAddr),
    //                                               listItemView(
    //                                                   title: "签名",
    //                                                   text:
    //                                                       _otherCardDetailsController
    //                                                           .otherCardDetails
    //                                                           .cardDetails
    //                                                           ?.signature),
    //                                               pressFlipView(),
    //                                             ],
    //                                           ),
    //                                         ),
    //                                         avatarView(),
    //                                       ],
    //                                     ),
    //                                   ),
    //                                   iconView(),
    //                                 ],
    //                               ),
    //                             ),
    //                             const Positioned(
    //                               top: 0,
    //                               right: 20,
    //                               child: PlayMusicItemPage(),
    //                             ),
    //                           ],
    //                         ),
    //                       ],
    //                     ),
    //                   ),
    //                 ),
    //               ),
    //               editAndSaveView(),
    //             ],
    //           ),
    //         ),
    //       ),
    //     ),
    //   ),
    // );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}
