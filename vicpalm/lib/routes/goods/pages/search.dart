import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/search_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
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
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            children: [
              DSSearchTheme(
                data: DSSearchThemeData(
                  iconColor: DSColors.black9,
                  padding: 0,
                  actionPadding: 5
                ),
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
                            child: DSText(data: "取消",style: TextStyle(color: DSColors.black9),),
                          ),
                        ))
                  ],
                  showIcon: true,
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [getHistery(),getHot()],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget getHistery() {
    return Container(
      child: Column(
        children: [
          Row(
            children: [

            ],
          )
        ],
      ),
    );
  }

  Widget getHot(){
    return Container();
  }
}
