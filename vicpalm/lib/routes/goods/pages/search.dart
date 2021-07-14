import 'package:com_weclubbing_vicpalm/commons/controllers/theme_controller.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/search_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/pages/shopping_cart.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/search/search_theme.dart';

class Search extends GetView<dynamic> {
  final seachController = Get.put(SearchController());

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
              DSSearchTheme(
                data: DSSearchThemeData(
                    iconColor: DSColors.black9, padding: 0, actionPadding: 5),
                child: DSSearch(
                  placeholder: "请输入搜索关键字...",
                  ahead: [
                    DSTouchable(
                      onPress: () {
                        Get.to<ShoppingCart>(ShoppingCart());
                      },
                      child: Obx(() {
                        return Container(
                          width: 60,
                          child: Row(
                            children: [
                              Flexible(
                                  child: DSText(
                                data: seachController.city,
                                style: TextStyle(color: DSColors.black3),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              )),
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
              ),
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

  final themeController = Get.put(ThemeController());
  Widget getHistery() {
    return Container(
      child: Column(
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
        ],
      ),
    );
  }

  Widget getHot() {
    return Container(
      child: Column(
        children: [
          InkWell(
            onTap: () {
              themeController.primaryColor = Colors.red;
            },
            child: Container(
              width: 100,
              height: 100,
              color: DSColors.primaryColor,
            ),
          )
        ],
      ),
    );
  }
}
