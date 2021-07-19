import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/index_bar/index_bar.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';

/// 城市选择
class CityChoosePage extends StatefulWidget {

  ///
  const CityChoosePage({Key? key}) : super(key: key);

  @override
  _CityChoosePageState createState() => _CityChoosePageState();
}

class _CityChoosePageState extends State<CityChoosePage> with SingleTickerProviderStateMixin{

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
  Widget getSearch(){
    return DSSearchTheme(
      data: DSSearchThemeData(
          iconColor: DSColors.black9, padding: 0, actionPadding: 5,color: DSColors.color_F8,backgroundColor: DSColors.color_EE),
      child: DSSearch(
        placeholder: "输入城市名称或拼音",
        value: _addressController.cityChooseKeyword.value,
        showClear: true,
        onChange: (value){
          _addressController.cityChooseKeyword(value);
        },
        ahead: [
          DSTouchable(
            onPress: () {},
            child: Obx(() {
              return SizedBox(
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
              );
            }),
          ),
        ],
        showIcon: true,
      ),
    );
  }

  /// tab
  Widget getTab(){
    return TabBar(
      controller: tabController,
        tabs: [
      Tab(
        text: "城市列表",
      ),
      Tab(
        text: "省市列表",
      ),
    ]);
  }

  /// 主体内容
  Widget getContent(){

    return TabBarView(
      controller: tabController,
        children: [
      getCityList(),
      getProvince(),
    ]);

  }

  /// 获取城市列表
  Widget getCityList(){
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      // child: DSIndexBar(count: _addressController.cityList.length,
      //
      // ),
    );
  }

  /// 获取省市列表
  Widget getProvince(){
    return Container();
  }

}
