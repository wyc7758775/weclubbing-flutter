import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/card_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/card_common_type_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/music_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/shopping_panel_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/sound_player_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/invite_partners/invite_partners_request.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/card_icon_show.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/business/business_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/festival/festival_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/placard/placard_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/shopping_panel_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/video/video_page.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/card_details_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// create by 韦斌 on 2021/7/21 14:29
/// 说明: 名片详情界面
@GetXRouteGetPage(
  name: CardPageKeys.cardDetails,
  binding: CardDetailsBinding,
)
class CardDetailsPage extends StatefulWidget {
  /// 构造函数
  const CardDetailsPage({Key? key}) : super(key: key);

  @override
  State<CardDetailsPage> createState() => _CardDetailsPageState();
}

class _CardDetailsPageState extends State<CardDetailsPage> {
  /// 控制器
  final _soundController = Get.find<CardSoundController>();

  /// 控制器
  final _otherCardDetailsController = Get.find<OtherCardDetailsController>();

  final _shoppingPanelController = Get.find<ShoppingPanelController>();

  ///  页面类型,card,名片详情,edit,编辑
  final type = CardJumpType.card.obs;

  /// 名片展示数据
  final _allCardData = CardInfoResponseData().obs;

  final offsetA = const Offset(15, kToolbarHeight + 100).obs;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 30), () {
      offsetA(Offset(MediaQuery.of(context).size.width - 44 - 15,
          MediaQuery.of(context).size.height * 0.7));
    });

    if (Get.arguments["type"] != null) {
      type(Get.arguments["type"]! as CardJumpType);
    }

    // if (type.value == CardJumpType.card) {
    //   Future.delayed(Duration.zero, loadData);
    // } else {
    //   _allCardData.value = Get.arguments["params"] as CardInfoResponseData;
    // }

    // 监听播放器初始化完成，仅调用一次
    once<bool>(_soundController.isInitValue, (isInit) {
      debugPrint('play: init($isInit) url(${_allCardData.value.bgmUrl})');
      // && _allCardData.value.bgmUrl != null
      if (isInit) {
        _soundController.start(
          remotePath:
              'https://oss.vicpalm.com/upload/biz/clerk/style/2020/01/20/16/01/25/860587.mp3',
        );
      }
    });
  }

  /// 请求数据
  Future<void> loadData() async {
    final id = Get.arguments["params"].id.toString();
    final storeCode = Get.arguments["params"].merchantCode.toString();
    if (id.isEmpty) {
      DSToast.show(text: "id为空!");
      return;
    }

    if (storeCode.isEmpty) {
      DSToast.show(text: "商家code为空");
      return;
    }

    final result = await _otherCardDetailsController.getCardInfo(
      id: id,
      loading: false,
    );

    _shoppingPanelController.getCardMallList(1);

    // _shoppingPanelController.refreshController.refresh();

    if (result != null) {
      _allCardData(result);

      _otherCardDetailsController.cardDetails = result;
      if (result.styleType == 'business') {
        _otherCardDetailsController.initDate();
        _otherCardDetailsController.initService();
      }
    }

    // _otherCardDetailsController.getCardInfo(id: id).then(
    //   (value) {
    //     if (value != null) {
    //       _allCardData(value);
    //       _otherCardDetailsController.cardDetails = value;
    //     }
    //   },
    // );

    // _otherCardDetailsController.getCardDetails().then((value) {
    //   if (value != null) {
    //     _allCardData(value);
    //   }
    // });
  }

  /// 处理编辑
  void handleEdit() async {
    if (_allCardData.value.styleType == "festival") {
      MusicController.stop();
    }

    Get.toNamed<dynamic>(CardPageKeys.chooseCardTemplate)!
        .then((dynamic value) async {
      if (value == "refresh") {
        await loadData();
      } else if (_allCardData.value.styleType == "festival") {
        MusicController.play(url: _allCardData.value.bgmUrl!);
      }
    });
  }

  /// 处理删除名片操作
  void handleDel() {
    DSDialog.show(
      titleText: '提示',
      messageText: '是否要删除该名片',
      onConfirm: () {
        if ((_allCardData.value.id ?? "").isNotEmpty &&
            (_allCardData.value.merchantCode ?? "").isNotEmpty) {
          _otherCardDetailsController
              .delClerk(
            id: _allCardData.value.id!,
            merchantCode: _allCardData.value.merchantCode!,
            showLoading: true,
          )
              .then((value) {
            if (value) {
              Get.back(result: "refresh");
            }
          });
        }
      },
    );
  }

  /// 处理分享
  void handleShare() {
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

  /// 电话面板
  void handleCallPhone() {
    DSActionSheet.show(
      actions: <DSActionSheetItem>[
        DSActionSheetItem(
          name: '呼叫 ${_allCardData.value.phone}',
          color: DSColors.blue,
        ),
      ],
      onSelect: (item, index) async {
        if (index == 0) {
          String url = 'tel:${_allCardData.value.phone}';
          if (await canLaunch(url)) {
            await launch(url);
          } else {
            DSToast.show(text: "无法访问");
          }
        }
      },
      cancelText: '取消',
      fullWidth: true,
    );
  }

  /// 处理进入企业
  void handleCompany({
    int index = 0,
  }) {
    if ((_allCardData.value.merchantCode ?? "").isNotEmpty) {
      if (index == 1) {
        Navigator.of(context).pop();
      }
      Get.toNamed<dynamic>(
        CompanyPageKeys.companyDetailsPage,
        arguments: _allCardData.value.merchantCode,
      );
    }
  }

  /// 处理商品弹出
  void handleMallGoods() {
    // if (_shoppingPanelController.cardMallGoodsList.isEmpty) {
    //   DSToast.show(text: "该商家没有发布商品!");
    //   return;
    // }

    showModalBottomSheet<Widget>(
      context: context,
      enableDrag: false,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      builder: (BuildContext context) {
        return SizedBox(
          height: MediaQuery.of(context).size.height / 1.5,
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(context.wbSize.s12),
              topRight: Radius.circular(context.wbSize.s12),
            ),
            child: ShoppingPanelPage(
              companyCallBack: () {
                handleCompany(index: 1);
              },
              goodsCallBack: (value) {
                if (value.code != null) {
                  Navigator.of(context).pop();
                  Get.toNamed<dynamic>(
                    GoodsPageKeys.goodsDetailsPage,
                    parameters: {
                      "code": value.code!,
                      // "image": _image,
                    },
                  );
                }
              },
            ),
          ),
        );
      },
    );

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

  /// 邀请合伙人item
  Widget invitePopupItem({
    String url = "assets/images/merchant/icon_merchant_call.png",
    Function()? onTap,
    String? text,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            DSImage.asset(
              url,
              width: 48,
              height: 48,
            ),
            SizedBox(
              height: context.wbSize.s6,
            ),
            Text(
              text ?? "邀请",
              maxLines: 1,
              style: context.t12,
            ),
          ],
        ),
      ),
    );
  }

  /// 处理弹窗
  void handleInvitePopup() {
    if (_allCardData.value.styleType == "festival") {
      MusicController.stop();
    }

    final role = _allCardData.value.role;
    showModalBottomSheet<Widget>(
      context: context,
      enableDrag: false,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: EdgeInsets.only(
            top: context.wbSize.s20,
            bottom: MediaQuery.of(context).padding.bottom + context.wbSize.s24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  if (role == 2 || role == 3)
                    invitePopupItem(
                      text: "事业合伙人海报",
                      url: "assets/images/share/sharePoster@3x.png",
                      onTap: () {
                        Get.back<dynamic>();
                        Get.toNamed<dynamic>(
                          CardPageKeys.invitePartners,
                          arguments: {
                            "item": InvitePartnersRequest(
                              role: 1,
                              merchantCode: _allCardData.value.merchantCode,
                              isShowRolesStatus: 2,
                            ),
                          },
                        );
                      },
                    ),
                  invitePopupItem(
                    text: "共享合伙人海报",
                    url: "assets/images/share/sharePoster@3x.png",
                    onTap: () {
                      Get.back<dynamic>();
                      Get.toNamed<dynamic>(
                        CardPageKeys.invitePartners,
                        arguments: {
                          "item": InvitePartnersRequest(
                            role: 0,
                            merchantCode: _allCardData.value.merchantCode,
                            isShowRolesStatus: 1,
                          ),
                        },
                      );
                    },
                  ),
                  if (role == 2 || role == 3)
                    invitePopupItem(
                      text: "邀请事业合伙人",
                      url: "assets/images/share/IMBusinessManager.png",
                      onTap: () {},
                    ),
                  invitePopupItem(
                    text: "邀请共享合伙人",
                    url: "assets/images/share/IMsalesman.png",
                    onTap: () {},
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  /// 处理邀请
  Widget handleInviteView() {
    const imgWidth = 44.0;

    final icon = Container(
      width: imgWidth,
      height: imgWidth,
      decoration: BoxDecoration(
        color: context.color_primary2,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Column(
        children: [
          Icon(
            Icons.person,
            color: context.color_ffffff,
          ),
          Text(
            "邀请合伙人",
            style: context.t12.copyWith(fontSize: 8).color_ffffff(context),
          ),
        ],
      ),
    );

    // Image.asset(
    //   "assets/images/merchant/icon_merchant_call.png",
    //   width: 44,
    //   height: 44,
    // )

    return Positioned(
      left: offsetA.value.dx,
      top: offsetA.value.dy,
      child: Draggable(
          childWhenDragging: Container(),
          feedback: Material(
            color: Colors.transparent,
            child: icon,
          ),
          child: DSTouchable(
            onPress: handleInvitePopup,
            child: icon,
          ),
          onDraggableCanceled: (Velocity velocity, Offset offset) {
            double x;
            double y;

            if (offset.dx > MediaQuery.of(context).size.width / 2) {
              x = MediaQuery.of(context).size.width - imgWidth - 15;
            } else {
              x = 15;
            }

            double bottomRes = MediaQuery.of(context).size.height -
                MediaQuery.of(context).padding.bottom -
                imgWidth;

            if (offset.dy < MediaQuery.of(context).size.height / 2) {
              if (offset.dy < MediaQuery.of(context).padding.top) {
                y = MediaQuery.of(context).padding.top + imgWidth;
              } else {
                y = offset.dy;
              }
            } else {
              if (offset.dy > bottomRes) {
                y = bottomRes;
              } else {
                y = offset.dy;
              }
            }

            offsetA(Offset(x, y));

            // setState(() {});
          }),
    );
  }

  /// 处理界面显示
  Widget handleInterfaceShow() {
    final styleType = _allCardData.value.styleType;
    final temp = _allCardData.value;
    if ((temp.id ?? "").isEmpty) {
      return Container();
    }
    switch (styleType) {
      case "business":
        return BusinessPage(
          type: type.value,
          item: _allCardData.value,
          show: CardIconShow(),
          editCallBack: handleEdit,
          delCallBack: handleDel,
          shareCallBack: handleShare,
          callUpCallBack: handleCallPhone,
          companyCallBack: handleCompany,
          clerkMallCallBack: handleMallGoods,
        );
      case "festival":
        MusicController.play(url: _allCardData.value.bgmUrl!);
        return FestivalPage(
          type: type.value,
          item: _allCardData.value,
          show: CardIconShow(),
          editCallBack: handleEdit,
          delCallBack: handleDel,
          shareCallBack: handleShare,
          callUpCallBack: handleCallPhone,
          companyCallBack: handleCompany,
          clerkMallCallBack: handleMallGoods,
        );
      case "video":
        return VideoPage(
          item: _allCardData.value,
          show: CardIconShow(),
          editCallBack: handleEdit,
          delCallBack: handleDel,
          shareCallBack: handleShare,
          callUpCallBack: handleCallPhone,
          companyCallBack: handleCompany,
          clerkMallCallBack: handleMallGoods,
        );
      case "placard":
        return PlacardPage(
          item: _allCardData.value,
          show: CardIconShow(
              // isEditBtn: false,
              // isMall: false,
              ),
          editCallBack: handleEdit,
          delCallBack: handleDel,
          shareCallBack: handleShare,
          callUpCallBack: handleCallPhone,
          companyCallBack: handleCompany,
          clerkMallCallBack: handleMallGoods,
        );
      default:
        return BusinessPage(
          type: type.value,
          item: _allCardData.value,
          editCallBack: handleEdit,
          delCallBack: handleDel,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    // 路由监听绑定，仅调用一次
    _soundController.subscribeRouter(context);
    return PageWidget(
      showAppBar: false,
      body: DSLoader(
        request: () async {
          if (type.value == CardJumpType.card ||
              type.value == CardJumpType.addressBook) {
            await loadData();
          } else {
            _allCardData.value =
                Get.arguments["params"] as CardInfoResponseData;
          }

          return const DSLoaderEvent.done();
        },
        builder: (BuildContext context) {
          return Stack(
            children: [
              Obx(() {
                return handleInterfaceShow();
              }),
              Obx(() {
                return handleInviteView();
              }),
            ],
          );
          // return Obx(() {
          //
          // });
        },
      ),
    );
  }

  @override
  void dispose() {
    MusicController.dispose();
    super.dispose();
  }
}
