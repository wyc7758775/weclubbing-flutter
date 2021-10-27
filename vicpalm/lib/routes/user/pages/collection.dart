import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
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
        brightness: Brightness.dark,
        action: [
          DSTouchable(
            child: Icon(
              Icons.search,
              color: DSColors.white,
              size: 30,
            ),
          )
        ],
        titleLabel: "我的收藏",
        body: SafeArea(
          child: Column(
            children: [
              getTab(),
              Expanded(
                child: MediaQuery.removePadding(
                  removeTop: true,
                  removeBottom: true,
                  context: context,
                  child: DSList<MyCollectionResponseList>.list(
                      listController: _collectionController.listController,
                      requestNetworkData: _collectionController.getData,
                      itemBuilder: (MyCollectionResponseList? item, int index) {
                        return CollectionItem(
                            delBack: () {
                              _collectionController.deleteCollection(index);
                            },
                            onChange: (bool check) {
                              if (check) {
                                _collectionController.selectItem(index);
                              } else {
                                _collectionController.unSelectItem(index);
                              }
                            },
                            itemInfo: _collectionController.dataList[index]);
                      }),
                  /*
                  child: Obx(
                    () => EasyRefresh(
                      onRefresh: _refresh,
                      onLoad: _loadData,
                      controller: _collectionController.easyRefreshController,
                      child: ListView.builder(
                        itemCount: _collectionController.dataList.length,
                        itemBuilder: (BuildContext context, int index) {
                          return CollectionItem(
                              delBack: () {
                                _collectionController.deleteCollection(index);
                              },
                              onChange: (bool check) {
                                if (check) {
                                  _collectionController.selectItem(index);
                                } else {
                                  _collectionController.unSelectItem(index);
                                }
                              },
                              itemInfo: _collectionController.dataList[index]);
                        },
                      ),
                    ),
                  ),

                   */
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
                          // _collectionController.delList();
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
                              style: TextStyle(
                                  fontSize: 10, color: DSColors.black3),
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
                              style: TextStyle(
                                  fontSize: 10, color: DSColors.black3),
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
        ));
  }

  Widget getTab() {
    return Container(
      color: DSColors.white,
      height: 60,
      child: Center(
        child: TabBar(
          controller: tabController,
          tabs: ["全部", "企业", "商品", "资讯"].map((item) {
            return Tab(
              text: item,
            );
          }).toList(),
          indicatorSize: TabBarIndicatorSize.label,
          labelColor: DSColors.primaryColor,
          unselectedLabelColor: DSColors.black,
          onTap: (index) {
            _collectionController.tabChange(index);
          },
        ),
      ),
    );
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
  ///
  bool showMask = false;

  final _collectionController = Get.find<UserCollectionController>();

  /// 是否选中
  bool check = false;

  ///img 图片
  String _picture = '';

  ///创建时间
  String date = '';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    //根据类型拿图片  类型  0企业 1商品 3动态  没有就拿皮卡丘
    switch (widget.itemInfo.type) {
      case 0:
        {
          _picture = (widget.itemInfo.info?.bgs ?? []).isNotEmpty
              ? widget.itemInfo.info!.bgs![0]
              : "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg";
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
              : "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg";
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
            margin: const EdgeInsets.only(top: 10, left: 12, right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: DSColors.white,
              borderRadius: const BorderRadius.all(
                Radius.circular(12),
              ),
            ),
            child: Column(
              children: [
                SizedBox(
                  height: 20,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        decoration: BoxDecoration(
                            borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(4),
                                bottomRight: Radius.circular(4)),
                            color: widget.itemInfo.type == 0
                                ? DSColors.primaryColor
                                : DSColors.white),
                        constraints: const BoxConstraints(
                          minWidth: 50,
                        ),
                        child: Center(
                          child: DSText(
                            data: widget.itemInfo.info?.tagName ?? '',
                            style:
                                TextStyle(color: DSColors.white, fontSize: 10),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                IntrinsicHeight(
                  child: Row(
                    children: [
                      SizedBox(
                        width: 80,
                        height: 80,
                        child: ClipRRect(
                          borderRadius: const BorderRadius.all(
                            Radius.circular(6),
                          ),
                          child: Image.network(
                            _picture,
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 8,
                      ),
                      Expanded(
                          child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (widget.itemInfo.type != 3)
                            Row(
                              children: [
                                Expanded(
                                  child: DSText(
                                    data: widget
                                            .itemInfo.info?.eventInfo?.title ??
                                        widget.itemInfo.info?.name,
                                    style: TextStyle(
                                        fontSize: 14, color: DSColors.black),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          const SizedBox(height: 8),
                          if (widget.itemInfo.type != 3)
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                DSText(
                                  data: widget.itemInfo.type == 1 ? "￥" : "",
                                  style: TextStyle(
                                      fontSize: 8,
                                      color: DSColors.color_FF6300),
                                ),
                                DSText(
                                  data: widget
                                      .itemInfo.info?.eventInfo?.maxPriceYuan,
                                  style: TextStyle(
                                      fontSize: 14,
                                      color: DSColors.color_FF6300),
                                ),
                              ],
                            ),
                          if (widget.itemInfo.type != 3)
                            Expanded(
                                child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                if (widget.itemInfo.type == 0)
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.whatshot,
                                        color: DSColors.black3,
                                        size: 10,
                                      ),
                                      DSText(
                                        data: widget.itemInfo.info?.hot
                                                .toString() ??
                                            '',
                                        style: TextStyle(
                                            color: DSColors.black3,
                                            fontSize: 10),
                                      ),
                                      const SizedBox(
                                        width: 8,
                                      ),
                                      Icon(
                                        Icons.location_on_outlined,
                                        color: DSColors.black3,
                                        size: 10,
                                      ),
                                      DSText(
                                        data: "未定位",
                                        style: TextStyle(
                                            color: DSColors.black3,
                                            fontSize: 10),
                                      ),
                                    ],
                                  ),
                                if (widget.itemInfo.type == 0)
                                  Row(
                                    children: [
                                      DSText(
                                          data:
                                              "本地排名${widget.itemInfo.info?.hotRankLocal}",
                                          style: TextStyle(
                                              color: DSColors.black3,
                                              fontSize: 10)),
                                      const SizedBox(
                                        width: 8,
                                      ),
                                      DSText(
                                          data:
                                              "行业排名${widget.itemInfo.info?.hotRankProvince}",
                                          style: TextStyle(
                                              color: DSColors.black3,
                                              fontSize: 10)),
                                      Expanded(child: Container()),
                                      if (widget.itemInfo.type == 0 &&
                                          widget.itemInfo.info?.liveStatus == 1)
                                        Icon(
                                          Icons.battery_alert,
                                          color: DSColors.primaryColor,
                                          size: 10,
                                        ),
                                      DSText(
                                        data: widget.itemInfo.type == 0 &&
                                                widget.itemInfo.info
                                                        ?.liveStatus ==
                                                    1
                                            ? "直播中..."
                                            : "",
                                        style: TextStyle(
                                            color: DSColors.primaryColor,
                                            fontSize: 10),
                                      )
                                    ],
                                  )
                              ],
                            )),
                          if (widget.itemInfo.type == 3)
                            DSText(
                              overflow: TextOverflow.ellipsis,
                              maxLines: 3,
                              data: widget.itemInfo.info?.description,
                            ),
                        ],
                      ))
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 15),
                  decoration: BoxDecoration(
                    border: Border(top: BorderSide(color: DSColors.color_E5)),
                  ),
                  height: 35,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      DSText(
                        data: "${widget.itemInfo.storeName}   $date",
                        style: TextStyle(color: DSColors.black6, fontSize: 10),
                      ),
                      DSTouchable(
                        onPress: () {
                          showMask = !showMask;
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
          if (showMask)
            DSTouchable(
              onPress: () {
                showMask = !showMask;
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
                                        showMask = false;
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
}
