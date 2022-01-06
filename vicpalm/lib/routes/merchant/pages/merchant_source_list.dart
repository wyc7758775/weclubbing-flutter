import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_source_square_repository_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/pages/goods_source_square.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/models/product_type_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/list.dart';

export 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';

@GetXRouteGetPage(
    name: CompanyPageKeys.merchantSourceList, binding: CompanyBinding)

/// 企业货源列表
class MerchantSourceList extends StatefulWidget {
  ///
  const MerchantSourceList({Key? key}) : super(key: key);

  @override
  _MerchantSourceListState createState() => _MerchantSourceListState();
}

class _MerchantSourceListState extends State<MerchantSourceList>
    with SingleTickerProviderStateMixin {
  /// 企业code
  final String merchantCode = Get.arguments.toString();

  /// 控制器
  final controller = Get.find<CompanyController>();

  /// tab滚动控制
  ScrollController? scrollController;

  /// 企业动态分类
  final typeList = <CompanyGoodsTypeList>[].obs;

  /// 索引
  final tabIndex = 0.obs;

  ///
  TabController? tabController;

  /// 没有分类直接显示商品
  final showGoods = false.obs;

  @override
  void initState() {
    super.initState();

    getTypeList();
  }

  Future<void> getTypeList() async {
    final temp = await CompanyController()
        .getMerchantSourceTypeList(merchantCode: merchantCode);

    if (temp.typeList.isNotEmpty) {
      int count = 0;
      for (final info in temp.typeList) {
        count += info.count ?? 0;
      }

      temp.typeList.insert(
        0,
        CompanyGoodsTypeList()
          ..name = "全部"
          ..code = ""
          ..count = count,
      );
      tabController = TabController(length: temp.typeList.length, vsync: this);
      tabController!.addListener(() {
        tabIndex(tabController!.index);
      });

      typeList.clear();
      typeList.addAll(temp.typeList);
    } else {
      showGoods(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "品牌货源",
      body: Column(
        children: [
          getTab(),
          Expanded(child: getContent()),
        ],
      ),
    );
  }

  Widget getContent() {
    return Obx(() {
      if (showGoods.value) {
        return Container(
            padding: const EdgeInsets.all(12), child: getListView(0));
      }
      if (typeList.isEmpty) {
        return Container();
      }
      return Container(
        padding: const EdgeInsets.all(12),
        child: TabBarView(
            controller: tabController,
            children: typeList.asMap().keys.map((i) {
              return getListView(i);
            }).toList()),
      );
    });
  }

  Widget getListView(int index) {
    return DSList<GoodsSourceSquareRepositoryDataList>.waterfallFlow(
        waterfallFlowCrossAxisCount: 2,
        waterfallFlowMainAxisSpacing: 12,
        waterfallFlowCrossAxisSpacing: 12,
        requestNetworkData: (int page) async {
          final result = await controller.getMerchantSourceList(
              merchantCode: merchantCode,
              pageIndex: page,
              categoryCode: typeList.isNotEmpty ? typeList[index].code : "");

          return DSListRequestNetworkResult<
              GoodsSourceSquareRepositoryDataList>(
            noMore: page >= (result.page ?? 1),
            data: result.xList,
          );
        },
        itemBuilder: (GoodsSourceSquareRepositoryDataList item, int index) {
          return DSTouchable(
              onPress: () {
                Get.toNamed<dynamic>(GoodsPageKeys.goodsSourceDetails,
                    parameters: {
                      "code": item.code ?? "",
                    });
              },
              child: GoodsSourceItem(goods: item));
        });
  }

  Widget getTab() {
    return Obx(() {
      scrollController = ScrollController();

      if (typeList.length <= 1) {
        return Container();
      }
      return Container(
        padding: const EdgeInsets.only(top: 12, left: 12, right: 12),
        child: Row(
          children: [
            Expanded(
              child: Obx(() {
                return SingleChildScrollView(
                  controller: scrollController,
                  scrollDirection: Axis.horizontal,
                  child: Wrap(
                    spacing: 15,
                    children: typeList.asMap().keys.map((index) {
                      return DSTouchable(
                          onPress: () {
                            tabIndex(index);
                            tabController!.index = index;

                            if (scrollController!.position.maxScrollExtent -
                                    index * 115 >
                                MediaQuery.of(context).size.width) {
                              scrollController!.animateTo(index * 115,
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.ease);
                            } else {
                              scrollController!.animateTo(
                                  scrollController!.position.maxScrollExtent,
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.ease);
                            }
                          },
                          child: Container(
                            width: 100,
                            height: 30,
                            decoration: BoxDecoration(
                              color: tabIndex.value == index
                                  ? DSColors.primaryColor
                                  : DSColors.white,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Center(
                              child: Text(
                                typeList[index].name ?? "",
                                style: TextStyle(
                                  color: tabIndex.value == index
                                      ? DSColors.white
                                      : DSColors.black,
                                ),
                              ),
                            ),
                          ));
                    }).toList(),
                  ),
                );
              }),
            ),
            const SizedBox(width: 12),
            DSTouchable(
              onPress: () {
                Get.toNamed<dynamic>(CompanyPageKeys.merchantGoodsClass,
                        arguments: typeList)!
                    .then((dynamic value) {
                  if (value != null) {
                    tabIndex.value = value as int;
                    tabController!.index = tabIndex.value;
                    scrollController!.animateTo(tabIndex.value * 115,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.ease);
                  }
                });
              },
              child: Image.asset(
                "assets/images/merchant/icon_merchant_class_more.png",
                width: 20,
              ),
            )
          ],
        ),
      );
    });
  }
}
