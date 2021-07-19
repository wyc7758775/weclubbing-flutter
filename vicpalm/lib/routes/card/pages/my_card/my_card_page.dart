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

class filterType {
  ///
  final String title;

  ///
  final String parameter;

  ///
  filterType({required this.title, required this.parameter});
}

/// 我的名片-item
@GetXRouteGetPage(name: CardPageKeys.myCard, binding: MyCardBinding)
class MyCartPage extends StatefulWidget {
  @override
  _MyCartPageState createState() => _MyCartPageState();
}

class _MyCartPageState extends State<MyCartPage>
    with SingleTickerProviderStateMixin {
  /// 宽度
  final width = MediaQuery.of(getx.Get.context!).size.width;

  /// 高度
  final height = MediaQuery.of(getx.Get.context!).size.height;

  /// 控制器
  final _myCardController = Get.put(MyCardController());

  final GlobalKey _globalKey = GlobalKey();

  late AnimationController _animationController;

  late Animation _animation;

  /// 筛选列表
  List<String> filterList = ["综合排序", "全部分类", "筛选"];

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  /// 筛选列表内容
  List<Widget> filterContentList = [
    Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        color: Colors.blue,
        child: ListView.builder(itemBuilder: (BuildContext content, int index) {
          return Text(
            index.toString(),
          );
        }),
      ),
    ),
    Expanded(
      child: Container(
        color: Colors.red,
        child: ListView.builder(itemBuilder: (BuildContext content, int index) {
          return Text(
            index.toString(),
          );
        }),
      ),
    ),
    Expanded(
      child: Container(
        color: Colors.orange,
        child: ListView.builder(itemBuilder: (BuildContext content, int index) {
          return Text(
            index.toString(),
          );
        }),
      ),
    ),
  ];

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

  ///
  List<Widget> buildExpanded({String? text}) {
    final List<Widget> listView = filterList.asMap().keys.map(
      (index) {
        return Expanded(
          child: GestureDetector(
            onTap: () {
              _myCardController.getFilterBarHeight(key: _globalKey);
              _myCardController.handleIsShow(index: index);
              _myCardController.currentFilterIndex = index;
            },
            child: Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: DSText(
                      data: filterList[index],
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(
                    _myCardController.isShow &&
                            _myCardController.currentFilterIndex == index
                        ? Icons.arrow_drop_up
                        : Icons.arrow_drop_down_outlined,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ).toList();

    return listView;
  }

  /// 筛选弹出菜单
  Widget filterContentView(BuildContext context) {
    final List<Widget> listView = [];

    filterContentList.asMap().keys.map((index) {
      listView.add(filterContentList[index]);
    }).toList();

    return Positioned(
      top: _myCardController.dropDownMenuTop,
      child: Column(
        children: [
          if (_myCardController.isShow)
            Container(
              width: MediaQuery.of(context).size.width,
              height: 200,
              color: DSColors.white,
              child: listView[_myCardController.currentFilterIndex],
            ),
          if (_myCardController.isShow)
            GestureDetector(
              onTap: () {
                if (_myCardController.isShow) {
                  _myCardController.hide();
                }
              },
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                color: Colors.black12,
              ),
            ),
        ],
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
                  horizontal: 16,
                ),
                child: Row(
                  // children: [
                  //   buildExpanded(text: "综合排序我的的"),
                  //   buildExpanded(text: "全部分类"),
                  //   // buildExpanded(text: "筛选"),
                  // ],
                  children: buildExpanded(),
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
          Obx(
            () => filterContentView(context),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _animationController.dispose();
  }
}
