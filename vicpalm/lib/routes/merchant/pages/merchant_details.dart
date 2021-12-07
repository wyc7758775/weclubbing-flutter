import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/amap_pois_entity.dart';

import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/video_goods.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_goods_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/merchant_chart_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/merchant_map_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_chart.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/company_news_item.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/custom_sliver_delegate.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_document.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_elite.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_header.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_intro.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_map.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_partner.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_partner_news.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_project_list.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_project_map.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_sign_in_live.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_source.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/controllers/real_estate_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/estate_folds.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/estate_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/rendering/sliver_waterfall_flow.dart';
import 'package:weclubbing_design/widgets/list/widgets/waterfall_flow_view.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';

@GetXRouteGetPage(
    name: CompanyPageKeys.companyDetailsPage, binding: CompanyBinding)

/// 企业详情
class MerchantDetails extends StatefulWidget {
  ///
  const MerchantDetails({Key? key}) : super(key: key);

  @override
  _MerchantDetailsState createState() => _MerchantDetailsState();
}

class _MerchantDetailsState extends State<MerchantDetails> {
  /// 控制器
  final controller = Get.find<CompanyController>();

  final estateController = Get.find<RealEstateController>();

  /// 企业编码
  late String merchantCode;

  /// 企业详情实体
  final merchantInfo = CompanyInfo().obs;

  /// 自控地图数据
  final merchantMapData = MerchantMapInfo().obs;

  /// 行业图表数据
  final merchantChartData = MerchantChartEntity().obs;

  /// 是否显示签到
  final showSign = false.obs;

  /// 是否已签到
  final isSign = false.obs;

  /// 旗下精英数
  final countParent = 0.obs;

  /// 资讯列表页码
  int newsPageIndex = 1;

  /// 资讯列表控制器
  final easyController = EasyRefreshController();

  /// 资讯列表
  final newsDataList = <CompanyNewsList>[].obs;

  /// 楼市资料列表
  final documentList = <EstateFolds>[].obs;

  /// 标题列表（tab）
  final titleList = <Map>[].obs;

  /// tab索引 -- 普通企业
  final currentIndex = 0.obs;

  /// 商品列表页码
  int goodsPageIndex = 1;

  /// 是否显示商品列表
  final showGoodsList = false.obs;

  /// 是否显示动态列表
  final showNewsList = false.obs;

  /// 活动商品的分类
  final goodsClassList = <String>[].obs;

  /// 商品列表
  List<CompanyGoodsList> goodsList = <CompanyGoodsList>[].obs;

  // /// 动态分类
  // final typeList = <String>[].obs;

  /// 动态分类索引
  final typeIndex = 0.obs;

  /// 活动商品分类索引
  final classIndex = 0.obs;

  /// 工具类
  final helper = MerchantDetailsHelper();

  // Offset offsetA = const Offset(15, kToolbarHeight + 100);
  final offsetA = const Offset(15, kToolbarHeight + 100).obs;

  /// 初始化tabBar
  void initTitleBarData() {
    final _configs = merchantInfo.value.companyInfoConfig;
    final _status = merchantInfo.value.companyStatus;

    if (_configs == null) {
      return;
    }

    CompanyInfoConfig? tabNews, tabProduct, tabSort;
    for (final CompanyInfoConfig config in _configs) {
      if (config.type == "clerkNewsName") {
        tabNews = config;
      } else if (config.type == "clerkProductName") {
        tabProduct = config;
      } else if (config.type == "merchantIndexCard") {
        tabSort = config;
      }
    }

    bool showGoods = false;
    bool showNews = false;
    List<Map<String, String>> titles = [];
    if (_status != null &&
        ((_status.event ?? 0) > 0 || (_status.eventCount ?? 0) > 0)) {
      /// 智控分店名片里的商品列表和企业动态顺序展示：0（商品列表在前，企业动态在后），1（企业动态在前，商品列表在后），默认0;
      if (tabSort != null) {
        if (tabSort.value == "0") {
          showGoods = true;
          showNews = false;
          titles = [
            {"title": tabProduct?.value ?? "活动商品", "tag": "product"},
            {"title": tabNews?.value ?? "企业动态", "tag": "news"}
          ];
        } else {
          showGoods = false;
          showNews = true;
          titles = [
            {"title": tabNews?.value ?? "企业动态", "tag": "news"},
            {"title": tabProduct?.value ?? "活动商品", "tag": "product"}
          ];
        }
      }
    } else {
      showNews = true;
      titles = [
        {"title": tabNews?.value ?? "企业动态", "tag": "news"}
      ];
    }

    titleList(titles);
    showGoodsList(showGoods);
    showNewsList(showNews);
  }

  @override
  void initState() {
    super.initState();
    merchantCode = Get.arguments == null ? "" : Get.arguments.toString();

    /// 房地产
    // merchantCode = "664927011885103266";
    //
    // /// 小米
    // merchantCode = "664726862303105221";
    if (merchantCode.isEmpty) {
      DSToast.show(text: "无效的企业编码");
    } else {
      // getData();
    }

    helper.scrollController.addListener(() {
      final of = helper.scrollController.offset;
      double y = helper.newsY +
          helper.headerOffset.value -
          helper.newsHeight -
          MediaQueryData.fromWindow(window).padding.top -
          10;
      if (of > y && helper.tabIndex.value != 1) {
        helper.tabIndex(1);
      } else if (of < y && helper.tabIndex.value != 0) {
        helper.tabIndex(0);
      }
    });
  }

  /// 获取商品列表
  void getGoodsListData() {
    final classCode =
        merchantInfo.value.companyGoodsType?.typeList[classIndex.value].code;
    controller
        .getMerchantGoodsList(
            merchantCode: merchantCode,
            page: goodsPageIndex,
            typeCode: classCode)
        .then((value) {
      if (goodsPageIndex == 1) {
        goodsList.clear();
      }
      if (value.xList.isNotEmpty) {
        goodsList.addAll(value.xList);
      }
    });
  }

  /// 获取自控地图数据
  void getMerchantMapData() {
    controller.getMerchantMapData(merchantCode: merchantCode)
        // .getMerchantMapData(merchantCode: "664726862303105221")
        .then((value) {
      merchantMapData(value);
    });
  }

  /// 获取经营行业图表数据
  void getMerchantChartData() {
    controller.getMerchantChartData(merchantCode: merchantCode).then((value) {
      merchantChartData(value);
    });
  }

  Future<void> getData() async {
    /// 获取企业详情
    final merchant = await controller.getCompanyInfo(merchantCode);
    merchantInfo(merchant);
    if (merchantInfo.value.merchant?.template?.templateCode != "estate") {
      /// 初始化tabBar   普通企业
      initTitleBarData();

      /// 商品列表
      getGoodsListData();

      /// 获取自控地图数据
      getMerchantMapData();

      /// 获取经营行业图表数据
      getMerchantChartData();
    } else {
      /// 项目列表
      estateController.getEstates(storeCode: merchantCode).then((projectList) {
        if ((projectList.xList ?? []).isNotEmpty) {
          helper.estateList(projectList.xList!);
          helper.changeProjectIndex(0);
        }
      });

      /// 楼市文档
      estateController
          .getProjectDocument(merchantCode: merchantCode)
          .then((value) {
        documentList.addAll(value);
      });
    }

    /// 是否显示签到
    controller
        .getMerchantServiceIsVip(merchantCode: merchantCode)
        .then((bool value) {
      showSign(value);
    });

    /// 是否已签到
    controller.checkSignInStatus(merchantCode: merchantCode).then((value) {
      isSign(value);
    });

    /// 旗下精英数
    controller.getMerchantElitesCount(merchantCode: merchantCode).then((value) {
      countParent(value);
    });

    // getNewsDataList();
  }

  /// 资讯
  Future<void> getNewsDataList() async {
    final type = (merchantInfo.value.companyNewsTypes ?? []).isNotEmpty
        ? merchantInfo.value.companyNewsTypes![typeIndex.value].type ?? ""
        : "";

    final value = await controller.getCompanyNewsList(
        merchantCode: merchantCode, page: newsPageIndex, type: type);
    if (newsPageIndex == 1) {
      newsDataList.clear();
    }
    if (value.xList != null) {
      newsDataList.addAll(value.xList!);
      if (newsDataList.length == value.count) {
        easyController.finishLoad(noMore: true);
      }
    } else {
      easyController.finishLoad(noMore: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      showAppBar: false,
      body: DSLoader(
        request: () async {
          await getData();

          return const DSLoaderEvent.done();
        },
        builder: (BuildContext context) {
          return merchantInfo.value.merchant?.template?.templateCode == "estate"
              ? getEState()
              : getMerchant();
        },
      ),
    );
  }

  Widget getEState() {
    return Obx(() {
      return Stack(
        children: [
          Container(
            padding: EdgeInsets.only(
                bottom: MediaQueryData.fromWindow(window).padding.bottom),
            child: EasyRefresh(
              controller: easyController,
              onLoad: () async {
                getNewsDataList();
              },
              child: CustomScrollView(
                controller: helper.scrollController,
                slivers: [
                  /// 头
                  MerchantHeader(
                      merchantInfo: merchantInfo.value, helper: helper),

                  SliverToBoxAdapter(
                      child: MerchantIntro(merchantInfo: merchantInfo.value)),

                  /// 签到
                  SliverToBoxAdapter(
                    child: Obx(() {
                      return MerchantSignInLive(
                        merchantInfo: merchantInfo.value,
                        isSign: isSign.value,
                        showSign: showSign.value,
                      );
                    }),
                  ),

                  /// 精英
                  SliverToBoxAdapter(
                    child: MerchantElite(
                        merchantInfo: merchantInfo.value,
                        countParent: countParent.value),
                  ),
                  SliverToBoxAdapter(
                    child: MerchantSource(
                      merchantInfo: merchantInfo.value,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: MerchantProjectList(
                      helper: helper,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: MerchantProjectMap(
                      helper: helper,
                    ),
                  ),

                  SliverToBoxAdapter(
                    child: getGoodsList(),
                  ),
                  SliverToBoxAdapter(
                    child: Obx(() {
                      if (documentList.isEmpty) {
                        return Container();
                      }
                      return MerchantDocument(
                        documentList: documentList,
                      );
                    }),
                  ),
                  SliverToBoxAdapter(
                    child: getNewsListTitle(),
                  ),
                  SliverToBoxAdapter(
                    child: getMerchantNewsList(),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: offsetA.value.dx,
            top: offsetA.value.dy,
            child: Draggable(
                childWhenDragging: Container(),
                feedback: Material(
                  color: Colors.transparent,
                  child: Image.asset(
                    "assets/images/merchant/icon_merchant_call.png",
                    width: 44,
                    height: 44,
                  ),
                ),
                child: DSTouchable(
                  child: Image.asset(
                    "assets/images/merchant/icon_merchant_call.png",
                    width: 44,
                    height: 44,
                  ),
                ),
                onDraggableCanceled: (Velocity velocity, Offset offset) {
                  double x;
                  double y;
                  if (offset.dx > MediaQuery.of(context).size.width / 2) {
                    x = MediaQuery.of(context).size.width - 44 - 15;
                  } else {
                    x = 15;
                  }

                  double bottomRes = MediaQuery.of(context).size.height -
                      MediaQuery.of(context).padding.bottom -
                      44;

                  if (offset.dy < MediaQuery.of(context).size.height / 2) {
                    if (offset.dy < MediaQuery.of(context).padding.top) {
                      y = MediaQuery.of(context).padding.top + 44;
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
          )
        ],
      );
    });
  }

  /// 最新资讯标题
  Widget getNewsListTitle() {
    Future.delayed(const Duration(milliseconds: 50), () {
      helper.getNewsY();
    });
    return Container(
      key: helper.newsKey,
      margin: const EdgeInsets.only(left: 12, right: 12, top: 12, bottom: 12),
      child: Text(
        "动态",
        style: TextStyle(
          color: DSColors.black,
          fontSize: 17,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  /// 商品列表
  Widget getGoodsList() {
    return DSTouchable(
      child: Container(
        margin: const EdgeInsets.only(left: 12, right: 12, top: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: DSColors.white,
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: DSColors.color_F2),
              child: Center(
                child: Image.asset(
                  "assets/images/merchant/icon_merchant_go.png",
                  width: 28,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "商品列表",
                  style: TextStyle(fontSize: 14, color: DSColors.primaryColor),
                ),
                const SizedBox(
                  height: 6,
                ),
                Text(
                  "快来看看有没有你喜欢的",
                  style: TextStyle(fontSize: 12, color: DSColors.black9),
                ),
              ],
            )),
            Icon(
              Icons.keyboard_arrow_right,
              size: 20,
              color: DSColors.black9,
            )
          ],
        ),
      ),
    );
  }

  Widget getMerchant() {
    return Scaffold(
      backgroundColor: DSColors.color_F8,
      body: Obx(() {
        return EasyRefresh(
          onRefresh: getData,
          onLoad: () async {
            newsPageIndex++;
            getNewsDataList();
          },
          child: CustomScrollView(
            slivers: [
              MerchantHeader(merchantInfo: merchantInfo.value, helper: helper),
              SliverToBoxAdapter(
                  child: MerchantIntro(merchantInfo: merchantInfo.value)),
              SliverToBoxAdapter(
                child: Obx(() {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: MerchantSignInLive(
                        merchantInfo: merchantInfo.value,
                        isSign: isSign.value,
                        showSign: showSign.value),
                  );
                }),
              ),
              SliverToBoxAdapter(
                child: MerchantElite(
                    merchantInfo: merchantInfo.value,
                    countParent: countParent.value),
              ),
              SliverToBoxAdapter(
                child: MerchantSource(
                  merchantInfo: merchantInfo.value,
                ),
              ),
              SliverToBoxAdapter(
                  child: MerchantPartner(
                merchantInfo: merchantInfo.value,
              )),
              SliverToBoxAdapter(
                  child: MerchantPartnerNews(
                merchantInfo: merchantInfo.value,
              )),
              if (merchantChartData.value.value != null ||
                  (merchantMapData.value.xList ?? []).length > 1)
                SliverToBoxAdapter(
                  child: getCompanyChart(),
                ),
              const SliverToBoxAdapter(child: SizedBox(height: 12)),
              SliverPersistentHeader(
                pinned: true,
                delegate: CustomSliverDelegate(
                  child: getTabBar(context),
                  minHeight: 50,
                  maxHeight: 50,
                ),
              ),
              if (showGoodsList.value)
                SliverPersistentHeader(
                    pinned: true,
                    delegate: CustomSliverDelegate(
                        minHeight:
                            (merchantInfo.value.companyGoodsType?.typeList ??
                                            [])
                                        .length >
                                    1
                                ? 60
                                : 12,
                        maxHeight:
                            (merchantInfo.value.companyGoodsType?.typeList ??
                                            [])
                                        .length >
                                    1
                                ? 60
                                : 12,
                        child: getTypeView())),
              if (showGoodsList.value)
                SliverToBoxAdapter(child: getGoods(context)),
              if (showGoodsList.value && newsDataList.isNotEmpty)
                SliverToBoxAdapter(
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 80, vertical: 30),
                    child: DSTouchable(
                      onPress: () {
                        showNewsList(true);
                        showGoodsList(false);
                      },
                      child: Container(
                        height: 32,
                        decoration: BoxDecoration(
                          border: Border.all(color: DSColors.primaryColor),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(20)),
                        ),
                        child: Center(
                          child: Text(
                            "点击查看企业动态",
                            style: TextStyle(
                                color: DSColors.primaryColor, fontSize: 15),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              if (showNewsList.value)
                SliverPersistentHeader(
                    pinned: true,
                    delegate: CustomSliverDelegate(
                        minHeight: 60, maxHeight: 60, child: getNewsType())),
              if (showNewsList.value)
                SliverToBoxAdapter(
                  child: getMerchantNewsList(),
                )
            ],
          ),
        );
      }),
    );
  }

  /// 企业动态
  Widget getNewsType() {
    return Container(
      color: DSColors.color_F8,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /*
          Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              margin: const EdgeInsets.only(top: 10),
              child: DSText(
                data: "动态",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: DSColors.black),
              )),
          */
          getTypeView(),
        ],
      ),
    );
  }

  /// 分类
  Widget getTypeView() {
    return Obx(() {
      List<Widget> list = [];

      if (showGoodsList.value) {
        final _goodsType = merchantInfo.value.companyGoodsType;
        if (_goodsType == null) {
          return Container();
        }

        list = (_goodsType.typeList).asMap().keys.map((index) {
          return DSTagTheme(
              data: DSTagThemeData(
                color: classIndex.value == index
                    ? DSColors.primaryColor
                    : DSColors.white,
                titleStyle: TextStyle(
                  color: classIndex.value == index
                      ? DSColors.white
                      : DSColors.black,
                ),
              ),
              child: DSTag(
                click: () {
                  classIndex.value = index;
                  goodsPageIndex = 1;
                  getGoodsListData();
                },
                title: _goodsType.typeList[index].name ?? "",
              ));
        }).toList();
      } else {
        final _newsType = merchantInfo.value.companyNewsTypes;
        if (_newsType == null) {
          return Container();
        }

        list = _newsType.asMap().keys.map((index) {
          return DSTagTheme(
              data: DSTagThemeData(
                color: typeIndex.value == index
                    ? DSColors.primaryColor
                    : DSColors.white,
                titleStyle: TextStyle(
                  color: typeIndex.value == index
                      ? DSColors.white
                      : DSColors.black,
                ),
              ),
              child: DSTag(
                click: () {
                  typeIndex.value = index;
                  newsPageIndex = 1;
                  Future.delayed(Duration.zero, () {
                    getNewsDataList();
                  });
                },
                title: _newsType[index].typeName ?? "",
              ));
        }).toList();
      }

      return list.length > 1
          ? Container(
              height: 60,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              color: DSColors.color_F8,
              child: Row(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Wrap(
                        spacing: 15,
                        children: list,
                      ),
                    ),
                  ),
                  if (showGoodsList.value)
                    DSTouchable(
                      onPress: () {
                        Get.toNamed<dynamic>(CompanyPageKeys.merchantGoodsClass,
                                arguments: merchantInfo
                                        .value.companyGoodsType?.typeList ??
                                    [])!
                            .then((dynamic value) {
                          if (value != null) {
                            classIndex.value = value as int;
                            goodsPageIndex = 1;
                            getGoodsListData();
                          }
                        });
                      },
                      child: Image.asset(
                        "assets/images/merchant/icon_merchant_class_more.png",
                        width: 20,
                      ),
                    ),
                ],
              ),
            )
          : Container();
    });
  }

  Widget getMerchantNewsList() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        removeBottom: true,
        /*
        child:
            DSList<CompanyNewsList>.list(requestNetworkData: (int page) async {
          final type = (merchantInfo.value.companyNewsTypes ?? []).isNotEmpty
              ? merchantInfo.value.companyNewsTypes![typeIndex.value].type ?? ""
              : "";

          final value = await controller.getCompanyNewsList(
              merchantCode: merchantCode, page: page, type: type);
          if (newsPageIndex == 1) {
            newsDataList.clear();
          }
          if (value.xList != null) {
            newsDataList.addAll(value.xList!);
          }

          return DSListRequestNetworkResult(
            noMore: value.page == page,
            data: value.xList!,
          );
        }, itemBuilder: (CompanyNewsList item, int index) {
          return CompanyNewsItem(
            dataList: newsDataList,
            index: index,
            helper: helper,
          );
        }),
        */
        child: Obx(() {
          return ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: newsDataList.length,
            itemBuilder: (BuildContext context, int index) {
              return CompanyNewsItem(
                dataList: newsDataList,
                index: index,
                helper: helper,
              );
            },
          );
        }),
      ),
    );
  }

  /// 图表
  Widget getCompanyChart() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          color: DSColors.white),
      child: Column(
        children: [
          // MapWidget(),
          Obx(() {
            if ((merchantMapData.value.xList ?? []).isEmpty) {
              return Container();
            }
            return MerchantMap(
              dataList: merchantMapData.value.xList!,
              width: MediaQuery.of(context).size.width - 48,
              height: MediaQuery.of(context).size.width - 48 - 30,
            );
          }),
          Obx(() {
            if (merchantChartData.value.value == null) {
              return Container();
            }
            return MerchantChartCircular(data: merchantChartData.value);
          }),
        ],
      ),
    );
  }

  /// 标题栏tabBar
  Widget getTabBar(BuildContext context) {
    return Obx(() {
      if (titleList.isEmpty) {
        return Container();
      }

      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10), topRight: Radius.circular(10)),
          color: DSColors.white,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: titleList.asMap().keys.map((index) {
                bool isCheck = false;
                if (titleList[index]["tag"].toString() == "product" &&
                    showGoodsList.value) {
                  isCheck = true;
                }
                if (titleList[index]["tag"].toString() == "news" &&
                    showNewsList.value) {
                  isCheck = true;
                }
                return DSTouchable(
                  onPress: () {
                    if (titleList[index]["tag"].toString() == "product") {
                      showGoodsList(true);
                      showNewsList(false);
                    } else {
                      showGoodsList(false);
                      showNewsList(true);
                    }
                  },
                  child: Column(
                    children: [
                      Text(
                        titleList[index]["title"].toString(),
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color:
                              isCheck ? DSColors.primaryColor : DSColors.black6,
                        ),
                      ),
                      if (isCheck)
                        Container(
                          height: 3,
                          width: 28,
                          margin: const EdgeInsets.only(top: 2),
                          decoration: BoxDecoration(
                            color: DSColors.primaryColor,
                            borderRadius:
                                const BorderRadius.all(Radius.circular(2)),
                          ),
                        )
                    ],
                  ),
                );
              }).toList(),
            )
          ],
        ),
      );
    });
  }

  /// 活动商品
  Widget getGoods(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        removeBottom: true,
        child: Obx(() {
          return DSWaterfallFlow.builder(
            itemCount: goodsList.length, //_homeController.productList.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate:
                const DSSliverWaterfallFlowDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemBuilder: (BuildContext context, int index) {
              final _goods = goodsList[index];
              final _company = _goods.merchant;
              // final Map<String, dynamic> _goodsImages = json.decode(
              //   _goods.fileJson.toString(),
              // ) as Map<String, dynamic>;

              final image = Commons.getGoodsPoster(_goods.fileJson.toString());

              return DSTouchable(
                onPress: () {
                  Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
                      parameters: {"code": _goods.code});
                },
                child: VideoGoodsView(
                  // id: _goods.id,
                  companyName: _company.name,
                  goodsName: _goods.title,
                  companyImage: _company.bgUrls[0],
                  price: _goods.minPriceYuan,
                  goodsImage: image,
                  goodsProductType: _goods.product.typeCode,
                  logistics: _goods.addressType,
                  typeCode: _goods.typeCode,
                ),
              );
            },
          );
        }),
      ),
    );
  }
}

/// 企业详情的工具类，跨组件的变量都搁这儿
class MerchantDetailsHelper {
  /// 项目列表
  final estateList = <EstateListList>[].obs;

  /// 当前头滚动高度
  final headerOffset = 0.0.obs;

  /// 是否收藏
  final isFavorites = false.obs;

  /// 滚动控制器
  final ScrollController scrollController = ScrollController();

  /// tabBar索引 房地产有TabBar
  final tabIndex = 0.obs;

  /// 资讯列表标题头的key
  final GlobalKey newsKey = GlobalKey();

  /// 最大组件，企业头背景的key，用于计算高度
  final GlobalKey headerKey = GlobalKey();

  /// 项目列表索引
  final projectIndex = 0.obs;

  /// 当前资讯标题Y
  double newsY = 0;

  /// 当前资讯高
  double newsHeight = 0;

  /// 地图数据
  final mapDataList = <Map>[].obs;

  /// 当前项目
  final estate = EstateListList().obs;

  /// 切换项目
  void changeProjectIndex(int index) {
    projectIndex(index);
    estate(estateList[index]);
    getMapData();
  }

  /// 获取地图数据
  Future<void> getMapData() async {
    String tag = "";
    if ((estate.value.orderRealEstateAttach?.estateSurroundingInfos ?? [])
        .isNotEmpty) {
      tag = estate
              .value.orderRealEstateAttach!.estateSurroundingInfos![0].title ??
          "";
    }

    double lat = double.parse(estate.value.orderRealEstateAttach?.lat ?? "0");
    double lng = double.parse(estate.value.orderRealEstateAttach?.lng ?? "0");

    if (tag.isNotEmpty) {
      if (tag.startsWith("[")) {
        tag = tag.replaceAll("[", "");
      }
      if (tag.endsWith("]")) {
        tag = tag.replaceAll("]", "");
      }
      final tempList = tag.split(",");

      for (int i = 0; i < tempList.length; i++) {
        final tagStr = tempList[i];
        final item = <String, dynamic>{};

        item["title"] = tagStr;
        switch (tagStr) {
          case "交通":
            item["type"] = "公交车站|地铁站";
            item["key"] = "公交车站|地铁站";
            item["icon"] = "assets/images/estate/icon_bus.png";
            item["data"] = <AmapPoisPois>[].obs;
            break;
          case "餐饮":
            item["key"] = "餐饮";
            item["type"] = "";
            item["icon"] = "assets/images/estate/icon_ranstuarant.png";
            item["data"] = <AmapPoisPois>[].obs;
            break;
          case "学校":
            item["key"] = "学校";
            item["type"] = "";
            item["icon"] = "assets/images/estate/icon_school.png";
            item["data"] = <AmapPoisPois>[].obs;
            break;
          case "银行":
            item["key"] = "银行";
            item["type"] = "";
            item["icon"] = "assets/images/estate/icon_bank.png";
            item["data"] = <AmapPoisPois>[].obs;
            break;
          case "购物":
            item["key"] = "购物";
            item["type"] = "";
            item["icon"] = "assets/images/estate/icon_shopping_cart.png";
            item["data"] = <AmapPoisPois>[].obs;
            break;
          case "医院":
            item["key"] = "医院";
            item["type"] = "";
            item["icon"] = "assets/images/estate/icon_hospital.png";
            item["data"] = <AmapPoisPois>[].obs;
            break;
          case "机构":
            item["key"] = "机构";
            item["type"] = "";
            item["icon"] = "assets/images/estate/icon_company.png";
            item["data"] = <AmapPoisPois>[].obs;
            break;
        }

        mapDataList.add(item);
      }

      for (int i = 0; i < mapDataList.length; i++) {
        final item = mapDataList[i];
        final data = item["data"] as RxList<AmapPoisPois>;
        final result = await Get.find<CompanyController>().getEstateMapAround(
          lat: lat,
          lng: lng,
          key: item["key"].toString(),
          type: item["type"].toString(),
          radius: 20000,
        );

        data.addAll(result);
      }
    }
  }

  /// 获取资讯列表高度Y
  Map<String, double> getNewsY() {
    final temp = newsKey.currentContext!.findRenderObject() as RenderBox;

    double y = temp.localToGlobal(Offset.zero).dy;

    newsY = y;

    newsHeight = temp.size.height;

    return {"y": y, "height": temp.size.height};
  }
}
