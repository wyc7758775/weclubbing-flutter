import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/my_card_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/my_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/card_item_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/live_item_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';

import 'package:get/get.dart' as getx;
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 我的名片-item
@GetXRouteGetPage(name: CardPageKeys.myCard, binding: MyCardBinding)
class MyCartPage extends GetView<MyCardController> {
  /// 宽度
  final width = MediaQuery.of(getx.Get.context!).size.width;

  /// 高度
  final height = MediaQuery.of(getx.Get.context!).size.height;

  /// 控制器
  final _myCardController = Get.put(MyCardController());

  final GlobalKey _globalKey = GlobalKey();

  /// 获取直播列表
  Widget _getLiveBroadcastList() {
    return Container(
      height: 105,
      margin: const EdgeInsets.symmetric(
        vertical: 12,
        horizontal: 16,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListView.builder(
        itemCount: 20,
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, int index) {
          return const Padding(
            padding: EdgeInsets.all(8.0),
            child: LiveItemPage(),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      body: Stack(
        children: [
          Column(
            children: [
              Container(
                key: _globalKey,
                width: MediaQuery.of(context).size.width,
                color: DSColors.white,
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    buildExpanded(text: "综合排序"),
                    buildExpanded(text: "全部分类"),
                    buildExpanded(text: "筛选"),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: 20,
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index) {
                    // if (index == 0) return _getLiveBroadcastList();
                    return Obx(
                      () => CardItemPage(
                        shareList: [
                          shareListType(
                            icon: Icon(
                              Icons.access_time,
                              color: DSColors.white,
                            ),
                            text: "微信",
                          ),
                          shareListType(
                            icon: Icon(
                              Icons.access_time,
                              color: DSColors.white,
                            ),
                            text: "微信",
                          ),
                          shareListType(
                            icon: Icon(
                              Icons.access_time,
                              color: DSColors.white,
                            ),
                            text: "微信",
                          ),
                          shareListType(
                            icon: Icon(
                              Icons.access_time,
                              color: DSColors.white,
                            ),
                            text: "微信",
                          ),
                        ],
                        onOpenMask: () {
                          _myCardController.isMask = false;
                        },
                        isMask: _myCardController.isMask,
                        onCloseMask: () {
                          _myCardController.isMask = false;
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          Positioned(
            top: _myCardController.dropDownMenuTop,
            child: Obx(
              () => Column(
                children: [
                  if (_myCardController.isShow)
                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: 200,
                      color: DSColors.white,
                      child: Text("12213"),
                    ),
                  if (_myCardController.isShow)
                    GestureDetector(
                      onTap: () {
                        _myCardController.isShow = !_myCardController.isShow;
                      },
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height,
                        color: Colors.black12,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  ///
  Expanded buildExpanded({String? text}) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          final RenderBox dropDownItemRenderBox =
              _globalKey.currentContext!.findRenderObject() as RenderBox;

          final size = dropDownItemRenderBox.size;

          _myCardController.dropDownMenuTop = size.height;
          _myCardController.isShow = !_myCardController.isShow;
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DSText(
              data: text ?? '排序',
            ),
            const Icon(Icons.arrow_drop_down_outlined),
          ],
        ),
      ),
    );
  }
}
