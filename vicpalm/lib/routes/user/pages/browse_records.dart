import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/video_goods.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/browse_records_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/browse_records_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/rendering/sliver_waterfall_flow.dart';
import 'package:weclubbing_design/widgets/list/widgets/waterfall_flow_view.dart';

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

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    Future.delayed(Duration.zero, () {
      _controller.initTagTree().then((value) {
        tabController =
            TabController(length: _controller.tabList.length, vsync: this);

        setState(() {});
      });
    });
  }

  Future<bool> _refresh() async {
    await _loadData();

    return true;
  }

  Future<void> _loadData({bool isRefresh = false}) async {
    if (isRefresh) {
      _controller.page = 1;
    }
    await _controller.getData();
  }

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
                    _controller.clearUserBrowseRecord();
                  });
            },
            child: DSText(
              data: "一键清空",
              style: TextStyle(fontSize: 12, color: DSColors.black3),
            ))
      ],
      appBarColor: DSColors.white,
      titleLabel: "浏览记录",
      titleStyle: TextStyle(color: DSColors.black),
      leadingColor: DSColors.black,
      brightness: Brightness.light,
      body: SafeArea(
        child: Column(
          children: [
            getTab(),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                child: Obx(() {
                  return MediaQuery.removePadding(
                    removeTop: true,
                    removeBottom: true,
                    context: context,
                    child: EasyRefresh(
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
                          final List images =
                              Commons.getGoodsImg(_goods.fileJson ?? "");
                          int? _price = _goods.priceYuan;
                          for (final GetGoodsInfoResponseDataOnshelfOnshelfSkus sku
                              in _goods.onshelf?.onshelfSkus ?? []) {
                            _price ??= sku.price!;
                            if (sku.price != null && sku.price! <= _price) {
                              _price = sku.price;
                            }
                          }
                          final String image =
                              images.isEmpty ? "" : images[0].toString();
                          return DSTouchable(
                            onPress: () {
                              Get.toNamed<dynamic>(
                                  GoodsPageKeys.goodsDetailsPage,
                                  parameters: {
                                    "code": _goods.code!,
                                    "image": image
                                  });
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
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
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
        return TabBar(
          controller: tabController,
          labelColor: DSColors.primaryColor,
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
      }),
    );
  }
}
