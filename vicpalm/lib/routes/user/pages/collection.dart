import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/location_manager.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/collection_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_collection_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/my_collection_response_entity.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'dart:math';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/collection_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

@GetXRouteGetPage(name: UserPageKeys.collectionPage, binding: CollectionBinding)

/// 我的收藏
class Collection extends StatefulWidget {
  ///
  const Collection({Key? key}) : super(key: key);

  @override
  _CollectionState createState() => _CollectionState();
}

class _CollectionState extends State<Collection>
    with SingleTickerProviderStateMixin {
  /// 控制器
  TabController? tabController;

  final titles = ["全部", "企业", "商品", "资讯"];

  final _collectionController = Get.find<UserCollectionController>();

  @override
  void initState() {
    super.initState();
    // _collectionController.initTempData();
    tabController = TabController(length: 4, vsync: this);
    tabController!.addListener(() {
      _collectionController.typeIndex = tabController!.index;
    });
  }

  /*
  Future<bool> _refresh() async {
    await _loadData();

    return true;
  }

  Future<void> _loadData({bool isRefresh = false}) async {
    if (isRefresh) {
      _collectionController.pageIndex = 1;
    } else {
      _collectionController.pageIndex++;
    }
    await _collectionController.getCollectionList();
    // await _collectionController.getData();
  }

   */

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      action: [
        DSTouchable(
          child: Center(
            child: Image.asset(
              "assets/images/icon_search.png",
              width: 20,
            ),
          ),
        )
      ],
      titleLabel: "我的收藏",
      body: Container(
        padding: EdgeInsets.only(
            bottom: MediaQueryData.fromWindow(window).padding.bottom == 0
                ? 12
                : MediaQueryData.fromWindow(window).padding.bottom),
        child: Column(
          children: [
            getTab(),
            Expanded(
              child: MediaQuery.removePadding(
                removeTop: true,
                removeBottom: true,
                context: context,
                child: getContent(),
              ),
            ),
            Obx(() {
              if (!_collectionController.isManager) {
                return Container();
              }
              return Container(
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: DSColors.color_E5)),
                ),
                height: 50,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    DSTouchable(
                      onPress: () {
                        _collectionController.delList();
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.delete_outline,
                            color: DSColors.black3,
                            size: 20,
                          ),
                          DSText(
                            data: "删除",
                            style:
                                TextStyle(fontSize: 10, color: DSColors.black3),
                          ),
                        ],
                      ),
                    ),
                    DSTouchable(
                      onPress: () {
                        _collectionController.isManager = false;
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.highlight_off,
                            color: DSColors.black3,
                            size: 20,
                          ),
                          DSText(
                            data: "取消",
                            style:
                                TextStyle(fontSize: 10, color: DSColors.black3),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              );
            })
          ],
        ),
      ),
    );
  }

  Widget getTab() {
    List<Widget> list = [];

    for (int i = 0; i < titles.length; i++) {
      final item = titles[i];
      list.add(DSTouchable(onPress: () {
        _collectionController.typeIndex = i;
        tabController!.index = i;
      }, child: Obx(() {
        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              item,
              style: TextStyle(
                  fontSize: 15,
                  color: i == _collectionController.typeIndex
                      ? DSColors.primaryColor
                      : DSColors.black3),
            ),
            const SizedBox(height: 4),
            if (i == _collectionController.typeIndex)
              Container(
                width: 20,
                height: 3,
                color: DSColors.primaryColor,
              )
          ],
        );
      })));
    }

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      color: DSColors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: list,
      ),
    );
  }

  Widget getContent() {
    if (tabController == null) {
      return Container();
    }
    return TabBarView(
        controller: tabController,
        children: titles.asMap().keys.map((i) {
          return getListView(i);
        }).toList());
  }

  Widget getListView(int index) {
    return DSList<MyCollectionResponseList>.list(
        listController: _collectionController.listController,
        requestNetworkData: (page) async {
          final result =
              await _collectionController.getUserCollectionData(index, page);

          if (page == 1) {
            _collectionController.dataList.clear();
          }

          _collectionController.dataList.addAll(result.xList ?? []);

          return DSListRequestNetworkResult<MyCollectionResponseList>(
            noMore: result.xList == null || result.xList!.isEmpty,
            data: result.xList,
          );
        },
        itemBuilder: (MyCollectionResponseList? item, int index) {
          return CollectionItem(
              delBack: () {
                _collectionController.deleteCollection(item!);
              },
              onChange: (bool check) {
                if (check) {
                  item!.isChoose = true;
                } else {
                  item!.isChoose = false;
                }
              },
              itemInfo: item!);
        });
  }
}

/// 收藏夹Item
class CollectionItem extends StatefulWidget {
  ///
  const CollectionItem({
    Key? key,
    required this.delBack,
    required this.onChange,
    required this.itemInfo,
  }) : super(key: key);

  /// 删除
  final Function delBack;

  /// 选择
  final Function(bool isCheck) onChange;

  ///实体MyCollectionResponseList
  final MyCollectionResponseList itemInfo;

  @override
  _CollectionItemState createState() => _CollectionItemState();
}

class _CollectionItemState extends State<CollectionItem> {
  final _collectionController = Get.find<UserCollectionController>();

  /// 是否选中
  bool check = false;

  ///img 图片
  String _picture = '';

  ///创建时间
  String date = '';

  @override
  void initState() {
    super.initState();
    //根据类型拿图片  类型  0企业 1商品 3动态  没有就拿皮卡丘
    switch (widget.itemInfo.type) {
      case 0:
        {
          _picture = (widget.itemInfo.info?.bgs ?? []).isNotEmpty
              ? widget.itemInfo.info!.bgs![0]
              : "";
        }
        break;
      case 1:
        {
          final img = widget.itemInfo.info?.eventInfo?.fileJson;
          if (img != null) {
            if (Commons.getGoodsImg(img).isNotEmpty) {
              _picture = Commons.getGoodsImg(img)[0].toString();
            }
          }
        }
        break;
      case 3:
        {
          _picture = (widget.itemInfo.info?.fileUrls ?? []).isNotEmpty
              ? widget.itemInfo.info!
                  .fileUrls![widget.itemInfo.info!.fileUrls!.length - 1]
              : "";
        }
        break;
    }
    date = DateTime.fromMillisecondsSinceEpoch(widget.itemInfo.createdTime ?? 0)
        .toLocal()
        .format(format: "yyyy-MM-dd");
  }

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 12, left: 12, right: 12),
            padding: const EdgeInsets.only(left: 12, right: 12, top: 12),
            decoration: BoxDecoration(
              color: DSColors.white,
              borderRadius: const BorderRadius.all(Radius.circular(8)),
            ),
            child: Column(
              children: [
                DSTouchable(
                  onPress: () {
                    // if (widget.itemInfo.info?.status != 2){
                    //   return;
                    // }
                    if (widget.itemInfo.type == 0) {
                      /// 跳转企业
                      Get.toNamed<dynamic>(CompanyPageKeys.companyDetailsPage,
                          arguments: widget.itemInfo.storeCode);
                    } else if (widget.itemInfo.type == 1) {
                      /// 跳转商品
                      Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
                          parameters: {"code": widget.itemInfo.code ?? ""});
                    } else if (widget.itemInfo.type == 3) {
                      /// 跳转动态
                      Get.toNamed<dynamic>(CompanyPageKeys.merchantNewsDetails,
                          arguments: widget.itemInfo.info?.id ?? "");
                    }
                  },
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_picture.isNotEmpty)
                        ClipRRect(
                          borderRadius: const BorderRadius.all(
                            Radius.circular(6),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Image.network(
                                _picture,
                                width: 72,
                                height: 72,
                                fit: BoxFit.cover,
                              ),
                              if (widget.itemInfo.info?.status != 2)
                                Container(
                                  width: 72,
                                  height: 72,
                                  color: DSColors.black.withOpacity(0.3),
                                  child: Center(
                                    child: Text(
                                      "收藏已过期",
                                      maxLines: 2,
                                      style: TextStyle(
                                          color: DSColors.white, fontSize: 13),
                                    ),
                                  ),
                                )
                            ],
                          ),
                        ),
                      const SizedBox(width: 8),
                      Expanded(
                          child: widget.itemInfo.type == 0

                              /// 企业
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Flexible(
                                            child: Text(
                                              widget.itemInfo.info?.eventInfo
                                                      ?.title ??
                                                  widget.itemInfo.info?.name ??
                                                  "",
                                              style: TextStyle(
                                                  fontSize: 14,
                                                  color: widget.itemInfo.info
                                                              ?.status ==
                                                          2
                                                      ? DSColors.black3
                                                      : DSColors.black9),
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          Container(
                                            margin:
                                                const EdgeInsets.only(left: 8),
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 6, vertical: 2),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              color: DSColors.primaryColor
                                                  .withOpacity(0.2),
                                            ),
                                            child: Text(
                                              widget.itemInfo.info?.tagName ??
                                                  "",
                                              style: TextStyle(
                                                color: DSColors.primaryColor,
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      const SizedBox(height: 12),
                                      Row(
                                        children: [
                                          Image.asset(
                                            "assets/images/icon_fire.png",
                                            width: 14,
                                          ),
                                          const SizedBox(
                                            width: 4,
                                          ),
                                          Text(
                                            (widget.itemInfo.info?.hot ?? 0)
                                                .toString(),
                                            style: TextStyle(
                                                fontSize: 14,
                                                color: DSColors.black6),
                                          ),
                                          const SizedBox(
                                            width: 25,
                                          ),
                                          Image.asset(
                                            "assets/images/icon_position.png",
                                            width: 14,
                                          ),
                                          const SizedBox(
                                            width: 4,
                                          ),
                                          Text(
                                            getDistance(
                                                widget.itemInfo.info?.lat,
                                                widget.itemInfo.info?.lng),
                                            style: TextStyle(
                                                fontSize: 14,
                                                color: DSColors.black6),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Text(
                                              "本地排名 ${widget.itemInfo.info?.hotRankLocal ?? 0}",
                                              style: TextStyle(
                                                  color: DSColors.black6,
                                                  fontSize: 12)),
                                          const SizedBox(width: 12),
                                          Text(
                                              "行业排名 ${widget.itemInfo.info?.hotRankProvince ?? 0}",
                                              style: TextStyle(
                                                  color: DSColors.black6,
                                                  fontSize: 12)),
                                          Expanded(child: Container()),
                                          if (widget
                                                  .itemInfo.info?.liveStatus ==
                                              1)
                                            DSImage.asset(
                                              "assets/images/icon_live.png",
                                              height: 14,
                                              width: 14,
                                            ),
                                          const SizedBox(
                                            width: 6,
                                          ),
                                          if (widget
                                                  .itemInfo.info?.liveStatus ==
                                              1)
                                            Text(
                                              "直播中…",
                                              style: TextStyle(
                                                  color: DSColors.primaryColor,
                                                  fontSize: 11),
                                            )
                                        ],
                                      )
                                    ])
                              : widget.itemInfo.type == 1

                                  /// 商品
                                  ? Container(
                                      constraints:
                                          const BoxConstraints(minHeight: 72),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Flexible(
                                                child: Text(
                                                  widget.itemInfo.info
                                                          ?.eventInfo?.title ??
                                                      widget.itemInfo.info
                                                          ?.name ??
                                                      "",
                                                  style: TextStyle(
                                                      fontSize: 14,
                                                      color: widget
                                                                  .itemInfo
                                                                  .info
                                                                  ?.status ==
                                                              2
                                                          ? DSColors.black3
                                                          : DSColors.black9),
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  Text(
                                                    "￥",
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      color:
                                                          DSColors.color_FF6300,
                                                    ),
                                                  ),
                                                  Text(
                                                    (widget.itemInfo.info
                                                                ?.minPrice ??
                                                            0)
                                                        .toString(),
                                                    style: TextStyle(
                                                        fontSize: 16,
                                                        color: DSColors
                                                            .color_FF6300),
                                                  ),
                                                ],
                                              ),
                                              if ((widget.itemInfo.info
                                                          ?.tagName ??
                                                      "")
                                                  .isNotEmpty)
                                                Container(
                                                  margin: const EdgeInsets.only(
                                                      left: 8),
                                                  padding: const EdgeInsets
                                                          .symmetric(
                                                      horizontal: 6,
                                                      vertical: 2),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20),
                                                    color: DSColors.primaryColor
                                                        .withOpacity(0.2),
                                                  ),
                                                  child: Text(
                                                    widget.itemInfo.info
                                                            ?.tagName ??
                                                        "",
                                                    style: TextStyle(
                                                      color:
                                                          DSColors.primaryColor,
                                                    ),
                                                  ),
                                                )
                                            ],
                                          ),
                                        ],
                                      ),
                                    )
                                  : widget.itemInfo.type == 3

                                      /// 资讯
                                      ? Text(
                                          widget.itemInfo.info?.description ??
                                              "",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 3,
                                          style: TextStyle(
                                              color: widget.itemInfo.info
                                                          ?.status ==
                                                      2
                                                  ? DSColors.black3
                                                  : DSColors.black9),
                                        )
                                      : Container())
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 12),
                  decoration: BoxDecoration(
                    border: Border(
                        top: BorderSide(
                            width: 0.5, color: DSColors.borderColor)),
                  ),
                  height: 32,
                  child: Row(
                    children: [
                      Text(
                        widget.itemInfo.storeName ?? "",
                        style: TextStyle(color: DSColors.black6, fontSize: 11),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        date,
                        style: TextStyle(color: DSColors.black6, fontSize: 10),
                      ),
                      Expanded(child: Container()),
                      DSTouchable(
                        onPress: () {
                          widget.itemInfo.showMask = !widget.itemInfo.showMask;
                          setState(() {});
                        },
                        child: Icon(
                          Icons.more_horiz,
                          size: 20,
                          color: DSColors.black6,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          if (widget.itemInfo.showMask)
            DSTouchable(
              onPress: () {
                widget.itemInfo.showMask = !widget.itemInfo.showMask;
                setState(() {});
              },
              child: Container(
                margin: const EdgeInsets.only(top: 10, left: 12, right: 12),
                decoration: BoxDecoration(
                  color: DSColors.black.withOpacity(0.4),
                  borderRadius: const BorderRadius.all(
                    Radius.circular(12),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Expanded(child: Container()),
                              Expanded(
                                flex: 2,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    DSTouchable(
                                      onPress: () {
                                        ///分享
                                      },
                                      child: Column(
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(
                                                bottom: 8),
                                            width: 30,
                                            height: 30,
                                            decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: DSColors.white),
                                            child: Center(
                                              child: DSIcon(
                                                icon: Iconfont.iconShareBack,
                                                size: 15,
                                                color: DSColors.black3,
                                              ),
                                            ),
                                          ),
                                          DSText(
                                            data: "分享",
                                            style: TextStyle(
                                                color: DSColors.white,
                                                fontSize: 8),
                                          ),
                                        ],
                                      ),
                                    ),
                                    DSTouchable(
                                      onPress: () {
                                        widget.delBack();
                                      },
                                      child: Column(
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(
                                                bottom: 8),
                                            width: 30,
                                            height: 30,
                                            decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: DSColors.white),
                                            child: Center(
                                              child: DSIcon(
                                                icon: Icons.delete_outline,
                                                size: 15,
                                                color: DSColors.black3,
                                              ),
                                            ),
                                          ),
                                          DSText(
                                            data: "删除收藏",
                                            style: TextStyle(
                                                color: DSColors.white,
                                                fontSize: 8),
                                          ),
                                        ],
                                      ),
                                    ),
                                    DSTouchable(
                                      onPress: () {
                                        widget.itemInfo.showMask = false;
                                        _collectionController.isManager = true;
                                        setState(() {});
                                      },
                                      child: Column(
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(
                                                bottom: 8),
                                            width: 30,
                                            height: 30,
                                            decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: DSColors.white),
                                            child: Center(
                                              child: DSIcon(
                                                icon: Icons.layers,
                                                size: 15,
                                                color: DSColors.black3,
                                              ),
                                            ),
                                          ),
                                          DSText(
                                            data: "批量管理",
                                            style: TextStyle(
                                                color: DSColors.white,
                                                fontSize: 8),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(child: Container()),
                            ],
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),
          Obx(() {
            if (_collectionController.isManager) {
              return DSTouchable(
                onPress: () {
                  check = !check;
                  widget.onChange(check);
                  setState(() {});
                },
                child: Container(
                  margin: const EdgeInsets.only(top: 10, left: 12, right: 12),
                  padding: const EdgeInsets.only(left: 20, right: 10, top: 12),
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(
                      Radius.circular(12),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          if (check)
                            Icon(
                              Icons.check_circle,
                              color: DSColors.primaryColor,
                              size: 20,
                            )
                          else
                            Icon(
                              Icons.check_circle,
                              color: DSColors.black9,
                              size: 20,
                            ),
                        ],
                      )
                    ],
                  ),
                ),
              );
            } else {
              check = false;
              return const SizedBox(
                width: 0,
                height: 0,
              );
            }
          })
        ],
      ),
    );
  }

  String getDistance(double? lat1, double? lng1) {
    /// 单位：米
    /// def ：地球半径

    if (LocationManager.locationInfo["city"] == null ||
        (lat1 ?? 0) <= 0 ||
        (lng1 ?? 0) <= 0) {
      return "未获取到定位";
    }

    double lat2 = LocationManager.locationInfo["lat"] as double;
    double lng2 = LocationManager.locationInfo["lng"] as double;
    double def = 6378137.0;
    double radLat1 = _rad(lat1!);
    double radLat2 = _rad(lat2);
    double a = radLat1 - radLat2;
    double b = _rad(lng1!) - _rad(lng2);
    double s = 2 *
        asin(sqrt(pow(sin(a / 2), 2) +
            cos(radLat1) * cos(radLat2) * pow(sin(b / 2), 2)));
    return (s * def).roundToDouble().toString() + "m";
  }

  double _rad(double d) {
    return d * pi / 180.0;
  }
}
