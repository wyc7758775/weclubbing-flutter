import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/home/bindings/home_search_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/home/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_search_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/pages/search/goods_item.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/company_news_item.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/promote_common.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/home/bindings/home_search_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/home/constants/page_keys.dart';

/// create by 韦斌 on 2021/11/8 15:23
/// 说明: 搜索展示界面
@GetXRouteGetPage(
  name: HomePageKeys.homeSearchPage,
  binding: HomeSearchBinding,
)
class HomeSearchPage extends StatefulWidget {
  /// 搜索展示界面
  const HomeSearchPage({Key? key}) : super(key: key);

  @override
  _HomeSearchPageState createState() => _HomeSearchPageState();
}

class _HomeSearchPageState extends State<HomeSearchPage> {
  /// 控制器
  final _homeSearchController = Get.find<HomeSearchController>();

  @override
  void initState() {
    super.initState();
    _homeSearchController.getMerchantLists();
  }

  Widget search() {
    return DSSearchTheme(
      data: DSSearchThemeData(
        iconColor: DSColors.black9,
        padding: 12,
        actionPadding: 5,
        color: DSColors.color_F8,
        backgroundColor: DSColors.color_EE,
      ),
      child: DSSearch(
        placeholder: "请输入搜索关键字...",
        value: _homeSearchController.keyword,
        // showClear: true,
        onChange: (value) {
          _homeSearchController.keyword = value;
        },
        onSubmitted: (value) {
          if (value.isNotEmpty) {
            _homeSearchController.search();
            _homeSearchController.newsController.refresh();
            _homeSearchController.goodsController.refresh();
            _homeSearchController.getMerchantLists();
          }
        },
        ahead: [
          DSTouchable(
            onPress: () {
              _homeSearchController.keyword = "";
              Get.back<dynamic>();
            },
            child: Icon(
              Icons.arrow_back_ios,
              // size: 20,
              color: DSColors.black3,
            ),
          ),
        ],
        actions: [
          DSTouchable(
            onPress: () {
              FocusScope.of(context).requestFocus(FocusNode());
              if (_homeSearchController.keyword.isNotEmpty) {
                _homeSearchController.search();
                _homeSearchController.newsController.refresh();
                _homeSearchController.goodsController.refresh();
                _homeSearchController.getMerchantLists();
              }
            },
            child: SizedBox(
              width: 50,
              child: Center(
                child: Text(
                  "搜索",
                  style: TextStyle(color: DSColors.black9),
                ),
              ),
            ),
          ),
        ],
        showIcon: true,
      ),
    );
  }

  /// 全部tab
  Widget allTitleTempView({
    String title = "",
    Function()? onTap,
  }) {
    return DSTouchable(
      onPress: onTap,
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: 48,
        color: Colors.transparent,
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            color: DSColors.black,
          ),
        ),
      ),
    );
  }

  /// 全部界面
  Widget allView() {
    final merchantItem = _homeSearchController.merchantList;

    final goodsItem = _homeSearchController.goodsList;

    final newsItem = _homeSearchController.newsList;

    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      color: Colors.transparent,
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (merchantItem.isNotEmpty)
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  allTitleTempView(title: "相关企业"),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: List.generate(merchantItem.length, (index) {
                        return DSTouchable(
                          onPress: () {
                            Get.toNamed<dynamic>(
                              CompanyPageKeys.companyDetailsPage,
                              arguments: merchantItem[index].code,
                            );
                          },
                          child: Container(
                            width: 50,
                            margin: EdgeInsets.only(
                              left: index == 0 ? 0 : DSCommonStyles.spacingSm,
                              right: DSCommonStyles.spacingSm,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                DSImage.network(
                                  merchantItem[index].headimg ?? "",
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.cover,
                                ),
                                Text(
                                  merchantItem[index].name ?? "",
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: context.t14,
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            if (goodsItem.isNotEmpty)
              Column(
                children: [
                  allTitleTempView(
                    title: "商品",
                    onTap: () {
                      _homeSearchController.filterIndex = 1;
                    },
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    child: Wrap(
                      runSpacing: DSCommonStyles.spacingSm,
                      alignment: WrapAlignment.spaceBetween,
                      children: List.generate(
                          goodsItem.isNotEmpty
                              ? goodsItem.length >= 4
                                  ? 4
                                  : goodsItem.length
                              : 0, (index) {
                        return SizedBox(
                          width: (MediaQuery.of(context).size.width -
                                  DSCommonStyles.spacingSm * 3) /
                              2,
                          child: GoodsItem(
                            item: goodsItem[index],
                            goodsLine: 1,
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            if (newsItem.isNotEmpty)
              Column(
                children: [
                  allTitleTempView(
                    title: "动态",
                    onTap: () {
                      _homeSearchController.filterIndex = 2;
                    },
                  ),
                  Column(
                    children: List.generate(
                        newsItem.isNotEmpty
                            ? newsItem.length >= 4
                                ? 4
                                : newsItem.length
                            : 0, (index) {
                      // return Container();
                      return CompanyNewsItem(
                        dataList: _homeSearchController.newsList,
                        index: index,
                      );
                    }),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  /// 商品界面
  Widget goodsView() {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      child: DSList<HomeProductModel>.waterfallFlow(
        listController: _homeSearchController.goodsController,
        primary: true,
        // refreshable: false,
        // frameRendering: true,
        waterfallFlowCrossAxisCount: 2,
        waterfallFlowMainAxisSpacing: 10,
        waterfallFlowCrossAxisSpacing: 10,
        requestNetworkData: _homeSearchController.getGoodsLists,
        itemBuilder: (HomeProductModel item, int index) {
          return GoodsItem(item: item);
        },
        refresherFooter: DSRefresherClassicalFooter(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).padding.bottom + 88,
          ),
        ),
      ),
    );
  }

  /// 动态界面
  Widget newsView() {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      child: DSList<CompanyNewsList>.list(
        listController: _homeSearchController.newsController,
        requestNetworkData: _homeSearchController.getMerchantNewsPages,
        itemBuilder: (CompanyNewsList item, int index) {
          return CompanyNewsItem(
            dataList: _homeSearchController.newsList,
            index: index,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      title: search(),
      showAppBar: false,
      body: Container(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top,
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        child: Column(
          children: [
            search(),
            SizedBox(
              height: DSCommonStyles.spacingSm,
            ),
            Obx(() {
              return Row(
                children: [
                  ManageTabTemplate(
                    title: "全部",
                    isShow: _homeSearchController.filterIndex == 0,
                    onTap: () {
                      _homeSearchController.filterIndex = 0;
                    },
                  ),
                  ManageTabTemplate(
                    title: "商品",
                    isShow: _homeSearchController.filterIndex == 1,
                    onTap: () {
                      _homeSearchController.filterIndex = 1;
                    },
                  ),
                  ManageTabTemplate(
                    title: "动态",
                    isShow: _homeSearchController.filterIndex == 2,
                    onTap: () {
                      _homeSearchController.filterIndex = 2;
                    },
                  ),
                ],
              );
            }),
            Expanded(
              child: Obx(() {
                return Container(
                  padding: EdgeInsets.only(
                    left: DSCommonStyles.spacingSm,
                    top: DSCommonStyles.spacingSm,
                    right: DSCommonStyles.spacingSm,
                  ),
                  child: IndexedStack(
                    index: _homeSearchController.filterIndex,
                    children: <Widget>[
                      allView(),
                      goodsView(),
                      newsView(),
                    ],
                  ),
                );
              }),
            ),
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
