import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/bindings/city_choose_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/city_choose/city_choose_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/index_bar/index_bar.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';

/// 城市选择
@GetXRouteGetPage(
  name: AddressPageKeys.cityChoosePage,
  binding: CityChooseBinding,
)
class CityChoosePage extends StatefulWidget {
  ///
  const CityChoosePage({Key? key}) : super(key: key);

  @override
  _CityChoosePageState createState() => _CityChoosePageState();
}

class _CityChoosePageState extends State<CityChoosePage>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  final _addressController = Get.put(AddressController());

  ///
  final _cityChooseController = Get.put(CityChooseController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        showAppBar: false,
        body: SafeArea(
          child: Column(
            children: [
              getSearch(),
              getTab(),
              Expanded(child: getContent()),
            ],
          ),
        ));
  }

  /// 搜索栏
  Widget getSearch() {
    return DSSearchTheme(
      data: DSSearchThemeData(
          iconColor: DSColors.black9,
          padding: 0,
          actionPadding: 5,
          color: DSColors.color_F8,
          backgroundColor: DSColors.color_EE),
      child: DSSearch(
        placeholder: "输入城市名称或拼音",
        value: _addressController.cityChooseKeyword.value,
        showClear: true,
        onChange: (value) {
          _addressController.cityChooseKeyword(value);
        },
        ahead: [
          DSTouchable(
            onPress: () {
              Navigator.of(context).pop();
            },
            child: SizedBox(
              width: 60,
              child: Row(
                children: [
                  Icon(
                    Icons.keyboard_arrow_left,
                    size: 20,
                    color: DSColors.black3,
                  )
                ],
              ),
            ),
          ),
        ],
        showIcon: true,
      ),
    );
  }

  /// tab
  Widget getTab() {
    return TabBar(
      labelColor: DSColors.color_5ABDFF,
      indicatorColor: DSColors.color_5ABDFF,
      unselectedLabelColor: DSColors.black,
      controller: tabController,
      tabs: const [
        Tab(
          text: "城市列表",
        ),
        Tab(
          text: "省市列表",
        ),
      ],
    );
  }

  /// 主体内容
  Widget getContent() {
    return TabBarView(
      controller: tabController,
      children: [
        getCityList(),
        getProvince(),
      ],
    );
  }

  /// 获取城市列表
  Widget getCityList() {
    return Obx(() {
      return _cityChooseController.countyOrAreaMapData.isEmpty
          ? Container()
          : DSIndexBar(
              count: _cityChooseController.countyOrAreaMapData.length,
              tagBuilder: (BuildContext context, int index, bool isCheck) {
                final temp =
                    _cityChooseController.countyOrAreaMapData.keys.toList();
                return DSText(
                  data: temp[index].toString(),
                  style: TextStyle(
                    color: isCheck ? Colors.black : Colors.blue,
                  ),
                );
              },
              headHeight: 40,
              headBuilder: (BuildContext context, int index) {
                final temp =
                    _cityChooseController.countyOrAreaMapData.keys.toList();
                return Container(
                  height: 40,
                  color: DSColors.color_CC,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: [
                      DSText(
                        data: temp[index].toString(),
                      ),
                    ],
                  ),
                );
              },
              childHeight: 48,
              childCount: _cityChooseController.countyOrAreaMapDataLen,
              childBuilder: (BuildContext context, int section, int index) {
                final temp = _cityChooseController.countyOrAreaMapData.values
                    .toList()[section];
                return Container(
                  height: 48,
                  margin: const EdgeInsets.only(
                    left: 12,
                    right: 12 * 3,
                  ),
                  decoration: BoxDecoration(
                    // color: Colors.greenAccent,
                    border: Border(
                      bottom: BorderSide(
                        color: DSColors.color_E5,
                      ),
                    ),
                  ),
                  child: DSTouchable(
                    onPress: () {
                      print('print 20:10: ${temp[index].toJson()}');
                    },
                    child: Row(
                      children: [
                        Expanded(
                          child: DSText(
                            data: temp[index].name,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
    });
  }

  /// 获取省市列表
  Widget getProvince() {
    return Container(
      color: Colors.red,
    );
  }
}
