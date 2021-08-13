import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/bindings/benchmark_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/benchmark_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';

///标杆商家
@GetXRouteGetPage(
    name: CompanyPageKeys.benchmarkingBusinessPage, binding: BenchmarkBindings)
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

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        showAppBar: false,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 10 + MediaQuery.of(context).padding.top,
            ),
            getTitle(),
            SizedBox(
              height: MediaQuery.of(context).padding.bottom,
            ),
            getTab(),
          ],
        ));
  }

  Widget getTitle() {
    return Row(
      children: [
        const SizedBox(width: 10),
        DSTouchable(
          onPress: () {
            print("aaaaa");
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
        height: 50,
        color: DSColors.white,
        child: Row(
          children: [
            Expanded(
              child: TabBar(
                isScrollable: true,
                labelColor: DSColors.primaryColor,
                unselectedLabelColor: DSColors.black,
                indicatorSize: TabBarIndicatorSize.label,
                controller: tabController,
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
                print('more');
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
      );
    });
  }
}
