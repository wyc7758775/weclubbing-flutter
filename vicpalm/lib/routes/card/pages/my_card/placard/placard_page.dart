import 'dart:convert';
import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/all_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/placard_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/shopping_panel_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/card_icon_show.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/shopping_panel_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/placard/placard_commodity_item.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/customize_pop_ups_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/share_card_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/action_sheet/action_sheet.dart';
import 'package:weclubbing_design/widgets/dialog/dialog.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/all_details_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// create by 韦斌 on 2021/7/30 14:24
/// 说明: 海报名片详情页
@GetXRouteGetPage(name: CardPageKeys.placard, binding: AllDetailsBinding)
class PlacardPage extends StatefulWidget {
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

  /// 企业回调
  final Function()? companyCallBack;

  /// 名片商城回调
  final Function? clerkMallCallBack;

  /// 构造函数
  const PlacardPage({
    this.item,
    this.show,
    this.editCallBack,
    this.delCallBack,
    this.callUpCallBack,
    this.shareCallBack,
    this.companyCallBack,
    this.clerkMallCallBack,
    Key? key,
  }) : super(key: key);

  @override
  _PlacardPageState createState() => _PlacardPageState();
}

class _PlacardPageState extends State<PlacardPage> {
  /// 路由参数
  final dynamic info = Get.arguments;

  final _placardController = Get.find<OtherCardDetailsController>();

  final _shoppingPanelController = Get.find<ShoppingPanelController>();

  /// 编辑/删除
  final editOrDeleteList = <DSActionSheetItem>[
    DSActionSheetItem(name: '编辑名片', color: DSColors.blue),
    DSActionSheetItem(name: '删除名片', color: DSColors.red),
  ];

  @override
  void initState() {
    super.initState();

    Future.delayed(Duration.zero, () {
      _placardController.getBrowseByClerkIds();
    });
    // Future.delayed(Duration.zero, () {
    //   _placardController.getCardDetails();
    // });
  }

  /// 浏览记录
  Widget peopleView() {
    if ((_placardController.browseRecord).isNotEmpty) {
      return SizedBox(
        height: 30,
        // color: Colors.red,
        child: Stack(
          children: List.generate(
            _placardController.browseRecord.length >= 6
                ? 7
                : _placardController.browseRecord.length,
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
                    _placardController.browseRecord[index].headimg ??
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
    } else {
      return Container();
    }
  }

  /// 分享名片
  Widget shareCardView(DSOverlayFutureFunc cancel) {
    return SafeArea(
      child: ShareCardBoxPage(
        headimg: widget.item?.headimg,
        name: widget.item?.name,
        position: widget.item?.position,
        phone: widget.item?.phone,
        wx: widget.item?.wx,
        merchantName: widget.item?.merchantName,
        merchantAddr: widget.item?.merchantAddr,
        onPhonePress: () {
          if (widget.callUpCallBack != null) {
            widget.callUpCallBack!();
          }
        },
        onShareCard: () async {
          await cancel();
        },
      ),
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
            CustomizePopUpsPage.popUps(builder: shareCardView);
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
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: iconList.asMap().keys.map((index) {
        return DSTouchable(
          onPress: iconList[index]['onTap'] as Function(),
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
                  Expanded(
                    child: Row(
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
                  ),
                  DSTouchable(
                    onPress: () {
                      _placardController.isShowMyCard =
                          !_placardController.isShowMyCard;
                    },
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.black12,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Icon(
                        Icons.more_vert,
                        size: 22,
                        color: DSColors.white,
                      ),
                    ),
                  ),
                ],
              ),
              Obx(() {
                return _placardController.isShowMyCard
                    ? Container(
                        padding: const EdgeInsets.fromLTRB(16, 16, 0, 16),
                        margin: const EdgeInsets.only(
                          top: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            DSImage.network(
                              widget.item?.headimg ?? CardCommon.imgUrlTwo,
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                            Expanded(
                              child: Container(
                                height: 50,
                                // color: Colors.red,
                                padding: const EdgeInsets.only(left: 10),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Flexible(
                                          child: Text(
                                            widget.item?.name ?? "",
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 16,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Flexible(
                                          child: Text(
                                            widget.item?.position ?? "",
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            DSTouchable(
                              onPress: widget.companyCallBack,
                              child: Container(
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
                                    Text(
                                      "进入企业",
                                      style: TextStyle(
                                        color: DSColors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : Container();
              }),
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
                  widget.item?.blessing ?? "--",
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: DSColors.white,
                  ),
                ),
              ),
              Obx(() {
                return _placardController.isShowMerchandiseItem &&
                        _shoppingPanelController.cardMallGoodsList.isNotEmpty &&
                        (widget.show?.isMall ?? false)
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
                    : Container();
              }),
              // shareCardView(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Flexible(
                    flex: 3,
                    child: widget.show?.isMall ?? false
                        ? DSTouchable(
                            onPress: () {
                              if (_shoppingPanelController
                                  .cardMallGoodsList.isEmpty) {
                                DSToast.show(text: "该商家没有发布商品!");
                                return;
                              }
                              _placardController.isShowMerchandiseItem =
                                  !_placardController.isShowMerchandiseItem;
                            },
                            child: Icon(
                              Icons.shopping_bag_outlined,
                              size: 50,
                              color: DSColors.white,
                            ),
                          )
                        : Container(),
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

  ///
  List<Widget> handleAlbumUrlList() {
    final List<Widget> viewList = [];
    if ((widget.item?.albumUrlList ?? []).isNotEmpty) {
      final List temp = json.decode(widget.item!.albumUrlList![0]) as List;

      temp.map((dynamic value) {
        viewList.add(
          DSImage.network(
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
        backgroundColor: DSColors.black,
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: handleAlbumUrlList(),
              ),
            ),
            operationLayer(),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
