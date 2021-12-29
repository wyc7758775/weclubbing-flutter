import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/home/bindings/home_search_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/home/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/home/controllers/home_search_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/home/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/home/bindings/home_search_binding.dart';

@GetXRouteGetPage(
  name: HomePageKeys.search,
  binding: HomeSearchBinding,
)
class Search extends StatefulWidget {
  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  final _homeSearchController = Get.find<HomeSearchController>();

  @override
  void initState() {
    super.initState();
    // _homeSearchController.clearHistory();
    _homeSearchController.getHistory();
    _homeSearchController.getHistoryLists();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      showAppBar: false,
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            children: [
              getSearch(),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      getHistory(),
                      getHot(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 搜索栏
  Widget getSearch() {
    return DSSearchTheme(
      data: DSSearchThemeData(
        iconColor: DSColors.black9,
        padding: 0,
        actionPadding: 5,
        color: DSColors.color_F8,
        backgroundColor: DSColors.color_EE,
      ),
      child: Obx(() {
        return DSSearch(
          placeholder: "请输入搜索关键字...",
          value: _homeSearchController.keyword,
          showClear: true,
          onChange: (value) {
            _homeSearchController.keyword = value;
          },
          onSubmitted: (value) {
            if (value.isNotEmpty) {
              _homeSearchController.search();
              Get.toNamed<dynamic>(HomePageKeys.homeSearchPage);
            }
          },
          ahead: [
            DSTouchable(
                onPress: () {
                  Get.toNamed<dynamic>(AddressPageKeys.cityChoosePage)!
                      .then((dynamic value) {
                    if (value != null) {
                      _homeSearchController.city = value["name"].toString();
                    }
                  });
                },
                child: Container(
                  width: 60,
                  child: Row(
                    children: [
                      Flexible(
                        child: Obx(() {
                          return Text(
                            _homeSearchController.city.isNotEmpty
                                ? _homeSearchController.city
                                : "选择",
                            style: TextStyle(color: DSColors.black3),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          );
                        }),
                      ),
                      Icon(
                        Icons.keyboard_arrow_down,
                        size: 20,
                        color: DSColors.black3,
                      )
                    ],
                  ),
                )),
          ],
          actions: [
            Obx(() {
              return DSTouchable(
                  onPress: () {
                    if (_homeSearchController.keyword.isEmpty) {
                      Get.back<dynamic>();
                    } else {
                      _homeSearchController.search();
                      Get.toNamed<dynamic>(HomePageKeys.homeSearchPage);
                    }
                  },
                  child: SizedBox(
                    width: 50,
                    child: Center(
                      child: Text(
                        _homeSearchController.keyword.isEmpty ? "取消" : "搜索",
                        style: TextStyle(color: DSColors.black9),
                      ),
                    ),
                  ));
            })
          ],
          showIcon: true,
        );
      }),
    );
  }

  /// 历史记录
  Widget getHistory() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      constraints: BoxConstraints(minHeight: 250),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  "历史记录",
                  style: TextStyle(
                    fontSize: 18,
                    color: DSColors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              DSTouchable(
                onPress: () {
                  _homeSearchController.clearHistory();
                },
                child: Row(
                  children: [
                    Icon(
                      Icons.delete_outline,
                      size: 20,
                      color: DSColors.color_CC,
                    ),
                    Text(
                      "清空",
                      style: TextStyle(
                        color: DSColors.black9,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: DSTagTheme(
              data: DSTagThemeData(
                  borderRadius: 5,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  color: DSColors.color_EE,
                  titleStyle: TextStyle(fontSize: 14, color: DSColors.black9)),
              child: Row(
                children: [
                  Expanded(
                    child: Obx(() {
                      return Wrap(
                        spacing: 20,
                        runSpacing: 25,
                        children: _homeSearchController.historyList
                            .asMap()
                            .keys
                            .map((index) {
                          return DSTag(
                            click: () {
                              _homeSearchController.keyword =
                                  _homeSearchController.historyList[index];
                              _homeSearchController.search();
                              Get.toNamed<dynamic>(HomePageKeys.homeSearchPage);
                            },
                            isFold: true,
                            title: _homeSearchController.historyList[index],
                          );
                        }).toList(),
                      );
                    }),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  /// 热门搜索
  Widget getHot() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "热门搜索",
          style: TextStyle(
            fontSize: 18,
            color: DSColors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: DSTagTheme(
            data: DSTagThemeData(
                borderRadius: 5,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                color: DSColors.color_EE,
                titleStyle: TextStyle(fontSize: 14, color: DSColors.black9)),
            child: Obx(() {
              return Wrap(
                spacing: 20,
                runSpacing: 25,
                children: _homeSearchController.hotSearchList
                    .asMap()
                    .keys
                    .map((index) {
                  return DSTag(
                    click: () {
                      _homeSearchController.keyword =
                          _homeSearchController.hotSearchList[index].keyword ??
                              "";
                      _homeSearchController.search();
                      Get.toNamed<dynamic>(HomePageKeys.homeSearchPage);
                    },
                    isFold: false,
                    title: _homeSearchController.hotSearchList[index].keyword ??
                        "",
                  );
                }).toList(),
              );
            }),
          ),
        )
      ],
    );
  }
}
