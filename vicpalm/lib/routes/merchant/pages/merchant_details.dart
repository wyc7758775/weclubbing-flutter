import 'dart:ui';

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
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/company_news_item.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/models/estate_list.dart';
import 'package:com_weclubbing_vicpalm/routes/real_estate/pages/estate_details.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import 'company_details.dart';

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

class _MerchantDetailsState extends State<MerchantDetails>
    with TickerProviderStateMixin {
  /// 控制器
  final controller = Get.find<CompanyController>();

  /// 企业编码
  late String merchantCode;

  /// 企业详情实体
  final merchantInfo = CompanyInfo().obs;

  /// 工具类
  final helper = MerchantDetailsHelper();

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

  Future<DSLoaderEvent> request() async {
    await getData();
    return const DSLoaderEvent.done();
  }

  Future<void> getData() async {
    print(merchantCode);

    /// 获取企业详情
    final merchant =
        await controller.getCompanyInfo(merchantCode, info: merchantInfo);
    // merchantInfo(merchant);
    // setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      showAppBar: false,
      body: DSLoader.withRefresher(
        scrollController: helper.scrollController,
        request: request,
        onRefresh: getData,
        withRefresherBuilder: (BuildContext context, ScrollPhysics physics,
            Widget? header, Widget? footer) {
          if (merchantInfo.value.merchant == null) {
            return Container();
          }
          return merchantInfo.value.merchant?.template?.templateCode == "estate"
              ? getEState(physics)
              : getMerchant(physics);
        },
      ),
    );
  }

  Widget getMerchant(ScrollPhysics physics) {
    return CompanyDetails(
      companyInfo: merchantInfo.value,
      helper: helper,
      scrollController: helper.scrollController,
      physics: physics,
    );
  }

  Widget getEState(ScrollPhysics physics) {
    return EstateDetails(
      merchantInfo: merchantInfo.value,
      helper: helper,
      scrollController: helper.scrollController,
      physics: physics,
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

///
class NewsTabView extends StatefulWidget {
  ///
  const NewsTabView({
    Key? key,
    required this.typeList,
    required this.merchantCode,
    required this.helper,
    required this.onCreateTabController,
  }) : super(key: key);

  ///
  final List<CompanyNewsType> typeList;

  /// 企业数据辅助
  final MerchantDetailsHelper helper;

  /// 企业Code
  final String merchantCode;

  ///
  final Function(TabController controller) onCreateTabController;

  @override
  _NewsTabViewState createState() => _NewsTabViewState();
}

class _NewsTabViewState extends State<NewsTabView>
    with TickerProviderStateMixin {
  /// 动态分类索引
  final typeIndex = 0.obs;

  /// 控制器
  final controller = Get.find<CompanyController>();

  /// 资讯列表
  final newsDataList = <CompanyNewsList>[];

  ///
  late TabController tabController;

  @override
  // ignore: must_call_super
  Widget build(BuildContext context) {
    if (widget.typeList.length > 1) {
      tabController =
          TabController(length: widget.typeList.length, vsync: this);
      tabController.addListener(() {
        typeIndex(tabController.index);
      });
      widget.onCreateTabController(tabController);
    }
    return Container(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Flexible(
            child: widget.typeList.length > 1
                ? TabBarView(
                    controller: tabController,
                    children: widget.typeList.map((typeInfo) {
                      return getList(typeInfo.type ?? "");
                    }).toList(),
                  )
                : getList(""),
          ),
        ],
      ),
      // child: getList(""),
    );
  }

  Widget getList(String type) {
    return DSList<CompanyNewsList>.list(
        refreshable: false,
        primary: true,
        requestNetworkData: (int page) async {
          final value = await controller.getCompanyNewsList(
              merchantCode: widget.merchantCode, page: page, type: type);
          if (page == 1) {
            newsDataList.clear();
          }
          if (value.xList != null) {
            newsDataList.addAll(value.xList!);
          }

          return DSListRequestNetworkResult(
            noMore: value.page == page,
            data: value.xList!,
          );
        },
        itemBuilder: (CompanyNewsList item, int index) {
          return CompanyNewsItem(
            dataList: newsDataList,
            index: index,
            helper: widget.helper,
          );
        });
  }
}

///
class GoodsTabView extends StatefulWidget {
  ///
  const GoodsTabView(
      {Key? key,
      required this.merchantCode,
      required this.typeList,
      required this.onCreateTabController})
      : super(key: key);

  ///
  final String merchantCode;

  /// 分类列表
  final List<CompanyGoodsTypeList> typeList;

  ///
  final Function(TabController controller) onCreateTabController;

  @override
  _GoodsTabViewState createState() => _GoodsTabViewState();
}

class _GoodsTabViewState extends State<GoodsTabView>
    with TickerProviderStateMixin {
  /// 控制器
  final controller = Get.find<CompanyController>();

  final classIndex = 0.obs;

  ///
  late TabController tabController;

  @override
  // ignore: must_call_super
  Widget build(BuildContext context) {
    if (widget.typeList.length > 1) {
      tabController =
          TabController(length: widget.typeList.length, vsync: this);
      tabController.addListener(() {
        classIndex(tabController.index);
      });
      widget.onCreateTabController(tabController);
    }
    return Container(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Flexible(
            child: widget.typeList.length > 1
                ? TabBarView(
                    controller: tabController,
                    children: widget.typeList.map((typeInfo) {
                      return getList(typeInfo.code ?? "");
                    }).toList(),
                  )
                : getList(""),
          ),
        ],
      ),
    );
  }

  Widget getList(String type) {
    return DSList<CompanyGoodsList>.waterfallFlow(
        refreshable: false,
        waterfallFlowCrossAxisCount: 2,
        waterfallFlowMainAxisSpacing: 10,
        waterfallFlowCrossAxisSpacing: 10,
        primary: true,
        requestNetworkData: (page) async {
          final result = await controller.getMerchantGoodsList(
              merchantCode: widget.merchantCode, page: page, typeCode: type);

          return DSListRequestNetworkResult(
            noMore: result.page >= page,
            data: result.xList,
          );
        },
        itemBuilder: (CompanyGoodsList _goods, int index) {
          final _company = _goods.merchant;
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
        });
  }
}
