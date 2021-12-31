import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/bindings/city_choose_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/address/pages/city_choose/city_index_list_page.dart';
import 'package:com_weclubbing_vicpalm/routes/address/pages/city_choose/city_province_list_page.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/address/bindings/city_choose_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';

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
        body: Container(
          padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top,
            bottom: MediaQuery.of(context).padding.bottom,
          ),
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
    return Container(
      padding: EdgeInsets.only(
        left: context.wbSize.s12,
        right: context.wbSize.s12,
      ),
      child: DSSearchTheme(
        data: DSSearchThemeData(
          iconColor: DSColors.black9,
          padding: 0,
          actionPadding: 5,
          color: DSColors.color_F8,
          backgroundColor: DSColors.color_EE,
        ),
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
              child: Row(
                children: [
                  Icon(
                    Icons.keyboard_arrow_left,
                    size: 30,
                    color: DSColors.black3,
                  )
                ],
              ),
            ),
          ],
          showIcon: true,
        ),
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
      children: const [
        CityIndexListPage(),
        CityProvinceListPage(),
      ],
    );
  }
}
