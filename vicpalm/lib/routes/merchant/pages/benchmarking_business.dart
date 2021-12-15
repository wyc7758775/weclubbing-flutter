import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/location_manager.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/city_choose/city_choose_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/address/pages/choose_city_not_return.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/bindings/benchmark_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/benchmark_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/benchmarking_business_item.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/merchant/bindings/benchmark_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

///标杆商家
@GetXRouteGetPage(
  name: CompanyPageKeys.benchmarkingBusinessPage,
  binding: BenchmarkBindings,
  middlewares: [MustSignIn],
)
class BenchmarkingBusiness extends StatefulWidget {
  ///
  const BenchmarkingBusiness({Key? key}) : super(key: key);

  @override
  _BenchmarkingBusinessState createState() => _BenchmarkingBusinessState();
}

class _BenchmarkingBusinessState extends State<BenchmarkingBusiness>
    with SingleTickerProviderStateMixin {
  TabController? tabController;
  final controller = Get.find<BenchmarkController>();

  ///
  final cityChooseController = Get.find<CityChooseController>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    init();
  }

  ///  初始化
  void init() async {
    //  获取定位
    LocationManager().getLocation(
        isOnce: true,
        success: (_) {
          setState(() {});
        });
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        showAppBar: false,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10 + MediaQuery.of(context).padding.top),
            getTitle(),
            getTab(),
            Obx(() {
              if (controller.dataList.isNotEmpty) {
                return Expanded(child: getBody());
              } else {
                return Container();
              }
            }),
            SizedBox(
              height: MediaQuery.of(context).padding.bottom,
            ),
          ],
        ));
  }

  Widget getTitle() {
    return Row(
      children: [
        const SizedBox(width: 10),
        DSTouchable(
          onPress: () {
            Get.back<dynamic>();
          },
          child: DSIcon(
            icon: DSIcons.arrowLeft,
            color: DSColors.black,
            size: 20,
          ),
        ),
        const SizedBox(width: 10),
        DSText(
          data: '标杆商家展示',
          style: TextStyle(
            color: DSColors.black,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: DSSearchTheme(
            data: DSSearchThemeData(
              color: Colors.transparent,
              padding: 0,
              backgroundColor: DSColors.black12,
              iconColor: DSColors.black9,
              hintColor: DSColors.black9,
            ),
            child: DSSearch(
              showIcon: true,
              placeholder: "搜索标杆商家",
              onChange: (val) {
                controller.keyword = val;
                getData();
              },
            ),
          ),
        ),
        const SizedBox(width: 10),
      ],
    );
  }

  Widget getTab() {
    return Obx(() {
      if (controller.tabList.isEmpty) {
        return Container();
      }
      tabController ??=
          TabController(length: controller.tabList.length, vsync: this);
      return Container(
        // height: 50,
        color: DSColors.white,
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TabBar(
                    isScrollable: true,
                    labelColor: DSColors.primaryColor,
                    unselectedLabelColor: DSColors.black,
                    indicatorSize: TabBarIndicatorSize.label,
                    controller: tabController,
                    onTap: (val) {
                      controller.tabIndex = val;
                      getData();
                    },
                    tabs: controller.tabList.map((item) {
                      return Tab(
                        text: item.name,
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(
                  width: 8,
                ),
                DSTouchable(
                  onPress: () {
                    // print('more');
                  },
                  child: Icon(
                    Icons.clear_all,
                    size: 15,
                    color: DSColors.black9,
                  ),
                ),
                const SizedBox(
                  width: 8,
                ),
              ],
            ),
            Container(
                color: const Color.fromARGB(255, 248, 248, 248), height: 2),
            SizedBox(
              height: 40,
              child: Row(
                children: [
                  const SizedBox(
                    width: 10,
                  ),
                  DSTouchable(
                    onPress: () async {
                      await showDialog<dynamic>(
                          context: context,
                          builder: (BuildContext context) {
                            return SizedBox(
                              height: MediaQuery.of(context).size.height * 0.8,
                              width: MediaQuery.of(context).size.width,
                              child: const ChooseCityNotReturn(),
                            );
                          });
                      controller.getData();
                    },
                    child: Row(
                      children: [
                        Obx(
                          () => Text(
                            cityChooseController.selectCity.name ?? "全国",
                            style: context.t12.color_black(context),
                          ),
                        ),
                        DSIcon(icon: DSIcons.arrowDown, color: DSColors.black),
                      ],
                    ),
                  ),
                  Expanded(child: Container()),
                  Obx(() => DSTagTheme(
                      data: DSTagThemeData(
                        titleStyle: TextStyle(
                            color: controller.sortIndex == 0
                                ? DSColors.primaryColor
                                : DSColors.black3,
                            fontSize: 10),
                        color: controller.sortIndex == 0
                            ? DSColors.primaryColor.withOpacity(0.1)
                            : DSColors.color_F2,
                      ),
                      child: SizedBox(
                        height: 25,
                        child: DSTag(
                          isFold: false,
                          title: '距离最近',
                          click: () {
                            controller.sortIndex = 0;
                            getData();
                          },
                        ),
                      ))),
                  const SizedBox(width: 10),
                  Obx(() => DSTagTheme(
                      data: DSTagThemeData(
                        titleStyle: TextStyle(
                            color: controller.sortIndex == 1
                                ? DSColors.primaryColor
                                : DSColors.black3,
                            fontSize: 10),
                        color: controller.sortIndex == 1
                            ? DSColors.primaryColor.withOpacity(0.1)
                            : DSColors.color_F2,
                      ),
                      child: SizedBox(
                        height: 25,
                        child: DSTag(
                          isFold: false,
                          title: '最新上架',
                          click: () {
                            controller.sortIndex = 1;
                            getData();
                          },
                        ),
                      ))),
                  const SizedBox(width: 10),
                ],
              ),
            )
          ],
        ),
      );
    });
  }

  Widget getBody() {
    return Obx(() {
      return Container(
        padding:
            const EdgeInsets.only(left: 15, right: 15, bottom: 10, top: 10),
        child: EasyRefresh(
          onRefresh: refresh,
          child: ListView.builder(
              itemCount: controller.dataList.length,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    const SizedBox(height: 10),
                    BenchmarkingBusinessItem(
                      benchmarkEntity: controller.dataList[index],
                    ),
                    if (index == 2 ||
                        (index == controller.dataList.length - 1 &&
                            controller.dataList.length < 3))
                      Container(
                        padding: const EdgeInsets.only(top: 20),
                        child: DSTouchable(
                          onPress: () {
                            Get.toNamed<dynamic>(
                                CompanyPageKeys.becomeBenchmarkMerchant);
                          },
                          child: DSImage.asset(
                              'assets/images/mainhome/recommend_merchant_ad@3x.png'),
                        ),
                      ),
                    if (index == controller.dataList.length - 1)
                      Container(
                        padding: const EdgeInsets.only(top: 10),
                        child: DSText(
                          data: '没有更多了~',
                          style: TextStyle(color: DSColors.black9),
                        ),
                      ),
                  ],
                );
              }),
        ),
      );
    });
  }

  /// 刷新
  Future<bool> refresh() async {
    setState(() {});
    return true;
  }

  /// 读取数据
  Future<void> getData() async {
    await controller.getData();
  }
}
