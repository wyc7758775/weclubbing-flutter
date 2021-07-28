import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/video_goods.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_goods_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/custom_sliver_delegate.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/rendering/sliver_waterfall_flow.dart';
import 'package:weclubbing_design/widgets/list/widgets/waterfall_flow_view.dart';
import 'package:weclubbing_design/widgets/swipe/swipe.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_container_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_indicator_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_styles.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

@GetXRouteGetPage(
    name: CompanyPageKeys.companyDetailsPage, binding: CompanyBinding)

/// 企业详情
class CompanyDetails extends StatefulWidget {
  ///
  const CompanyDetails({Key? key}) : super(key: key);

  @override
  _CompanyDetailsState createState() => _CompanyDetailsState();
}

class _CompanyDetailsState extends State<CompanyDetails> {
  /// 控制器
  final _companyController = Get.find<CompanyController>();

  /// 企业编码
  late String _merchantCode;

  /// 商品列表
  List<CompanyGoodsList> goodsList = <CompanyGoodsList>[].obs;

  /// 动态列表
  List<CompanyNewsList> newsList = <CompanyNewsList>[].obs;

  int page = 1;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _merchantCode = Get.arguments == null ? "" : Get.arguments.toString();

    if (_merchantCode.isEmpty) {
      DSToast.show(text: "无效的企业编码");
    } else {
      Future.delayed(Duration.zero, () async {
        await _companyController.getCompanyInfoFromRemote(_merchantCode);

        /// 记录访问
        await _companyController.merchantHot(_merchantCode);

        getGoodsList();

        getNewsList();
      });
    }
  }

  /// 获取商品数据
  Future<bool> getGoodsList() async {
    final temp = await _companyController.getCompanyGoods(_merchantCode, page);
    if (temp.xList.isNotEmpty) {
      goodsList.addAll(temp.xList);
    }
    return true;
  }

  /// 获取动态数据
  Future<bool> getNewsList() async {
    final temp = await _companyController.getCompanyNews(_merchantCode, page);
    if (temp.xList.isNotEmpty) {
      newsList.addAll(temp.xList);
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DSColors.color_F8,
      body: Obx(() {
        return CustomScrollView(
          slivers: [
            SliverPersistentHeader(
              pinned: true,
              delegate: CompanyHeader(
                  minHeight: MediaQuery.of(context).padding.top + 50,
                  maxHeight: 430,
                  merchantCode: _merchantCode),
            ),
            SliverToBoxAdapter(
              child: getCompanyChart(),
            ),
            SliverToBoxAdapter(
              child: getSign(),
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: CustomSliverDelegate(
                child: getTabBar(context),
                minHeight: 50,
                maxHeight: 50,
              ),
            ),
            if (_companyController.currentIndex == 0)
              SliverPersistentHeader(
                  pinned: true,
                  delegate: CustomSliverDelegate(
                      minHeight: 60, maxHeight: 60, child: getTypeView())),
            if (_companyController.currentIndex == 0)
              SliverToBoxAdapter(child: getGoods(context)),
            if (_companyController.currentIndex == 0)
              SliverToBoxAdapter(
                child: Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 80, vertical: 30),
                  child: DSTouchable(
                    onPress: () {
                      _companyController.currentIndex = 1;
                    },
                    child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(20)),
                          color: DSColors.white),
                      child: Center(
                        child: DSText(
                          data: "点击查看企业动态",
                          style: TextStyle(
                              color: DSColors.primaryColor, fontSize: 18),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            if (_companyController.currentIndex == 1)
              SliverToBoxAdapter(child: getAddress()),
            if (_companyController.currentIndex == 1)
              SliverToBoxAdapter(child: getOther()),
            if (_companyController.currentIndex == 1)
              SliverPersistentHeader(
                  pinned: true,
                  delegate: CustomSliverDelegate(
                      minHeight: 97, maxHeight: 97, child: getNewsType())),
            if (_companyController.currentIndex == 1)
              SliverToBoxAdapter(
                child: getCompanyNews(context),
              )
          ],
        );
      }),
    );
  }

  /// 企业动态
  Widget getCompanyNews(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        removeBottom: true,
        child: Obx(() {
          return ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: 1,//newsList.length,
            itemBuilder: (BuildContext context, int index) {

              final _news = newsList[index];

              return CompanyNewsItem(
                news: _news,
              );
            },
          );
        }),
      ),
    );
  }

  /// 企业动态
  Widget getNewsType() {
    return Container(
      color: DSColors.color_F8,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
          getTypeView(),
        ],
      ),
    );
  }

  /// 企业地址
  Widget getAddress() {
    return Obx(() {
      final _company = _companyController.companyMap[_merchantCode]?.merchant;
      if (_company == null) {
        return Container();
      }

      final String intro = _company.intro ?? "";

      return Container(
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.only(left: 10, top: 20),
        decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            color: DSColors.white),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: DSColors.color_E5)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 16,
                    color: DSColors.black9,
                  ),
                  const SizedBox(
                    width: 6,
                  ),
                  Expanded(
                      child: DSText(
                    data: _company.addr,
                    style: TextStyle(fontSize: 12, color: DSColors.black),
                  )),
                  DSTouchable(
                      onPress: () async {
                        final url =
                            '${Platform.isAndroid ? 'android' : 'ios'}amap://navi?sourceApplication=amap&lat=${_company.merchantCity.lat}&lon=${_company.merchantCity.lng}&dev=0&style=2';

                        final bool canLaunchUrl = await canLaunch(url);

                        if (!canLaunchUrl) {
                          DSToast.show(text: '未检测到高德地图~');
                        }

                        await launch(url);
                      },
                      child: Container(
                        width: 50,
                        decoration: BoxDecoration(
                          border: Border(
                              left: BorderSide(color: DSColors.color_E5)),
                        ),
                        child: Center(
                          child: DSText(
                            data: "导航",
                            style:
                                TextStyle(fontSize: 12, color: DSColors.black9),
                          ),
                        ),
                      ))
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.only(top: 25, bottom: 20),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.list_alt_rounded,
                      color: DSColors.black9,
                      size: 16,
                    ),
                    const SizedBox(
                      width: 6,
                    ),
                    Expanded(
                      child: DSText(
                        data: intro,
                        style: TextStyle(fontSize: 12, color: DSColors.black),
                        overflow: _companyController.showDetails
                            ? TextOverflow.visible
                            : TextOverflow.ellipsis,
                        maxLines: _companyController.showDetails ? null : 3,
                      ),
                    ),
                    DSTouchable(
                      onPress: () {
                        _companyController.showDetails =
                            !_companyController.showDetails;
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 50,
                            child: Center(
                              child: Icon(
                                _companyController.showDetails
                                    ? Icons.keyboard_arrow_up
                                    : Icons.keyboard_arrow_down,
                                color: DSColors.black9,
                                size: 15,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      );
    });
  }

  /// 精英、合伙人、合伙人动态
  Widget getOther() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      child: Column(
        children: [
          Container(
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(10)),
              color: DSColors.white,
            ),
            child: Row(
              children: [
                Container(
                  margin: const EdgeInsets.only(right: 15),
                  width: 25,
                  height: 25,
                  decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                      color: DSColors.black3),
                  child: Center(
                    child: Icon(
                      Icons.flag,
                      color: DSColors.white,
                      size: 18,
                    ),
                  ),
                ),
                Expanded(
                  child: DSText(
                    data: "旗下精英",
                    style: TextStyle(color: DSColors.black, fontSize: 14),
                  ),
                ),
                Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    Positioned(
                      bottom: 0,
                      left: 8,
                      right: 8,
                      child: Container(
                        height: 8,
                        color: DSColors.color_F8CA93,
                      ),
                    ),
                    Row(
                      children: [
                        DSText(
                          data: "3266",
                          style: TextStyle(fontSize: 18, color: DSColors.black),
                        ),
                        DSText(
                          data: "人",
                          style: TextStyle(fontSize: 12, color: DSColors.black),
                        ),
                      ],
                    )
                  ],
                )
              ],
            ),
          ),
          Container(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            margin: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(10)),
              color: DSColors.primaryColor.withOpacity(0.2),
            ),
            child: Row(
              children: [
                Container(
                  margin: const EdgeInsets.only(right: 10),
                  width: 15,
                  height: 15,
                  decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                      color: DSColors.primaryColor),
                  child: Center(
                    child: Icon(
                      Icons.star,
                      color: DSColors.white,
                      size: 10,
                    ),
                  ),
                ),
                Expanded(
                  child: DSText(
                    data: "申请成为合伙人",
                    style:
                        TextStyle(color: DSColors.primaryColor, fontSize: 12),
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_right,
                  size: 18,
                  color: DSColors.primaryColor,
                )
              ],
            ),
          ),
          Container(
            height: 70,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.all(Radius.circular(10)),
              color: DSColors.white,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      DSText(
                        data: "合伙人动态",
                        style: TextStyle(
                            fontSize: 14,
                            color: DSColors.primaryColor,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(
                        height: 6,
                      ),
                      DSText(
                        data: "查看当日最热合伙人等",
                        style: TextStyle(fontSize: 12, color: DSColors.black),
                      ),
                    ],
                  ),
                ),
                DSTouchable(
                    child: DSText(
                  data: "查看动态",
                  style: TextStyle(color: DSColors.black9),
                )),
              ],
            ),
          )
        ],
      ),
    );
  }

  /// 分类
  Widget getTypeView() {
    return Obx(() {
      List<Widget> list = [];

      if (_companyController.currentIndex == 0) {
        final _goodsType =
            _companyController.companyMap[_merchantCode]?.companyGoodsType;
        if (_goodsType == null) {
          return Container();
        }

        list = _goodsType.typeList.asMap().keys.map((index) {
          return DSTagTheme(
              data: DSTagThemeData(
                color: _companyController.classIndex == index
                    ? DSColors.primaryColor
                    : DSColors.white,
                titleStyle: TextStyle(
                  color: _companyController.classIndex == index
                      ? DSColors.white
                      : DSColors.black,
                ),
              ),
              child: DSTag(
                click: () {
                  _companyController.classIndex = index;
                },
                title: _goodsType.typeList[index].name,
              ));
        }).toList();
      } else {
        final _newsType =
            _companyController.companyMap[_merchantCode]?.companyNewsTypes;
        if (_newsType == null) {
          return Container();
        }

        list = _newsType.asMap().keys.map((index) {
          return DSTagTheme(
              data: DSTagThemeData(
                color: _companyController.typeIndex == index
                    ? DSColors.primaryColor
                    : DSColors.white,
                titleStyle: TextStyle(
                  color: _companyController.typeIndex == index
                      ? DSColors.white
                      : DSColors.black,
                ),
              ),
              child: DSTag(
                click: () {
                  _companyController.typeIndex = index;
                },
                title: _newsType[index].typeName,
              ));
        }).toList();
      }

      return Container(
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
            if (_companyController.currentIndex == 0)
              DSTouchable(
                onPress: () {},
                child: Icon(
                  Icons.view_quilt_outlined,
                  color: DSColors.black,
                  size: 20,
                ),
              ),
          ],
        ),
      );
    });
  }

  /// 标题栏tabBar
  Widget getTabBar(BuildContext context) {
    return Obx(() {
      final _configs =
          _companyController.companyMap[_merchantCode]?.companyInfoConfig;
      final _status =
          _companyController.companyMap[_merchantCode]?.companyStatus;

      if (_configs == null) {
        return Container();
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

      List<String> titles = ["活动商品", "企业动态"];
      if (_status != null && (_status.event > 0 || _status.eventCount > 0)) {
        /// 智控分店名片里的商品列表和企业动态顺序展示：0（商品列表在前，企业动态在后），1（企业动态在前，商品列表在后），默认0;
        if (tabSort != null) {
          if (tabSort.value == "0") {
            titles = [tabProduct?.value ?? "活动商品", tabNews?.value ?? "企业动态"];
          } else {
            titles = [tabNews?.value ?? "企业动态", tabProduct?.value ?? "活动商品"];
          }
        }
      } else {
        titles = [tabNews?.value ?? "企业动态"];
      }

      return Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10), topRight: Radius.circular(10)),
          color: DSColors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: titles.asMap().keys.map((index) {
            return DSTouchable(
              onPress: () {
                _companyController.currentIndex = index;
              },
              child: Column(
                children: [
                  DSText(
                    data: titles[index],
                    style: TextStyle(
                        fontSize: 18,
                        color: _companyController.currentIndex == index
                            ? DSColors.primaryColor
                            : DSColors.black6,
                        fontWeight: FontWeight.bold),
                  ),
                  if (_companyController.currentIndex == index)
                    Container(
                      height: 4,
                      width: 15,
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
        ),
      );
    });
  }

  /// 图表
  Widget getCompanyChart() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      height: 660,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          color: DSColors.white),
    );
  }

  /// 签到
  Widget getSign() {
    return Container(
      height: 55,
      margin: const EdgeInsets.only(left: 12, right: 12, bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          color: DSColors.white),
      child: Row(
        children: [
          Icon(
            Icons.today_outlined,
            color: DSColors.primaryColor,
            size: 30,
          ),
          const SizedBox(
            width: 8,
          ),
          Expanded(
              child: DSText(
            data: "签到领积分",
            style: TextStyle(fontSize: 14, color: DSColors.primaryColor),
          )),
          DSTouchable(
              child: Container(
            width: 65,
            height: 30,
            decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(17.5)),
                color: DSColors.primaryColor),
            child: Center(
              child: DSText(
                data: "签到",
                style: TextStyle(fontSize: 14, color: DSColors.white),
              ),
            ),
          ))
        ],
      ),
    );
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
              final Map<String, dynamic> _goodsImages = json.decode(
                _goods.fileJson.toString(),
              ) as Map<String, dynamic>;
              final List<String> images = (_goodsImages["illustration"] as List)
                  .map((dynamic e) => e.toString())
                  .toList();
              return DSTouchable(
                onPress: () {
                  Get.toNamed<dynamic>(GoodsPageKeys.goodsDetailsPage,
                      arguments: _goods.code);
                },
                child: VideoGoodsView(
                  id: _goods.id,
                  companyName: _company.name,
                  goodsName: _goods.title,
                  companyImage: _company.bgUrls[0],
                  price: _goods.minPriceYuan,
                  goodsImage: images[0],
                ),
              );
            },
          );
        }),
        // child: DSList.waterfallFlow(
        //
        //   dataToJson: (item) {
        //
        // }, itemBuilder: (Object? item, int index) {
        //
        // }, dataFromJson: (Map<String, dynamic> ) {
        //
        // }, requestNetworkData: (int pageIndex) {
        //
        // },
        //
        // ),
      ),
    );
  }
}

/// 企业头部
class CompanyHeader extends SliverPersistentHeaderDelegate {
  /// 控制器
  final _companyController = Get.find<CompanyController>();

  /// 最小高度
  final double minHeight;

  /// 最大高度
  final double maxHeight;

  ///
  final String merchantCode;

  ///
  CompanyHeader(
      {required this.minHeight,
      required this.maxHeight,
      required this.merchantCode});

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    final double opacity = shrinkOffset / (maxHeight - 50) >= 1
        ? 1
        : shrinkOffset / (maxHeight - 50);

    return Container(
      color: DSColors.color_F8,
      child: Container(
        color: Colors.white,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (shrinkOffset <= maxHeight - 100)
              getSwiper(context, shrinkOffset),
            getNav(context, opacity),
            if (shrinkOffset <= maxHeight - 100)
              Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: getCompanyMessage(shrinkOffset))
          ],
        ),
      ),
    );
  } // 头部展示

  /// 商品轮播
  Widget getSwiper(BuildContext context, double shrinkOffset) {
    return Opacity(
      opacity: 1 - shrinkOffset / maxHeight,
      child: Container(
        padding: const EdgeInsets.only(bottom: 130),
        child: Obx(() {
          final company = _companyController.companyMap[merchantCode]?.merchant;
          if (company == null) {
            return Container();
          }
          return DSSwipe(
            styles: DSSwipeStyles(
              containerStyles: DSSwipeContainerStyles(
                height: 300,
              ),
              indicatorStyles: DSSwipeIndicatorStyles(
                width: 4,
                height: 4,
              ),
            ),
            children: company.albumBg.asMap().keys.map((index) {
              final String url = company.albumBg[index];
              return Image.network(
                url,
                height: 300,
                fit: BoxFit.cover,
                scale: 1 - index / 10,
              );
            }).toList(),
          );
        }),
      ),
    );
  }

  /// 企业信息
  Widget getCompanyMessage(double shrinkOffset) {
    return Obx(() {
      final company = _companyController.companyMap[merchantCode]?.merchant;
      if (company == null) {
        return Container();
      }
      return Opacity(
        opacity: 1 - shrinkOffset / maxHeight,
        child: Container(
          color: DSColors.color_F8,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          height: 130,
          child: Column(
            children: [
              Container(
                height: 84,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(8),
                      topLeft: Radius.circular(8)),
                  color: DSColors.white,
                ),
                child: Row(
                  children: [
                    Image.network(
                      company.bgUrls.isNotEmpty ? company.bgUrls[0] : "",
                      width: 40,
                      height: 40,
                      fit: BoxFit.cover,
                    ),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.only(left: 6),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                DSText(
                                  data: company.name,
                                  style: TextStyle(
                                      fontSize: 14,
                                      color: DSColors.black,
                                      fontWeight: FontWeight.bold),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 2, horizontal: 3),
                                  decoration: BoxDecoration(
                                      color: DSColors.color_FFB74D,
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(20))),
                                  child: const DSText(
                                    data: "智控",
                                    style: TextStyle(fontSize: 8),
                                  ),
                                )
                              ],
                            ),
                            Row(
                              children: [
                                DSText(
                                  data: company.tagNameBig,
                                  style: TextStyle(
                                      fontSize: 10, color: DSColors.black6),
                                ),
                                const SizedBox(
                                  width: 15,
                                ),
                                DSText(
                                  data: "${company.followCount}关注",
                                  style: TextStyle(
                                      fontSize: 10, color: DSColors.black6),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
              Container(
                height: 1,
                color: DSColors.color_E5,
                child: Row(),
              ),
              Container(
                height: 45,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                      bottomRight: Radius.circular(8),
                      bottomLeft: Radius.circular(8)),
                  color: DSColors.white,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    DSTouchable(
                      onPress: () {},
                      child: Row(
                        children: [
                          Icon(
                            Icons.favorite_outline,
                            color: DSColors.black6,
                            size: 20,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          DSText(
                            data: "收藏企业",
                            style:
                                TextStyle(color: DSColors.black6, fontSize: 12),
                          )
                        ],
                      ),
                    ),
                    DSTouchable(
                      onPress: () {},
                      child: Row(
                        children: [
                          Icon(
                            Icons.phone_in_talk_outlined,
                            color: DSColors.black6,
                            size: 20,
                          ),
                          const SizedBox(
                            width: 5,
                          ),
                          DSText(
                            data: "致电联系",
                            style:
                                TextStyle(color: DSColors.black6, fontSize: 12),
                          )
                        ],
                      ),
                    ),
                    DSTouchable(
                      onPress: () {},
                      child: Row(
                        children: [
                          DSText(
                            data: "企业展示",
                            style:
                                TextStyle(color: DSColors.black6, fontSize: 12),
                          ),
                          Icon(
                            Icons.keyboard_arrow_right,
                            color: DSColors.black6,
                            size: 18,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  /// 导航
  Widget getNav(BuildContext context, double opacity) {
    return Positioned(
      top: MediaQuery.of(context).padding.top,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            DSTouchable(
              onPress: () {
                Get.back<dynamic>();
              },
              child: Container(
                margin: const EdgeInsets.only(left: 12),
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(50)),
                    color: opacity == 1
                        ? DSColors.white
                        : DSColors.black.withOpacity(0.5)),
                child: Icon(
                  Icons.keyboard_arrow_left,
                  size: 30,
                  color: opacity == 1 ? DSColors.black : DSColors.white,
                ),
              ),
            ),
            Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(50)),
                      color: opacity == 1
                          ? DSColors.white
                          : DSColors.black.withOpacity(0.5)),
                  child: DSIcon(
                    icon: Iconfont.iconShoppingCart,
                    size: 20,
                    color: opacity == 1 ? DSColors.black : DSColors.white,
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 10, right: 12),
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(50)),
                      color: opacity == 1
                          ? DSColors.white
                          : DSColors.black.withOpacity(0.5)),
                  child: DSIcon(
                    icon: Iconfont.iconShareBack,
                    size: 20,
                    color: opacity == 1 ? DSColors.black : DSColors.white,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  @override
  double get maxExtent => maxHeight;

  @override
  double get minExtent => minHeight;

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) => true;
}

/// 企业动态
class CompanyNewsItem extends StatefulWidget {
  ///
  const CompanyNewsItem({
    Key? key,
    required this.news,
  }) : super(key: key);

  /// 类型
  final CompanyNewsList news;

  @override
  _CompanyNewsItemState createState() => _CompanyNewsItemState();
}

class _CompanyNewsItemState extends State<CompanyNewsItem> {

  ui.Image? imageP;

  @override
  Widget build(BuildContext context){
    return Container(
      padding: const EdgeInsets.only(left: 12, right: 12, top: 12),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        color: DSColors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          getHead(),
          getBody(),
          getGoods(),
          getFoot(),
        ],
      ),
    );
  }

  Widget getHead() {

    final _merchant = widget.news.merchant;
    final _companyName = _merchant.name;
    final _companyImage = _merchant.headimg;
    final _timeNow = DateTime.now();
    final _timeService = DateTime.fromMillisecondsSinceEpoch(
        widget.news.createdTime == 0
            ? widget.news.modifiedTime
            : widget.news.createdTime)
        .toLocal();
    final difference = _timeNow.difference(_timeService);

    String _time = "";
    if (difference.inDays == 0) {
      _time = _timeService.format(format: "HH:mm");
    } else if (difference.inDays == 1) {
      _time = "昨天${_timeService.format(format: "HH:mm")}";
    } else if (difference.inDays == 2) {
      _time = "前天${_timeService.format(format: "HH:mm")}";
    } else if (difference.inDays > 2) {
      if (_timeNow.year != _timeService.year) {
        _time = _timeService.format(format: "YYYY年MM月DD日HH:mm");
      } else {
        _time = _timeService.format(format: "MM月DD日HH:mm");
      }
    }
    final _typeName = widget.news.typeName;
    final _type = widget.news.type;
    Color _typeColor = DSColors.color_D8;
    if(widget.news.action == "merchant"){
      _typeColor = DSColors.primaryColor;
      if(widget.news.params != null && json.decode(widget.news.params!)["merchantType"] != null){
        _typeColor = DSColors.color_7EA4FC;
      }
    }else if(widget.news.action == "event"){
      _typeColor = DSColors.primaryColor;
    }

    return Row(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          child: Image.network(
            _companyImage,
            width: 40,
            height: 40,
            fit: BoxFit.cover,
          ),
        ),
        Expanded(
          child: Container(
            padding: const EdgeInsets.only(left: 6),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          DSText(
                            data: _companyName,
                            style: TextStyle(
                                fontSize: 12,
                                color: DSColors.black,
                                fontWeight: FontWeight.bold),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            decoration: BoxDecoration(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(20)),
                                color: DSColors.color_FFB74D),
                            child: const DSText(
                              data: "智控",
                              style: TextStyle(fontSize: 6),
                            ),
                          )
                        ],
                      ),
                    ),
                    Container(
                      width: 60,
                      decoration: BoxDecoration(
                        borderRadius:
                            const BorderRadius.all(Radius.circular(20)),
                        border: Border.all(color: _typeColor),
                      ),
                      child: Center(
                        child: DSText(
                          data: _type,
                          style:
                              TextStyle(fontSize: 10, color: _typeColor),
                        ),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    DSText(
                      data: _time,
                      style: TextStyle(fontSize: 10, color: DSColors.black6),
                    ),
                  ],
                )
              ],
            ),
          ),
        )
      ],
    );
  }

  Future<ui.Image> loadImage(String url) async{

    AssetBundle _bundle = rootBundle;
    ImageStream stream = FileImage(File.fromUri(Uri.parse(url)),).resolve(ImageConfiguration.empty);
    Completer<ui.Image> completer = Completer<ui.Image>();
    ImageStreamListener? listener;
    listener = ImageStreamListener(
            (ImageInfo frame, bool synchronousCall) {
          final ui.Image image = frame.image;
          completer.complete(image);
          stream.removeListener(listener!);
        }
    );
    stream.addListener(listener);
    return completer.future;

  }

  Widget getBody() {

    String _description = "";
    final List<Map> keyValues = json.decode(widget.news.json ?? "") as List<Map>;
    if(keyValues.isNotEmpty){
      for(final Map _map in keyValues){
        if(_map["type"].toString() == "text"){
          _description = _map["value"].toString();
          break;
        }
      }
    }

    /// 图片
    final List<String> fileUrls = [];
    final List<Map> fileList = [];
    if(widget.news.json != null){
      final List<Map> jsonDataArr = json.decode(widget.news.json!) as List<Map>;
      if(jsonDataArr.isNotEmpty){
        for(Map map in jsonDataArr){
          if(map["type"].toString() == "image" && (map["value"].toString().endsWith(".jpg") || map["value"].toString().endsWith(".bmp") || map["value"].toString().endsWith(".jpeg") || map["value"].toString().endsWith(".png"))){
            map["isImage"] = true;
            fileUrls.add(map["value"].toString());
            fileList.add(map);
          }else if(map["type"].toString() == "video" || (map["type"].toString() == "image" && (map["value"].toString().endsWith(".mp4") || map["value"].toString().endsWith(".3gp") || map["value"].toString().endsWith(".avi") || map["value"].toString().endsWith(".mpeg") || map["value"].toString().endsWith(".mov") || map["value"].toString().endsWith(".m4v") || map["value"].toString().endsWith(".flv") || map["value"].toString().endsWith(".mp3")))){
            map["isImage"] = false;
            fileUrls.add(map["value"].toString());
            fileList.add(map);
          }else if(map["type"] == "link"){
            fileUrls.add(map["image"].toString());
            if(map["is3D"] != null && map["is3D"] as bool){
              fileList.add(<String,dynamic>{"isImage":false,"type":"3DImg","value":map["image"].toString()});
            }else{
              fileList.add(<String,dynamic>{"isImage":false,"type":"link","value":map["image"].toString()});
            }
          }else if(map["type"] == "web" && map["value"] != null && (map["value"] as Map)["value"] != null && (map["value"] as Map)["image"] != null){
            fileList.add(<String,dynamic>{"isImage":false,"type":"3DImg","value":(map["value"] as Map)["image"].toString()});
            fileUrls.add((map["value"] as Map)["image"].toString());
          }
        }
      }
    }

    Widget content = Image.network(fileUrls[0],fit: BoxFit.cover,);

    if(fileList.length == 1){
      bool alix = true;
      if(imageP == null){

        loadImage(fileUrls[0]).then((value){
          imageP = value;
          setState(() {

          });
        });
        return Container();
      }

      if(imageP!.width < imageP!.height){
        alix = false;
      }

      if(!(fileList[0]["isImage"] as bool)){
        content = Stack(
          alignment: Alignment.center,
          children: [
            content,
            Icon(Icons.play_circle_outline,size: 20,color: DSColors.white,),
          ],
        );
      }

      if(!alix){
        content = Row(
          children: [
            Expanded(child: content),
            Expanded(child: Container()),
          ],
        );
      }else{
        content = Row(
          children: [
            Expanded(child: content,),
          ],
        );
      }

    }else {
      content = Container(
        padding: const EdgeInsets.only(top: 10),
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: fileUrls.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 4,
            crossAxisSpacing: 4,
          ),
          itemBuilder: (BuildContext context, int index) {
            return Image.network(
              fileUrls[index],
              fit: BoxFit.cover,
            );
          },
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.only(top: 10),
          child: DSText(
            data: _description,
            style: TextStyle(fontSize: 12, color: DSColors.black),
          ),
        ),
        content,
        // if (widget.index % 3 == 0)
        //   Container(
        //     padding: const EdgeInsets.only(top: 10),
        //     child: GridView.builder(
        //       physics: const NeverScrollableScrollPhysics(),
        //       shrinkWrap: true,
        //       itemCount: 9,
        //       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        //         crossAxisCount: 3,
        //         mainAxisSpacing: 4,
        //         crossAxisSpacing: 4,
        //       ),
        //       itemBuilder: (BuildContext context, int index) {
        //         return Image.network(
        //           "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg",
        //           fit: BoxFit.cover,
        //         );
        //       },
        //     ),
        //   ),
        // if (widget.index % 3 == 1)
        //   Container(
        //     padding: const EdgeInsets.only(top: 10),
        //     child: Row(
        //       children: [
        //         Expanded(
        //             flex: 2,
        //             child: Stack(
        //               alignment: Alignment.center,
        //               children: [
        //                 AspectRatio(
        //                   aspectRatio: 2 / 3,
        //                   child: Image.network(
        //                     "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg",
        //                     fit: BoxFit.cover,
        //                   ),
        //                 ),
        //                 IconButton(
        //                   onPressed: () {},
        //                   icon: Icon(
        //                     Icons.play_circle_outline,
        //                     size: 40,
        //                     color: DSColors.white,
        //                   ),
        //                 )
        //               ],
        //             )),
        //         Expanded(
        //           flex: 3,
        //           child: Container(),
        //         ),
        //       ],
        //     ),
        //   )
      ],
    );
  }

  Widget getGoods() {

    if(widget.news.eventList.isEmpty){
      return Container();
    }

    Widget res = Container();

    if(widget.news.action == "event"){

      int minPrice = 0;
      String activityTypeName = "";
      String addressTypeName = "";
      String images = "";
      if(widget.news.json != null){

        final Map jsonData = json.decode(widget.news.json ?? "") as Map;

        if(jsonData["price"] != null){
          minPrice = jsonData["price"] as int;
        }else if(jsonData["addressTypeName"] != null){
          addressTypeName = jsonData["addressTypeName"].toString();
        }else if(jsonData["activityTypeName"] != null){
          activityTypeName = jsonData["activityTypeName"].toString();
        }else if(jsonData["images"] != null){
          images = jsonData["images"].toString();
        }

      }

      res = Row(
        children: [
          Expanded(
              child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  DSText(
                    data: "￥",
                    style:
                        TextStyle(fontSize: 12, color: DSColors.color_FF6300),
                  ),
                  DSText(
                    data: (minPrice/100).toDouble().toString(),
                    style:
                        TextStyle(fontSize: 14, color: DSColors.color_FF6300),
                  ),
                ],
              ),
              if (activityTypeName.isNotEmpty)
                Row(
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      color: DSColors.black9,
                      size: 8,
                    ),
                    const SizedBox(
                      width: 2,
                    ),
                    DSText(
                      data: activityTypeName,
                      style: TextStyle(fontSize: 10, color: DSColors.black6),
                    ),
                  ],
                )
            ],
          )),
          DSTouchable(
            onPress: () {
              // Get.to<dynamic>(GoodsPageKeys.goodsDetailsPage,
              //     arguments: goods.code);
            },
            child: Container(
              width: 70,
              height: 25,
              decoration: BoxDecoration(
                color: DSColors.primaryColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: DSText(
                  data: "立即购买",
                  style: TextStyle(fontSize: 12, color: DSColors.white),
                ),
              ),
            ),
          ),
        ],
      );
    }
      /// 商品类型动态排版
    else if(widget.news.action == "merchant"){
      /// 企业类型动态排版
    }
    else if(widget.news.action == "clerk" || widget.news.action == "clerkHot" || widget.news.action == "clerkNew"){
      /// 名片类型动态排版
      Map params = json.decode(widget.news.params ?? "") as Map;

      String headImg = params["headimg"] != null ? params["headimg"].toString() : "";
      String name = params["name"] != null ? params["name"].toString() : "";
      String roleName = params["roleName"] != null ? params["roleName"].toString() : "";
      final _timeNow = DateTime.now();

      final _timeService = DateTime.fromMillisecondsSinceEpoch(
          widget.news.createdTime == 0
              ? widget.news.modifiedTime
              : widget.news.createdTime)
          .toLocal();
      final difference = _timeNow.difference(_timeService);

      String _time = "";
      if (difference.inDays == 0) {
        _time = _timeService.format(format: "HH:mm");
      } else if (difference.inDays == 1) {
        _time = "昨天${_timeService.format(format: "HH:mm")}";
      } else if (difference.inDays == 2) {
        _time = "前天${_timeService.format(format: "HH:mm")}";
      } else if (difference.inDays > 2) {
        if (_timeNow.year != _timeService.year) {
          _time = _timeService.format(format: "YYYY年MM月DD日HH:mm");
        } else {
          _time = _timeService.format(format: "MM月DD日HH:mm");
        }
      }

      res = Container(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          color: DSColors.white,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          children: [
            SizedBox(
              height: 40,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DSText(data: widget.news.action == "clerkHot" ? "每日最热合伙人" : widget.news.action == "clerkNew" ? "新的合伙人" : "合伙人",style: TextStyle(fontSize: 10,color: DSColors.black3),),
                  DSText(data: "2020-12-01",style: TextStyle(fontSize: 12,color: DSColors.black6),),
                ],
              ),
            ),
            IntrinsicHeight(
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(5)),
                    child: Image.network("",width: 50,height: 50,),
                  ),
                  const SizedBox(width: 5,),
                  Expanded(child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      DSText(data: name,style: TextStyle(fontSize: 14,color: DSColors.black3),),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          DSText(data: "事业合伙人",style: TextStyle(fontSize: 12,color: DSColors.black6),),
                          if(widget.news.action == "clerkNew")
                            Row(
                              children: [
                                DSText(data: "分享点击",style: TextStyle(fontSize: 12,color: DSColors.black6),),
                                DSText(data: params["count"].toString(),style: TextStyle(fontSize: 14,color: DSColors.blue),),
                                DSText(data: "次",style: TextStyle(fontSize: 12,color: DSColors.black6),),
                              ],
                            )
                        ],
                      )
                    ],
                  ),
                  ),

                  if(widget.news.action == "clerkNew")
                    DSText(data:"今日最新" + params["count"].toString() + "人",style: TextStyle(fontSize: 12,color: DSColors.blue,),)
                ],
              ),
            )
          ],
        ),
      );
    }

    else {
      /// 普通商品
      final CompanyNewsListEventList goods = widget.news.eventList[0];
      final Map _goodsImages = json.decode(
        goods.fileJson.toString(),
      ) as Map;
      final List images = _goodsImages["illustration"] as List;

      res = Row(
        children: [
          Image.network(
            images[0].toString(),
            width: 40,
            height: 40,
            fit: BoxFit.cover,
          ),
          const SizedBox(
            width: 8,
          ),
          Expanded(
              child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DSText(
                data: goods.title,
                style: TextStyle(fontSize: 10, color: DSColors.black),
              ),
              const SizedBox(
                height: 4,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  DSText(
                    data: "￥",
                    style: TextStyle(fontSize: 8, color: DSColors.color_FF6300),
                  ),
                  DSText(
                    data: goods.minPriceYuan,
                    style:
                        TextStyle(fontSize: 10, color: DSColors.color_FF6300),
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  DSText(
                    data: "已售：${goods.totalNum}",
                    style: TextStyle(color: DSColors.black9, fontSize: 10),
                  ),
                ],
              ),
            ],
          )),
          DSTouchable(
            onPress: () {
              // Get.to<dynamic>(GoodsPageKeys.goodsDetailsPage,
              //     arguments: goods.code);
            },
            child: Container(
              width: 50,
              height: 20,
              decoration: BoxDecoration(
                color: DSColors.primaryColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: DSText(
                  data: "立即购买",
                  style: TextStyle(fontSize: 8, color: DSColors.white),
                ),
              ),
            ),
          ),
        ],
      );
    }

    return Container(
      margin: const EdgeInsets.symmetric(
        vertical: 12,
      ),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(10)),
          color: DSColors.color_F8),
      child: res,
    );
  }

  Widget getFoot() {
    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: DSColors.color_E5)),
      ),
      height: 40,
      child: Row(
        children: [
          Row(
            children: [
              Icon(
                Iconfont.iconShareBack,
                color: DSColors.black9,
                size: 12,
              ),
              const SizedBox(
                width: 6,
              ),
              DSText(
                data: "分享",
                style: TextStyle(fontSize: 12, color: DSColors.black6),
              ),
            ],
          ),
          const SizedBox(
            width: 30,
          ),
          Expanded(
            child: Row(
              children: [
                Icon(
                  Iconfont.iconContact,
                  color: DSColors.black9,
                  size: 12,
                ),
                const SizedBox(
                  width: 6,
                ),
                DSText(
                  data: "联系",
                  style: TextStyle(fontSize: 12, color: DSColors.black6),
                ),
              ],
            ),
          ),
          DSPopoverButton(
            popoverBoxShadow: [
              BoxShadow(
                  color: DSColors.color_E5,
                  blurRadius: 1,
                  spreadRadius: 1,
                  offset: const Offset(1, 1))
            ],
            popoverBuilder: (BuildContext context) {
              return Container(
                height: 84,
                padding: const EdgeInsets.symmetric(horizontal: 6),
                decoration: BoxDecoration(
                  color: DSColors.white,
                ),
                child: Column(
                  children: [
                    DSTouchable(
                        child: Container(
                      height: 40,
                      decoration: BoxDecoration(
                        border: Border(
                            bottom: BorderSide(color: DSColors.color_E5)),
                      ),
                      child: Center(
                        child: DSText(
                          data: "收藏企业",
                          style: TextStyle(fontSize: 12, color: DSColors.black),
                        ),
                      ),
                    )),
                    DSTouchable(
                        child: SizedBox(
                      height: 40,
                      child: Center(
                        child: DSText(
                          data: "投诉",
                          style: TextStyle(fontSize: 12, color: DSColors.black),
                        ),
                      ),
                    )),
                  ],
                ),
              );
            },
            builder: (BuildContext context, Function show) {
              return DSTouchable(
                onPress: () {
                  show(context);
                },
                child: Icon(
                  Icons.more_horiz,
                  size: 20,
                  color: DSColors.black9,
                ),
              );
            },
          )
        ],
      ),
    );
  }
}
