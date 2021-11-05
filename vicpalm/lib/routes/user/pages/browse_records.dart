import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/video_goods.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/browse_records_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/browse_records_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/browse_records_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/browse_records_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// 浏览记录
@GetXRouteGetPage(
    name: UserPageKeys.browseRecordsPage, binding: BrowseRecordsBinding)
class BrowseRecords extends StatefulWidget {
  ///
  const BrowseRecords({Key? key}) : super(key: key);

  @override
  _BrowseRecordsState createState() => _BrowseRecordsState();
}

class _BrowseRecordsState extends State<BrowseRecords>
    with SingleTickerProviderStateMixin {
  ///
  TabController? tabController;

  ///
  final _controller = Get.find<BrowseRecordsController>();

  final listController = DSListController<BrowseRecordsResponseList>();

  @override
  void initState() {
    super.initState();

    Future.delayed(Duration.zero, () {
      _controller.initTagTree().then((value) {
        tabController =
            TabController(length: _controller.tabList.length, vsync: this);

        tabController!.addListener(() {
          _controller.tabIndex = tabController!.index;
        });

        setState(() {});
      });
      // _refresh();
    });
  }

  /*
  Future<bool> _refresh() async {
    await _loadData(isRefresh: true);

    return true;
  }
  Future<void> _loadData({bool isRefresh = false}) async {
    if (isRefresh) {
      _controller.page = 1;
    } else {
      _controller.page++;
    }
    await _controller.getData();

    _controller.easyRefreshController.loadFinish();
    // Future.delayed(const Duration(seconds: 5), () {
    //   // _controller.easyRefreshController.loadError(msg: "出错啦，你个傻兮兮");
    // });
  }

   */

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      action: [
        DSTouchable(
            onPress: () {
              DSDialog.show(
                  titleText: "提示",
                  messageText: "确定清空所有足迹吗",
                  onConfirm: () {
                    _controller.clearUserBrowseRecord().then((value) {
                      listController.callRefresh();
                    });
                  });
            },
            child: Text(
              "一键清空",
              style: TextStyle(fontSize: 16, color: DSColors.primaryColor),
            ))
      ],
      titleLabel: "浏览记录",
      brightness: Brightness.light,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            getTab(),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                child: MediaQuery.removePadding(
                  removeTop: true,
                  removeBottom: true,
                  context: context,
                  child: getContent(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

/*
  Widget getTemp() {
    return Obx(() {
      return DSListView(
        controller: _controller.easyRefreshController,
        onRefresh: _refresh,
        onLoad: _loadData,
        onError: () {
          _controller.easyRefreshController.loading();
          _refresh();
        },
        onNoData: () {
          _controller.easyRefreshController.loading();
          _refresh();
        },
        header: [
          Container(
            height: 150,
            color: Colors.red,
          ),
          Container(
            height: 150,
            color: Colors.blue,
          ),
          Container(
            height: 150,
            color: Colors.green,
          ),
        ],
        // footer: [
        //   Container(
        //     height: 150,
        //     color: Colors.red,
        //   ),
        //   Container(
        //     height: 150,
        //     color: Colors.blue,
        //   ),
        //   Container(
        //     height: 150,
        //     color: Colors.green,
        //   ),
        // ],
        child: getLalala(),
        // child: GridView.builder(
        //     physics: NeverScrollableScrollPhysics(),
        //     shrinkWrap: true,
        //     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        //       crossAxisCount: 2,
        //       mainAxisSpacing: 10,
        //       crossAxisSpacing: 10,
        //     ),
        //     itemBuilder: (BuildContext context, int index) {
        //       return Container(
        //         color: Colors.red,
        //       );
        //     }),
        // child: ListView.builder(
        //   itemCount: 30,
        //   itemBuilder: (BuildContext context, int index) {
        //     return Container(
        //       height: 60,
        //       decoration:
        //           BoxDecoration(border: Border.all(color: Colors.black)),
        //     );
        //   },
        // ),
      );
    });
  }

  Widget getLalala() {
    return DSWaterfallFlow.builder(
      itemCount: _controller.dataList.length,
      gridDelegate: const DSSliverWaterfallFlowDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
      ),
      itemBuilder: (BuildContext context, int index) {
        final _goods = _controller.dataList[index].orderEvent;
        final _company = _goods.merchant;

        final image = Commons.getGoodsPoster(_goods.fileJson.toString());

        int? _price = _goods.priceYuan;
        for (final GetGoodsInfoResponseDataOnshelfOnshelfSkus sku
            in _goods.onshelf?.onshelfSkus ?? []) {
          _price ??= sku.price!;
          if (sku.price != null && sku.price! <= _price) {
            _price = sku.price;
          }
        }
        return DSTouchable(
          onPress: () {
            Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
                parameters: {"code": _goods.code!, "image": image});
          },
          child: VideoGoodsView(
            companyName: _company?.name,
            goodsName: _goods.title,
            companyImage: _company?.bgUrls?[0] ?? "",
            price: (_price ?? 0 / 100).toDouble().toString(),
            goodsImage: image,
            logistics: _goods.product?.typeCode,
            typeCode: _goods.typeCode,
            typeCodeName: _goods.typeCodeName,
          ),
        );
      },
    );
  }

 */

  Widget getListView(int index) {
    return DSList<BrowseRecordsResponseList>.waterfallFlow(
        listController: listController,
        requestNetworkData: (int page) async {
          final result = await _controller.getBrowseRecord(
              _controller.tabList[index].code, page.toString());

          return DSListRequestNetworkResult<BrowseRecordsResponseList>(
            noMore: result.xList == null || result.xList!.isEmpty,
            data: result.xList,
          );
        },
        waterfallFlowCrossAxisCount: 2,
        waterfallFlowCrossAxisSpacing: 8,
        waterfallFlowMainAxisSpacing: 8,
        itemBuilder: (BrowseRecordsResponseList? item, int index) {
          final _goods = item!.orderEvent;
          final _company = _goods?.merchant;

          final image = Commons.getGoodsPoster(_goods?.fileJson);

          int? _price = _goods?.priceYuan;
          for (final GetGoodsInfoResponseDataOnshelfOnshelfSkus sku
              in _goods?.onshelf?.onshelfSkus ?? []) {
            _price ??= sku.price!;
            if (sku.price != null && sku.price! <= _price) {
              _price = sku.price;
            }
          }
          return DSTouchable(
            onPress: () {
              Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
                  parameters: {"code": _goods!.code!, "image": image});
            },
            child: VideoGoodsView(
              companyName: _company?.name,
              goodsName: _goods?.title,
              companyImage: _company?.bgUrls?[0] ?? "",
              price: (_price ?? 0 / 100).toDouble().toString(),
              goodsImage: image,
              logistics: _goods?.product?.typeCode,
              typeCode: _goods?.typeCode,
              typeCodeName: _goods?.typeCodeName,
            ),
          );
        });
  }

  Widget getContent() {
    if (tabController == null) {
      return Container();
    }
    return TabBarView(
        controller: tabController,
        children: _controller.tabList.asMap().keys.map((i) {
          return getListView(i);
        }).toList());

    /*
    return Obx(() {
      return EasyRefresh(
        controller: _controller.easyRefreshController,
        onRefresh: _refresh,
        onLoad: _loadData,
        child: DSWaterfallFlow.builder(
          itemCount: _controller.dataList.length,
          gridDelegate:
              const DSSliverWaterfallFlowDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
          ),
          itemBuilder: (BuildContext context, int index) {
            final _goods = _controller.dataList[index].orderEvent;
            final _company = _goods.merchant;

            final image = Commons.getGoodsPoster(_goods.fileJson.toString());

            int? _price = _goods.priceYuan;
            for (final GetGoodsInfoResponseDataOnshelfOnshelfSkus sku
                in _goods.onshelf?.onshelfSkus ?? []) {
              _price ??= sku.price!;
              if (sku.price != null && sku.price! <= _price) {
                _price = sku.price;
              }
            }
            return DSTouchable(
              onPress: () {
                Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
                    parameters: {"code": _goods.code!, "image": image});
              },
              child: VideoGoodsView(
                companyName: _company?.name,
                goodsName: _goods.title,
                companyImage: _company?.bgUrls?[0] ?? "",
                price: (_price ?? 0 / 100).toDouble().toString(),
                goodsImage: image,
                logistics: _goods.product?.typeCode,
                typeCode: _goods.typeCode,
                typeCodeName: _goods.typeCodeName,
              ),
            );
          },
        ),
      );
    });

     */
  }

  Widget getTab() {
    if (tabController == null) {
      return Container();
    }
    return Container(
      color: DSColors.white,
      child: Obx(() {
        if (_controller.tabList.isEmpty) {
          return Container();
        }

        List<Widget> list = [];

        for (int i = 0; i < _controller.tabList.length; i++) {
          final item = _controller.tabList[i];
          list.add(DSTouchable(
              onPress: () {
                _controller.tabIndex = i;
                tabController!.index = i;
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    item.name ?? "",
                    style: TextStyle(
                        fontSize: 15,
                        color: i == _controller.tabIndex
                            ? DSColors.primaryColor
                            : DSColors.black3),
                  ),
                  const SizedBox(height: 4),
                  if (i == _controller.tabIndex)
                    Container(
                      width: 20,
                      height: 3,
                      color: DSColors.primaryColor,
                    )
                ],
              )));
        }

        if (_controller.tabList.length > 5) {
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Container(
              padding: const EdgeInsets.only(left: 12, top: 12, bottom: 12),
              child: Wrap(
                spacing: 24,
                children: list,
              ),
            ),
          );
        } else {
          return Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: list,
            ),
          );
        }

        /*
        return TabBar(
          controller: tabController,
          labelColor: DSColors.primaryColor,
          labelStyle: const TextStyle(fontSize: 15),
          unselectedLabelColor: DSColors.black3,
          isScrollable: true,
          indicatorSize: TabBarIndicatorSize.label,
          onTap: (index) {
            _controller.tabIndex = index;
          },
          tabs: _controller.tabList.map((item) {
            return Tab(
              text: item.name,
            );
          }).toList(),
        );

         */
      }),
    );
  }
}
