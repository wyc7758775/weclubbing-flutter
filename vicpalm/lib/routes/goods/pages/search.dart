import 'dart:math';

import 'package:com_weclubbing_vicpalm/commons/controllers/theme_controller.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/search_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';

class Search extends GetView<dynamic> {
  final _searchController = Get.put(SearchController());

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      appBarColor: DSColors.white,
      showAppBar: false,
      backgroundColor: Theme.of(context).brightness == Brightness.light
          ? Colors.white
          : Colors.black,
      // backgroundColor: Theme.of(context).brightness == Brightness.light ? Colors.green : Colors.red,
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            children: [
              getSearch(),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [getHistery(), getHot()],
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
  Widget getSearch(){
    return DSSearchTheme(
        data: DSSearchThemeData(
            iconColor: DSColors.black9, padding: 0, actionPadding: 5),
        child: DSSearch(
          placeholder: "请输入搜索关键字...",
          ahead: [
            DSTouchable(
              onPress: () {},
              child: Obx(() {
                return Container(
                  width: 60,
                  child: Row(
                    children: [
                      Flexible(
                        child: DSText(
                          data: _searchController.city,
                          style: TextStyle(color: DSColors.black3),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Icon(
                        Icons.keyboard_arrow_down,
                        size: 20,
                        color: DSColors.black3,
                      )
                    ],
                  ),
                );
              }),
            ),
          ],
          actions: [
            DSTouchable(
                onPress: () {
                  Get.back<dynamic>();
                },
                child: Container(
                  width: 50,
                  child: Center(
                    child: DSText(
                      data: "取消",
                      style: TextStyle(color: DSColors.black9),
                    ),
                  ),
                ))
          ],
          showIcon: true,
        ),
      );
  }

  Widget getHistery() {
    return Container();
  }

  Widget getHot() {
    return Container();
  }


  /*
  final themeController = Get.put(ThemeController());
  Widget getTemp() {
    return Column(
      children: [
        ListTile(
          title: Text("暗黑模式"),
          leading: Theme.of(Get.context!).brightness == Brightness.light
              ? Icon(Icons.access_alarms_sharp)
              : Icon(Icons.airplanemode_active),
          trailing: Obx(() {
            return CupertinoSwitch(
              activeColor: DSColors.primaryColor,
              value: themeController.isDark,
              onChanged: (bool value) {
                themeController.switchTheme(isDark: value);
              },
            );
          }),
        ),
        InkWell(
          onTap: () {
            MaterialColor color =
                Colors.primaries[Random().nextInt(Colors.primaries.length - 1)];
            themeController.primaryColor = color;
          },
          child: Container(
            width: 100,
            height: 100,
            color: DSColors.primaryColor,
          ),
        )
      ],
    );
  }
  */
}
