import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/home_tab_page.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/pages/search.dart';
import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/home/pages/home_tab_chatroom_list.dart';
import 'package:com_weclubbing_vicpalm/routes/home/pages/home_tab_product_list.dart';
import 'package:com_weclubbing_vicpalm/routes/home/pages/home_tab_recommend_product_list.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/video_plaza/pages/home_tab_video_plaza_list.dart';
import 'package:com_weclubbing_vicpalm/widgets/extended_nested_scroll_view/extended_nested_scroll_view.dart';
import 'package:extended_sliver/extended_sliver.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';
import 'package:weclubbing_design/widgets/swipe/swipe.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_container_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_indicator_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_styles.dart';

///
class HomeTabPage extends StatefulWidget {
  ///
  const HomeTabPage({Key? key}) : super(key: key);

  @override
  _HomeTabPageState createState() => _HomeTabPageState();
}

class _HomeTabPageState extends State<HomeTabPage>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  final _homeController = Get.find<HomeController>();

  final _userController = Get.find<UserController>();

  final _scrollController = ScrollController();

  late TabController _tabController;

  final _pinnedHeaderSliverHeight = 36.0;
  final _swipeHeight = 120.0;
  final _gridHeight = 100.0;
  final _bannerHeight = 70.0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    super.dispose();
  }

  final _cacheHomePageKey = UniqueKey();
  Widget? _cacheHomePage;
  Widget? _cacheCardPage;

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Obx(() {
      final _index = _userController.isMerchantMode ? 1 : 0;
      if (_index == 0 && _cacheHomePage == null) {
        _cacheHomePage = _buildHomePage();
      }
      if (_index == 1 && _cacheCardPage == null) {
        _cacheCardPage = _buildCardPage();
      }
      return IndexedStack(
        index: _index,
        children: [
          _cacheHomePage ?? const SizedBox.shrink(),
          _cacheCardPage ?? const SizedBox.shrink(),
        ],
      );
    });
  }

  /// 首页
  Widget _buildHomePage() {
    return DSNavBarTheme.merge(
      key: _cacheHomePageKey,
      data: const DSNavBarThemeData(
        navBarBackgroundColor: Color(0xfff6f6f6),
      ),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: const Color(0xfff6f6f6),
        appBar: _buildNavBar(),
        body: DSRefresher.builder(
          scrollController: _scrollController,
          onRefresh: _homeController.refreshHomeTabPage,
          builder: _buildContent,
        ),
      ),
    );
  }

  /// 名片
  Widget _buildCardPage() {
    return const CardHomeTabPage();
  }

  /// 搜索
  PreferredSizeWidget _buildNavBar() {
    return DSNavBar(
      showLeading: false,
      titleSpacing: 0,
      title: DSTouchable(
        onPress: () {
          // Get.to<dynamic>(Search());
          Get.toNamed<dynamic>(HomePageKeys.search);
        },
        child: SizedBox(
          height: 44,
          child: DSSearchTheme(
            data: DSSearchThemeData(
              color: const Color(0xfff6f6f6),
              padding: 12,
              height: 56,
              backgroundColor: DSColors.white,
              iconColor: DSColors.color_858C96,
            ),
            child: DSSearch(
              enable: false,
              placeholder: "你想要找什么呢？",
              showIcon: false,
              rightIcon: DSIcon(
                icon: Icons.search_outlined,
                color: DSColors.color_858C96,
                size: 20,
              ),
              actions: [
                DSTouchable(
                  child: Column(
                    children: [
                      DSIcon(
                        icon: Icons.list,
                        color: DSColors.color_27292B,
                        size: 16,
                      ),
                      const DSText(
                        data: '分类',
                        type: DSTextType.caption2,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, ScrollPhysics physics,
      Widget? header, Widget? footer) {
    return ExtendedNestedScrollViewWithBounce(
      controller: _scrollController,
      physics: physics,
      pinnedHeaderSliverHeightBuilder: () => _pinnedHeaderSliverHeight,
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return <Widget>[
          if (header != null) header,
          ..._buildSliverHeader(context, innerBoxIsScrolled),
        ];
      },
      body: _buildBody(context),
    );
  }

  List<Widget> _buildSliverHeader(
      BuildContext context, bool innerBoxIsScrolled) {
    return [
      SliverToBoxAdapter(
        child: _buildSwiper(),
      ),
      SliverToBoxAdapter(
        child: _buildGrid(),
      ),
      SliverToBoxAdapter(
        child: _buildBanner(),
      ),
      SliverPinnedToBoxAdapter(
        child: _buildTabBar(),
      ),
    ];
  }

  /// 轮播
  Widget _buildSwiper() {
    return Container(
      height: _swipeHeight,
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(16)),
          child: Obx(() {
            return DSSwipe(
              autoPlay: false,
              styles: DSSwipeStyles(
                containerStyles: DSSwipeContainerStyles(
                  height: _swipeHeight,
                ),
                indicatorStyles: DSSwipeIndicatorStyles(
                  width: 4,
                  height: 4,
                ),
              ),
              children: _homeController.advertList.isEmpty
                  ? []
                  : _homeController.advertList.asMap().keys.map((index) {
                      final String? url = _homeController.advertList[index].url;
                      return DSImage.network(
                        url ?? "",
                        height: _swipeHeight,
                        fit: BoxFit.cover,
                        scale: 1 - index / 10,
                      );
                    }).toList(),
            );
          }),
        ),
      ),
    );
  }

  /// 宫格
  Widget _buildGrid() {
    return Container(
      height: _gridHeight,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      margin: const EdgeInsets.only(bottom: 12),
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
        clipBehavior: Clip.hardEdge,
        child: DSGridTheme.merge(
          data: const DSGridThemeData(itemHeight: 100),
          child: DSGrid(
            children: [
              DSGridItem(
                iconWidget: DSImage.asset(
                  'assets/images/home/recommend_merchant.png',
                  width: 40,
                  height: 40,
                ),
                text: '标杆企业',
                onPress: () {
                  Get.toNamed<dynamic>(
                      CompanyPageKeys.benchmarkingBusinessPage);
                },
              ),
              DSGridItem(
                iconWidget: DSImage.asset(
                  'assets/images/home/zc_recommended.png',
                  width: 40,
                  height: 40,
                ),
                text: '掌创推荐',
                onLongPress: () {
                  Get.toNamed<dynamic>(SettlePageKeys.settleIn);
                },
                onPress: () {
                  Get.toNamed<dynamic>(GoodsPageKeys.goodsRecommend);
                },
              ),
              DSGridItem(
                iconWidget: DSImage.asset(
                  'assets/images/home/recruitment.png',
                  width: 40,
                  height: 40,
                ),
                text: '企业招聘',
              ),
              DSGridItem(
                iconWidget: DSImage.asset(
                  'assets/images/home/ranking.png',
                  width: 40,
                  height: 40,
                ),
                text: '企业排名',
                onPress: () {
                  Get.toNamed<dynamic>(UserPageKeys.corporateRankings);
                },
                onLongPress: () {
                  Get.toNamed<dynamic>(UserPageKeys.promoter);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBanner() {
    return Container(
      height: _bannerHeight,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      margin: const EdgeInsets.only(bottom: 12),
      child: DSImage.asset(
        'assets/images/home/banner.png',
        width: double.infinity,
        height: _bannerHeight,
        fit: BoxFit.fill,
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: DSTabBar(
        controller: _tabController,
        labelPadding: EdgeInsets.zero,
        indicator: DSTabBarBoxIndicator(
          margin: const EdgeInsets.only(bottom: 4),
          borderSide: const BorderSide(width: 10.0),
          size: 50,
          boxShadow: [
            BoxShadow(
              color: DSColors.color_7EA4FC.withOpacity(0.6),
              offset: const Offset(0, 2),
              blurRadius: 4,
            ),
          ],
          gradient: LinearGradient(
            colors: [
              DSColors.color_5ABDFF,
              DSColors.color_5ABDFF.withOpacity(0.4),
            ],
          ),
        ),
        tabs: const [
          DSTabBarTab(text: '商品列表'),
          DSTabBarTab(text: '推荐好物'),
          DSTabBarTab(text: '视频广场'),
          DSTabBarTab(text: '直播间'),
        ],
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    return DSTabBarView(
      controller: _tabController,
      children: const [
        HomeTabProductList(),
        HomeTabRecommendProductList(),
        HomeTabVideoPlazaList(),
        HomeTabChatroomList(),
      ],
    );
  }
}
