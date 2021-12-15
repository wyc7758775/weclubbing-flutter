import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_news_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/company_news_item.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/merchant_news/tag_response.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/merchant/bindings/company_bindings.dart';

@GetXRouteGetPage(
    name: CompanyPageKeys.merchantNewsList, binding: CompanyBinding)

/// 企业展示

class MerchantNewsList extends StatefulWidget {
  ///
  const MerchantNewsList({Key? key}) : super(key: key);

  @override
  _MerchantNewsListState createState() => _MerchantNewsListState();
}

class _MerchantNewsListState extends State<MerchantNewsList>
    with SingleTickerProviderStateMixin {
  /// 企业Code
  final merchantCode = Get.arguments.toString();

  /// 控制器
  final controller = Get.find<CompanyController>();

  /// 数据列表
  final List<CompanyNewsList> dataList = <CompanyNewsList>[];

  /// tab滚动控制
  ScrollController? scrollController;

  /// 企业动态分类
  final newsTypeList = <TagResponse>[].obs;

  /// 索引
  final tabIndex = 0.obs;

  ///
  TabController? tabController;

  @override
  void initState() {
    super.initState();

    getTypeList();
  }

  Future<void> getTypeList() async {
    final typeList = await CompanyController().getType(code: merchantCode);

    tabController = TabController(length: typeList.length, vsync: this);
    tabController!.addListener(() {
      tabIndex(tabController!.index);
    });

    newsTypeList.clear();
    newsTypeList.addAll(typeList);
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "企业展示",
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
      if (newsTypeList.isEmpty) {
        return Container();
      }
      return Container(
        padding: const EdgeInsets.all(12),
        child: TabBarView(
            controller: tabController,
            children: newsTypeList.asMap().keys.map((i) {
              return getListView(i);
            }).toList()),
      );
    });
  }

  Widget getListView(int index) {
    return DSList<CompanyNewsList>.list(requestNetworkData: (int page) async {
      if (page == 1) {
        dataList.clear();
      }

      final result = await controller.getMerchantNewsData(
        code: merchantCode,
        page: page - 1,
        type: newsTypeList.isNotEmpty ? newsTypeList[tabIndex.value].type : "",
      );

      dataList.addAll(result);

      return DSListRequestNetworkResult<CompanyNewsList>(
        noMore: result.isEmpty,
        data: result,
      );
    }, itemBuilder: (CompanyNewsList item, int index) {
      return CompanyNewsItem(
        dataList: dataList,
        index: index,
      );
    });
  }

  Widget getTab() {
    return Obx(() {
      List<Widget> list = [];
      if (newsTypeList.length > 4) {
        scrollController = ScrollController();
      }
      for (int i = 0; i < newsTypeList.length; i++) {
        final item = newsTypeList[i];
        list.add(DSTouchable(onPress: () {
          tabIndex(i);
          tabController!.index = i;

          if (scrollController != null) {
            if ((newsTypeList.length - tabIndex.value) * 60 >
                MediaQuery.of(context).size.width) {
              scrollController!.animateTo(tabIndex.value * 60,
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.ease);
            }
          }
        }, child: Obx(() {
          return SizedBox(
            width: newsTypeList.length > 4 ? 60 : null,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  item.typeName ?? "",
                  style: TextStyle(
                      fontSize: 15,
                      color: i == tabIndex.value
                          ? DSColors.primaryColor
                          : DSColors.black3),
                ),
                const SizedBox(height: 4),
                if (i == tabIndex.value)
                  Container(
                    width: 20,
                    height: 3,
                    color: DSColors.primaryColor,
                  )
              ],
            ),
          );
        })));
      }

      if (newsTypeList.length > 4) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          color: DSColors.white,
          child: SingleChildScrollView(
            controller: scrollController,
            scrollDirection: Axis.horizontal,
            child: Wrap(
              spacing: 24,
              children: list,
            ),
          ),
        );
      } else {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          color: DSColors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: list,
          ),
        );
      }
    });
  }
}
