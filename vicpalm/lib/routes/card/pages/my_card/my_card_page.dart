import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/constants/env.dart';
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
import 'package:weclubbing_design/widgets/checkbox/checkbox.dart';
import 'package:weclubbing_design/widgets/radio/radio_group.dart';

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

  @override
  void initState() {
    super.initState();
    handleFilterContentView();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  /// 筛选列表内容
  late List<Widget> filterContentList = [];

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

  /// 筛选菜单栏
  List<Widget> filterMenuBarView({String? text}) {
    final List<Widget> listView = _myCardController.filterList.asMap().keys.map(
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
                      data: _myCardController.filterList[index]["dataList"]
                              [_myCardController.filterList[index]["index"]]
                              ["value"]
                          .toString(),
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
    return Positioned(
      top: _myCardController.dropDownMenuTop,
      child: Column(
        children: [
          if (_myCardController.isShow)
            _myCardController.currentFilterIndex == 2
                ? Container(
                    width: MediaQuery.of(context).size.width,
                    height: 280,
                    color: DSColors.white,
                    child: Stack(
                      children: [
                        filterContentList[_myCardController.currentFilterIndex],
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: Container(
                            height: 48,
                            decoration: const BoxDecoration(
                                // color: Colors.orange,
                                ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: DSTouchable(
                                    onPress: () {
                                      _myCardController.handleReset();
                                      _myCardController.hide();
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      color: DSColors.white,
                                      child: const Text("重置"),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: DSTouchable(
                                    onPress: () {
                                      _myCardController.hide();
                                    },
                                    child: Container(
                                      alignment: Alignment.center,
                                      color: DSColors.blue,
                                      child: DSText(
                                        data: "完成",
                                        style: TextStyle(
                                          color: DSColors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  )
                : Container(
                    width: MediaQuery.of(context).size.width,
                    // height: 200,
                    constraints: const BoxConstraints(
                      minHeight: 100,
                      maxHeight: 200,
                    ),
                    color: DSColors.white,
                    child: Obx(
                      () => filterContentList[
                          _myCardController.currentFilterIndex],
                    ),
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

  /// 处理视图
  void handleFilterContentView() {
    for (int i = 0; i < _myCardController.filterList.length - 1; i++) {
      final List<Map<String, dynamic>> dataList = _myCardController
          .filterList[i]["dataList"] as List<Map<String, dynamic>>;

      filterContentList.add(
        SingleChildScrollView(
          child: DSRadioGroup(
            direction: Axis.horizontal,
            onChange: (value) {
              _myCardController.changeFilterTitle(
                  _myCardController.currentFilterIndex, value!);
              _myCardController.hide();
            },
            labelDirection: CheckerLabelDirection.right,
            optionList: dataList.map((Map<String, dynamic> value) {
              return value["value"].toString();
            }).toList(),
            // index: _myCardController.filterList[i]["index"] as int,
            activeView: const Icon(
              Icons.check,
              color: Colors.blue,
            ),
            unActiveView: const Icon(
              Icons.check,
              color: Colors.transparent,
            ),
            // isDisable: true,
          ),
        ),
      );
    }

    final List<Widget> temp = [];

    for (int i = 0; i < _myCardController.filterLists.length; i++) {
      final List<Map<String, dynamic>> dataList = _myCardController
          .filterLists[i]["dataList"] as List<Map<String, dynamic>>;

      temp.add(
        Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 10,
            horizontal: 10,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _myCardController.filterLists[i]["title"].toString(),
                style: const TextStyle(
                  color: Colors.grey,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: dataList.asMap().keys.map((index) {
                  return GestureDetector(
                    onTap: () {
                      _myCardController.changeFilterTitle(i, index);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                      ),
                      // margin: EdgeInsets.only(left: index == 0 ? 0 : 10),
                      decoration: BoxDecoration(
                        color:
                            index == _myCardController.filterLists[i]["index"]
                                ? Colors.blue.withOpacity(0.1)
                                : Colors.grey.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        dataList[index]["value"].toString(),
                        style: TextStyle(
                          color:
                              index == _myCardController.filterLists[i]["index"]
                                  ? Colors.blue
                                  : Colors.grey,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      );
    }

    temp.add(
      Container(
        height: 48,
      ),
    );

    filterContentList.add(
      SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: temp,
        ),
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
                  children: filterMenuBarView(),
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
