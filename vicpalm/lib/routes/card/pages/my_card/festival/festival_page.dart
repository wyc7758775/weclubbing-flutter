import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/all_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/card_common_type_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/edit_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/music_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/shopping_panel_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/sound_player_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/card_icon_show.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/festival/music_play.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/festival/play_music_item_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/festival/translate_container_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:random_string/random_string.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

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

  /// 显示模块
  final CardIconShow? show;

  /// 页面类型
  final CardJumpType type;

  /// 编辑回调
  final Function()? editCallBack;

  /// 删除回调
  final Function? delCallBack;

  /// 打电话回调
  final Function? callUpCallBack;

  /// 分享回调
  final Function? shareCallBack;

  /// 企业回调
  final Function? companyCallBack;

  /// 名片商城回调
  final Function? clerkMallCallBack;

  /// 名片商城回调
  final Function? musicPlayCallBack;

  /// 构造函数
  const FestivalPage({
    Key? key,
    this.item,
    this.show,
    this.type = CardJumpType.card,
    this.editCallBack,
    this.delCallBack,
    this.callUpCallBack,
    this.shareCallBack,
    this.companyCallBack,
    this.clerkMallCallBack,
    this.musicPlayCallBack,
  }) : super(key: key);

  @override
  _FestivalPageState createState() => _FestivalPageState();
}

class _FestivalPageState extends State<FestivalPage>
    with SingleTickerProviderStateMixin {
  final _soundControllerTag = randomNumeric(10);

  /// 控制器
  late CardSoundController _soundController;

  /// 控制器
  final _otherCardDetailsController = Get.find<OtherCardDetailsController>();

  final _shoppingPanelController = Get.find<ShoppingPanelController>();

  /// 音乐控制器
  final _musicPlayController = MusicPlayController();

  /// 动画控制器
  // late AnimationController _animationController;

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
    _soundController = Get.put<CardSoundController>(
      CardSoundController(),
      tag: _soundControllerTag,
    );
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

    // _animationController = AnimationController(
    //   vsync: this,
    //   duration: const Duration(seconds: 5),
    // )..repeat();
    once<bool>(_soundController.isInitValue, (value) {
      if (value && widget.item?.bgmUrl != null) {
        _soundController.start(
          remotePath: widget.item?.bgmUrl,
        );
      }
    });

    MusicController.init();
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
              if (widget.callUpCallBack != null) {
                widget.callUpCallBack!();
              }
              MusicController.stop();
            } else if (index == 2) {
              if (widget.shareCallBack != null) {
                widget.shareCallBack!();
              }
              MusicController.stop();
            } else if (index == 3) {
              if (widget.clerkMallCallBack != null) {
                widget.clerkMallCallBack!();
              }
              MusicController.stop();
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
    final avatarWidth = context.wbSize.copyWith(s2: 80).s2;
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
                width: avatarWidth,
                height: avatarWidth,
                fit: BoxFit.fill,
              ),
            )
          : Container(),
    );
  }

  /// 列表item视图
  Widget listItemView({String? title, String? text}) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: context.wbSize.s12,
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
          if (widget.editCallBack != null) {
            // _animationController.stop();
            // recordPlugin.stopPlay();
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
              Get.back<dynamic>();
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

                    // final cardInfoResponseData = CardInfoResponseData();
                    //
                    // cardInfoResponseData.id = widget.item!.id;
                    //
                    // Get.offNamed<dynamic>(CardPageKeys.cardDetails, arguments: {
                    //   "type": CardJumpType.card,
                    //   "params": cardInfoResponseData,
                    // });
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

  ///
  Widget handleBoxUrlView() {
    if (widget.item?.boxUrl != null) {
      return Image.network(
        widget.item?.boxUrl ?? "",
        // CardCommon.imgUrlOne,
        fit: BoxFit.contain,
        width: MediaQuery.of(context).size.width,
        // height: 200,
        // height: MediaQuery.of(context).size.height,
      );
    } else {
      return const SizedBox();
    }
  }

  /// 正面
  Widget frontView() {
    return Column(
      children: [
        Stack(
          alignment: Alignment.topCenter,
          children: [
            /// 主要信息
            Container(
              // color: Colors.green,
              padding: EdgeInsets.only(top: context.wbSize.copyWith(s2: 40).s2),
              child: LayoutBuilder(
                builder: (
                  BuildContext context,
                  BoxConstraints constraints,
                ) {
                  final width = constraints.maxWidth;
                  final height = width * 1080 / 718;
                  final top = height * (25 + 100) / 1080;
                  final bottom = height * 80 / 1080;
                  final left = width * 33 * 2 / 718;

                  return Stack(
                    children: [
                      handleBoxUrlView(),
                      Positioned(
                        left: left,
                        right: left,
                        top: top,
                        bottom: bottom,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                    style: context.t14.color_primary(context),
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
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                              ),
                              // color: Colors.indigo,
                              child: Text(
                                widget.item?.blessing ?? "",
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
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
                  );
                },
              ),
            ),

            /// 头像
            avatarView(),
          ],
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
        Stack(
          alignment: Alignment.topCenter,
          children: [
            /// 主要信息
            Container(
              // color: Colors.green,
              padding: EdgeInsets.only(top: context.wbSize.copyWith(s2: 40).s2),
              child: LayoutBuilder(
                builder: (
                  BuildContext context,
                  BoxConstraints constraints,
                ) {
                  final width = constraints.maxWidth;
                  final height = width * 1080 / 718;
                  final top = height * (25 + 100) / 1080;
                  final bottom = height * 80 / 1080;
                  final left = width * 33 * 2 / 718;

                  return Stack(
                    children: [
                      handleBoxUrlView(),
                      Positioned(
                        left: left,
                        right: left,
                        top: top,
                        bottom: bottom,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                    style: context.t14.color_primary(context),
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
                  );
                },
              ),
            ),

            /// 头像
            avatarView(),
          ],
        ),

        /// icon列表视图
        iconView(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // 路由监听绑定，仅调用一次
    _soundController.subscribeRouter(context);
    return Scaffold(
      body: Stack(
        children: [
          /// 大背景图片
          bigBgView(),
          Container(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).padding.bottom,
            ),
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
                    if (widget.show?.isEditBtn ?? false)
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
                            // backView: Container(),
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
            right: context.wbSize.s20,
            child: widget.item?.bgmUrl != null
                ? DSTouchable(
                    onPress: () {
                      // if (_animationController.isAnimating) {
                      //   _animationController.stop();
                      // } else {
                      //   _animationController.repeat();
                      // }
                      // MusicController.pause();
                      // if (widget.musicPlayCallBack != null) {
                      //   widget.musicPlayCallBack!();
                      // }
                      // if (_animationController.isAnimating) {
                      //   _animationController.stop();
                      // } else {
                      //   _animationController.repeat();
                      // }
                      // recordPlugin.pausePlay();
                      // MusicController.pause();

                      _soundController.toggle();
                    },
                    // child: MusicPlay(
                    //   controller: _musicPlayController,
                    // ),
                    child: Obx(() {
                      return PlayMusicItemPage(
                        animating: _soundController.playing,
                      );
                    }),
                  )
                : Container(),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    Get.delete<CardSoundController>(tag: _soundControllerTag, force: true);
    print('print 11:20: 销毁了');
    MusicController.dispose();
    // _animationController.dispose();
    _soundController.stop();
    super.dispose();
  }

  @override
  void didUpdateWidget(FestivalPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.item?.bgmUrl != widget.item?.bgmUrl) {
      _soundController.start(
        remotePath: widget.item?.bgmUrl,
      );
    }
  }
}
