import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/pages/merchant_details.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/custom_sliver_delegate.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_chart.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_elite.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_header.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_intro.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_partner.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_partner_news.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_sign_in_live.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_source.dart';
import 'package:com_weclubbing_vicpalm/widgets/extended_nested_scroll_view/src/extended_nested_scroll_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';

/// 普通企业详情
class CompanyDetails extends StatefulWidget {
  ///
  const CompanyDetails({
    Key? key,
    required this.companyInfo,
    required this.helper,
    required this.scrollController,
    required this.physics,
  }) : super(key: key);

  final CompanyInfo companyInfo;

  final MerchantDetailsHelper helper;

  final ScrollController scrollController;

  final ScrollPhysics physics;

  @override
  _CompanyDetailsState createState() => _CompanyDetailsState();
}

class _CompanyDetailsState extends State<CompanyDetails>
    with TickerProviderStateMixin {
  late String merchantCode;

  late CompanyInfo merchantInfo;

  ///
  TabController? tabController;

  ///
  final tabAction = 9.obs;

  /// 标题列表（tab）
  final titleList = <Map>[].obs;

  ///
  final tabIndex = 0.obs;

  ///
  final classIndex = 0.obs;

  /// 动态分类索引
  final typeIndex = 0.obs;

  late TabController goodsTabController;
  late TabController newsTabController;

  @override
  void initState() {
    super.initState();
    merchantCode = widget.companyInfo.merchant!.code!;
    merchantInfo = widget.companyInfo;
    initTitleBarData();
  }

  @override
  Widget build(BuildContext context) {
    return getTemp();
  }

  Widget getTemp() {
    return ExtendedNestedScrollViewWithBounce(
      controller: widget.scrollController,
      physics: widget.physics,
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return <Widget>[
          MerchantHeader(merchantInfo: merchantInfo, helper: widget.helper),
          SliverToBoxAdapter(child: MerchantIntro(merchantInfo: merchantInfo)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: MerchantSignInLive(merchantInfo: merchantInfo),
            ),
          ),
          SliverToBoxAdapter(
            child: MerchantElite(merchantInfo: merchantInfo),
          ),
          SliverToBoxAdapter(
            child: MerchantSource(
              merchantInfo: merchantInfo,
            ),
          ),
          SliverToBoxAdapter(
              child: MerchantPartner(
            merchantInfo: merchantInfo,
          )),
          SliverToBoxAdapter(
              child: MerchantPartnerNews(
            merchantInfo: merchantInfo,
          )),
          SliverToBoxAdapter(
            child: MerchantChart(
              merchantInfo: merchantInfo,
            ),
          ),
          if (titleList.isNotEmpty)
            const SliverToBoxAdapter(
              child: SizedBox(height: 11),
            ),
          SliverPersistentHeader(
            pinned: true,
            delegate: CustomSliverDelegate(
              child: getTabBar(),
              minHeight: 50,
              maxHeight: 50,
            ),
          ),
          SliverToBoxAdapter(
            child: Obx(() {
              if ((tabAction.value == 0 && tabIndex.value == 0) ||
                  (tabAction.value == 1 && tabIndex.value == 1) &&
                      (merchantInfo.companyGoodsType?.typeList ?? []).length >
                          1) {
                return getGoodsTab();
              } else if (((tabAction.value == 0 && tabIndex.value == 1) ||
                      (tabAction.value == 1 && tabIndex.value == 0)) &&
                  (merchantInfo.companyNewsTypes ?? []).length > 1) {
                return getNewsTab();
              } else {
                return Container();
              }
            }),
          ),
        ];
      },
      body: Container(
        padding: const EdgeInsets.only(top: 12),
        child: getDataView(),
      ),
    );

    /*
    return CustomScrollView(
      slivers: [
        MerchantHeader(merchantInfo: merchantInfo, helper: widget.helper),
        SliverToBoxAdapter(child: MerchantIntro(merchantInfo: merchantInfo)),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: MerchantSignInLive(merchantInfo: merchantInfo),
          ),
        ),
        SliverToBoxAdapter(
          child: MerchantElite(merchantInfo: merchantInfo),
        ),
        SliverToBoxAdapter(
          child: MerchantSource(
            merchantInfo: merchantInfo,
          ),
        ),
        SliverToBoxAdapter(
            child: MerchantPartner(
          merchantInfo: merchantInfo,
        )),
        SliverToBoxAdapter(
            child: MerchantPartnerNews(
          merchantInfo: merchantInfo,
        )),
        SliverToBoxAdapter(
          child: MerchantChart(
            merchantInfo: merchantInfo,
          ),
        ),
        SliverPersistentHeader(
          pinned: true,
          delegate: CustomSliverDelegate(
            child: getTabBar(),
            minHeight: 62,
            maxHeight: 62,
          ),
        ),
        SliverToBoxAdapter(
          child: Obx(() {
            if ((tabAction.value == 0 && tabIndex.value == 0) ||
                (tabAction.value == 1 && tabIndex.value == 1) &&
                    (merchantInfo.companyGoodsType?.typeList ?? []).length >
                        1) {
              return getGoodsTab();
            } else if (((tabAction.value == 0 && tabIndex.value == 1) ||
                    (tabAction.value == 1 && tabIndex.value == 0)) &&
                (merchantInfo.companyNewsTypes ?? []).length > 1) {
              return getNewsTab();
            } else {
              return Container();
            }
          }),
        ),
        SliverToBoxAdapter(
          child: getGoodsView(),
        )
      ],
    );

     */
  }

  Widget getContent() {
    return NestedScrollView(
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return [
          MerchantHeader(merchantInfo: merchantInfo, helper: widget.helper),
          SliverToBoxAdapter(child: MerchantIntro(merchantInfo: merchantInfo)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: MerchantSignInLive(merchantInfo: merchantInfo),
            ),
          ),
          SliverToBoxAdapter(
            child: MerchantElite(merchantInfo: merchantInfo),
          ),
          SliverToBoxAdapter(
            child: MerchantSource(
              merchantInfo: merchantInfo,
            ),
          ),
          SliverToBoxAdapter(
              child: MerchantPartner(
            merchantInfo: merchantInfo,
          )),
          SliverToBoxAdapter(
              child: MerchantPartnerNews(
            merchantInfo: merchantInfo,
          )),
          SliverToBoxAdapter(
            child: MerchantChart(
              merchantInfo: merchantInfo,
            ),
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: CustomSliverDelegate(
              child: getTabBar(),
              minHeight: 62,
              maxHeight: 62,
            ),
          ),
          SliverToBoxAdapter(
            child: Obx(() {
              if ((tabAction.value == 0 && tabIndex.value == 0) ||
                  (tabAction.value == 1 && tabIndex.value == 1) &&
                      (merchantInfo.companyGoodsType?.typeList ?? []).length >
                          1) {
                return getGoodsTab();
              } else if (((tabAction.value == 0 && tabIndex.value == 1) ||
                      (tabAction.value == 1 && tabIndex.value == 0)) &&
                  (merchantInfo.companyNewsTypes ?? []).length > 1) {
                return getNewsTab();
              } else {
                return Container();
              }
            }),
          ),
        ];
      },
      body: Obx(() {
        /*
        if (tabAction.value == 0 && tabIndex.value == 0) {
          return getGoodsView();
        } else if (tabAction.value == 0 && tabIndex.value == 1) {
          return getNewsView();
        } else if (tabAction.value == 1 && tabIndex.value == 0) {
          return getNewsView();
        } else if (tabAction.value == 1 && tabIndex.value == 1) {
          return getGoodsView();
        } else if (tabAction.value == 2) {
          return getNewsView();
        } else {
          return Container();
        }


         */
        if (tabAction.value != 2) {
          return TabBarView(
            controller: tabController,
            children: tabAction.value == 0
                ? [
                    getGoodsView(),
                    getNewsView(),
                  ]
                : [
                    getNewsView(),
                    getGoodsView(),
                  ],
          );
        } else if (tabAction.value == 2) {
          return Column(
            children: [getNewsView()],
          );
        } else {
          return Container();
        }
      }),
    );
  }

  Widget getDataView() {
    if (tabAction.value != 2) {
      return TabBarView(
        controller: tabController,
        children: tabAction.value == 0
            ? [
                getGoodsView(),
                getNewsView(),
              ]
            : [
                getNewsView(),
                getGoodsView(),
              ],
      );
    } else if (tabAction.value == 2) {
      return Column(
        children: [getNewsView()],
      );
    } else {
      return Container();
    }
  }

  Widget getGoodsView() {
    return GoodsTabView(
      merchantCode: merchantCode,
      typeList: [],
      // typeList: merchantInfo.companyGoodsType?.typeList ?? [],
      onCreateTabController: (controller) {
        goodsTabController = controller;
      },
    );
  }

  Widget getNewsView() {
    return NewsTabView(
      typeList: merchantInfo.companyNewsTypes ?? [],
      merchantCode: merchantCode,
      helper: widget.helper,
      onCreateTabController: (controller) {
        newsTabController = controller;
      },
    );
  }

  void initTitleBarData() {
    final _configs = merchantInfo.companyInfoConfig;
    final _status = merchantInfo.companyStatus;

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

    List<Map<String, String>> titles = [];
    if (_status != null &&
        ((_status.event ?? 0) > 0 || (_status.eventCount ?? 0) > 0)) {
      /// 智控分店名片里的商品列表和企业动态顺序展示：0（商品列表在前，企业动态在后），1（企业动态在前，商品列表在后），默认0;
      if (tabSort != null) {
        tabController = TabController(length: 2, vsync: this);

        tabController!.addListener(() {
          tabIndex(tabController!.index);
        });
        if (tabSort.value == "0") {
          tabAction(0);
          titles = [
            {"title": tabProduct?.value ?? "活动商品", "tag": "product"},
            {"title": tabNews?.value ?? "企业动态", "tag": "news"}
          ];
        } else {
          tabAction(1);
          titles = [
            {"title": tabNews?.value ?? "企业动态", "tag": "news"},
            {"title": tabProduct?.value ?? "活动商品", "tag": "product"}
          ];
        }
      }
    } else {
      tabAction(2);
      titles = [
        {"title": tabNews?.value ?? "企业动态", "tag": "news"}
      ];
    }

    titleList(titles);
  }

  Widget getTabBar() {
    return Obx(() {
      if (titleList.isEmpty) {
        return Container();
      }

      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: DSColors.white,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: titleList.asMap().keys.map((index) {
                return DSTouchable(
                  onPress: () {
                    tabIndex(index);
                    tabController?.index = index;
                  },
                  child: Column(
                    children: [
                      Text(
                        titleList[index]["title"].toString(),
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: tabIndex.value == index
                              ? DSColors.primaryColor
                              : DSColors.black6,
                        ),
                      ),
                      if (tabIndex.value == index)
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

  Widget getGoodsTab() {
    final typeList = merchantInfo.companyGoodsType?.typeList ?? [];

    if (typeList.length <= 1) {
      return Container();
    }

    return Container(
      color: DSColors.color_F8,
      margin: const EdgeInsets.only(top: 12, left: 12, right: 12),
      child: Row(
        children: [
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Wrap(
                spacing: 15,
                children: typeList.asMap().keys.map((index) {
                  return Obx(() {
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
                            goodsTabController.index = index;
                          },
                          title: typeList[index].name ?? "",
                        ));
                  });
                }).toList(),
              ),
            ),
          ),
          DSTouchable(
            onPress: () {
              Get.toNamed<dynamic>(CompanyPageKeys.merchantGoodsClass,
                      arguments: typeList)!
                  .then((dynamic value) {
                if (value != null) {
                  classIndex.value = value as int;
                  goodsTabController.index = classIndex.value;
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
  }

  Widget getNewsTab() {
    final typeList = merchantInfo.companyNewsTypes ?? [];

    if (typeList.length <= 1) {
      return Container();
    }

    return Container(
      margin: const EdgeInsets.only(top: 12, left: 12, right: 12),
      color: DSColors.color_F8,
      child: Row(
        children: [
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Obx(() {
                return Wrap(
                  spacing: 15,
                  children: typeList.asMap().keys.map((index) {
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
                            tabController!.index = index;
                          },
                          title: typeList[index].typeName ?? "",
                        ));
                  }).toList(),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
