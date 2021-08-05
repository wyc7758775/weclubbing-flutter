import 'dart:convert';
import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/all_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/placard_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/placard/placard_commodity_item.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/action_sheet/action_sheet.dart';
import 'package:weclubbing_design/widgets/dialog/dialog.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

/// create by 韦斌 on 2021/7/30 14:24
/// 说明: 海报名片详情页
@GetXRouteGetPage(name: CardPageKeys.placard, binding: AllDetailsBinding)
class PlacardPage extends StatefulWidget {
  /// 构造函数
  const PlacardPage({Key? key}) : super(key: key);

  @override
  _PlacardPageState createState() => _PlacardPageState();
}

class _PlacardPageState extends State<PlacardPage> {
  /// 路由参数
  final dynamic info = Get.arguments;

  final _placardController = Get.find<OtherCardDetailsController>();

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

  /// 分享名片
  Widget shareCardView(DSOverlayFutureFunc cancel) {
    Widget listView({String? text}) {
      return Padding(
        padding: const EdgeInsets.only(top: 10),
        child: DSText(
          data: text,
          overflow: TextOverflow.ellipsis,
          maxLines: 2,
          style: TextStyle(
            color: DSColors.white,
            fontSize: 12,
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            width: MediaQuery.of(context).size.width,
            // height: 100,
            decoration: BoxDecoration(
              color: DSColors.blue,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          width: 2,
                          color: DSColors.white,
                        ),
                        image: DecorationImage(
                          image: NetworkImage(
                            _placardController.otherCardDetails.headimg ?? "",
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.only(
                          left: 10,
                          right: 10,
                        ),
                        height: 60,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            DSText(
                              data: _placardController.otherCardDetails.name,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: DSColors.white,
                              ),
                            ),
                            DSText(
                              data:
                                  _placardController.otherCardDetails.position,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: DSColors.white,
                              ),
                            ),
                            DSText(
                              data:
                                  '电话: ${_placardController.otherCardDetails.phone}',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: DSColors.white,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      width: 2,
                      height: 50,
                      color: DSColors.white,
                    ),
                    DSTouchable(
                      onPress: () {
                        handlePhonePanel();
                      },
                      child: SizedBox(
                        width: 60,
                        child: Icon(
                          Icons.phone_enabled,
                          color: DSColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                if (_placardController.otherCardDetails.wx != null)
                  listView(
                    text: "微信: ${_placardController.otherCardDetails.wx}",
                  ),
                if (_placardController.otherCardDetails.merchantName != null)
                  listView(
                    text:
                        "公司: ${_placardController.otherCardDetails.merchantName}",
                  ),
                if (_placardController.otherCardDetails.merchantAddr != null)
                  listView(
                    text:
                        "地址: ${_placardController.otherCardDetails.merchantAddr}",
                  ),
              ],
            ),
          ),
          DSTouchable(
            onPress: () async {
              await cancel();
            },
            child: Container(
              margin: const EdgeInsets.only(top: 30),
              padding: const EdgeInsets.symmetric(
                vertical: 5,
              ),
              width: MediaQuery.of(context).size.width,
              // height: 100,
              color: DSColors.blue,
              alignment: Alignment.center,
              child: DSText(
                data: "分享名片",
                style: TextStyle(
                  color: DSColors.white,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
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
              // DSOverlay.showWidget(builder: builder)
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
                            child: Obx(
                              () => DSText(
                                data:
                                    "已有${_placardController.otherCardDetails.hot ?? 0}人浏览",
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: TextStyle(
                                  color: DSColors.white,
                                ),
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
                      child: DSTouchable(
                        onPress: () {
                          _placardController.isShowMyCard =
                              !_placardController.isShowMyCard;
                        },
                        child: Icon(
                          Icons.more_horiz,
                          size: 22,
                          color: DSColors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Obx(() => _placardController.isShowMyCard
                  ? Container(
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
                          Obx(
                            () => Row(
                              children: [
                                Image.network(
                                  _placardController.otherCardDetails.headimg ??
                                      CardCommon.imgUrlTwo,
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.cover,
                                ),
                                Container(
                                  height: 50,
                                  padding: const EdgeInsets.only(left: 10),
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      DSText(
                                        data: _placardController
                                            .otherCardDetails.name,
                                        style: TextStyle(
                                          fontSize: 16,
                                        ),
                                      ),
                                      DSText(
                                        data: _placardController
                                            .otherCardDetails.position,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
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
                    )
                  : Container()),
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
              Obx(() => _placardController.isShowMerchandiseItem
                  ? Container(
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
                    )
                  : Container()),
              // shareCardView(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Flexible(
                    flex: 3,
                    child: DSTouchable(
                      onPress: () {
                        _placardController.isShowMerchandiseItem =
                            !_placardController.isShowMerchandiseItem;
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
                        DSTouchable(
                          onPress: () {
                            DSOverlay.showAnimationWidget(
                              builder: shareCardView,
                              animationDuration:
                                  const Duration(milliseconds: 200),
                              animationReverseDuration:
                                  const Duration(milliseconds: 200),
                              // maskAnimation: maskAnimation,
                              contentAnimation: (
                                AnimationController controller,
                                DSOverlayFutureFunc cancelFunc,
                                Widget child,
                              ) {
                                Widget _child = child;
                                _child = DSOverlaySlideUpDownAnimation(
                                    controller, cancelFunc, _child);
                                _child = Align(
                                  alignment: Alignment.bottomCenter,
                                  child: _child,
                                );
                                return SafeArea(child: _child);
                              },
                              groupKey: "shareCardKey",
                              backButtonBehavior:
                                  DSOverlayBackButtonBehavior.close,
                              allowClick: false,
                              clickClose: true, // 点击遮罩关闭
                              crossPage: false,
                              onlyOne: true,
                              enableKeyboardSafeArea: false,
                              ignoreContentClick: false,
                            );
                          },
                          child: Container(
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
          name: '呼叫 ${_placardController.otherCardDetails.phone}',
          color: DSColors.blue,
        ),
      ],
      cancelText: '取消',
      fullWidth: true,
    );
  }

  ///
  List<Widget> handleAlbumUrlList() {
    final List<Widget> viewList = [];
    if ((_placardController.otherCardDetails.albumUrlList ?? []).isNotEmpty) {
      final List temp = json
          .decode(_placardController.otherCardDetails.albumUrlList![0]) as List;

      temp.map((dynamic value) {
        viewList.add(
          Image.network(
            value.toString(),
            width: MediaQuery.of(context).size.width,
            // fit: BoxFit.cover,
          ),
        );
      }).toList();
    }

    return viewList;
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Obx(
                () => Column(
                  children: handleAlbumUrlList(),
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
