import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/my_card_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/my_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/get_my_card_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/card_item_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/live_item_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/staggered_item_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';

import 'package:get/get.dart' as getx;
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/checkbox/checkbox.dart';
import 'package:weclubbing_design/widgets/radio/radio_group.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';

/// 我的名片-item
@GetXRouteGetPage(name: CardPageKeys.myCard, binding: MyCardBinding)
class MyCartPage extends StatefulWidget {
  @override
  _MyCartPageState createState() => _MyCartPageState();
}

class _MyCartPageState extends State<MyCartPage>
    with SingleTickerProviderStateMixin {
  /// 控制器
  final _myCardController = Get.put(MyCardController());

  final GlobalKey _globalKey = GlobalKey();

  late AnimationController _animationController;

  // late Animation _animation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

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
        itemCount: 21,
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

  /// 遮罩层
  Widget getMask() {
    return DSTouchable(
        onPress: () {
          _myCardController.hide();
        },
        child: Container(
          color: DSColors.black.withOpacity(0.1),
        ));
  }

  /// 弹出菜单列表视图
  Widget getFilter() {
    return Positioned(
        left: 0,
        right: 0,
        top: 0,
        child: _myCardController.currentFilterIndex == 0
            ? getSort()
            : _myCardController.currentFilterIndex == 1
                ? getType()
                : getFilterView());
  }

  /// 排序弹出视图
  Widget getSort() {
    final List<Map<String, dynamic>> dataList = _myCardController.filterList[0]
        ["dataList"] as List<Map<String, dynamic>>;

    return Container(
      color: DSColors.white,
      child: SingleChildScrollView(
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
          index: _myCardController.filterList[0]["index"] as int,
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

  /// 分类弹出菜单
  Widget getType() {
    final List<Map<String, dynamic>> dataList = _myCardController.filterList[1]
        ["dataList"] as List<Map<String, dynamic>>;

    return Container(
      color: DSColors.white,
      height: 200,
      child: SingleChildScrollView(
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
          index: _myCardController.filterList[1]["index"] as int,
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

  /// 筛选弹出底部按钮视图
  Widget getFilterBottomBarView() {
    return Container(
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
              },
              child: Container(
                alignment: Alignment.center,
                // color: DSColors.white,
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
    );
  }

  /// 筛选弹出菜单
  Widget getFilterView() {
    final List<Widget> temp = [];

    for (int i = 0; i < _myCardController.filterLists.length; i++) {
      final List<Map<String, dynamic>> dataList = _myCardController
          .filterLists[i]["dataList"] as List<Map<String, dynamic>>;

      temp.add(
        Padding(
          padding: const EdgeInsets.all(8),
          child: Obx(
            () => Column(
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
                    return DSTagTheme(
                      data: DSTagThemeData(
                          color:
                              index == _myCardController.filterLists[i]["index"]
                                  ? DSColors.primaryColor.withOpacity(0.2)
                                  : DSColors.color_F8,
                          titleStyle: TextStyle(
                              fontSize: 12,
                              color: index ==
                                      _myCardController.filterLists[i]["index"]
                                  ? DSColors.primaryColor
                                  : DSColors.black9)),
                      child: DSTag(
                        title: dataList[index]["value"].toString(),
                        click: () {
                          if (index ==
                              _myCardController.filterLists[i]["index"]) {
                            _myCardController.changeFilterTitle(i, -1);
                          } else {
                            _myCardController.changeFilterTitle(i, index);
                          }
                        },
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      width: MediaQuery.of(context).size.width,
      height: 250,
      color: DSColors.white,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: temp,
                  ),
                ],
              ),
            ),
          ),
          getFilterBottomBarView(),
        ],
      ),
    );
  }

  Widget _itemBuilder(GetMyCardResponseData? item, int index) {
    // if (index == 0) return _getLiveBroadcastList();
    return Container(
      margin: const EdgeInsets.only(
        top: 12,
        left: 16,
        right: 16,
      ),
      child: CardItemPage(
        item: item,
        shareList: List.generate(
          4,
          (index) {
            return shareListType(
              icon: Icon(
                Icons.access_time,
                color: DSColors.white,
              ),
              text: "微信朋友圈",
            );
          },
        ),
        // isFail: true,
        isIntelligentControl: true,
        // isVerify: true,
        onShareItem: (index) {
          print('print 10:57:点击了第 ${index}分享名片');
        },
        onFail: () {
          print('print 10:57: 删除名片}');
        },
        onItem: () {
          // print('print 10:55: 点击了名片}');
          _myCardController.jumpCardDetails();
        },
        onDataAnalysis: (index) {
          // print('print 10:59: 点击了数据分析}');
          _myCardController.jumpDataAnalysis();
        },
        onOperatingPoint: () {
          // print('print 10:59: 点击了经营点}');
          _myCardController.jumpOperatingPoint();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      body: Column(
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
            child: Stack(
              children: [
                // ListView.builder(
                //   itemCount: 20,
                //   shrinkWrap: true,
                //   itemBuilder: (BuildContext context, int index) {
                //     // if (index == 0) return _getLiveBroadcastList();
                //     return Container(
                //       margin: const EdgeInsets.only(
                //         top: 12,
                //         left: 16,
                //         right: 16,
                //       ),
                //       child: CardItemPage(
                //         shareList: List.generate(
                //           4,
                //           (index) {
                //             return shareListType(
                //               icon: Icon(
                //                 Icons.access_time,
                //                 color: DSColors.white,
                //               ),
                //               text: "微信朋友圈",
                //             );
                //           },
                //         ),
                //         // isFail: true,
                //         isIntelligentControl: true,
                //         // isVerify: true,
                //         onShareItem: (index) {
                //           print('print 10:57:点击了第 ${index}分享名片');
                //         },
                //         onFail: () {
                //           print('print 10:57: 删除名片}');
                //         },
                //         onItem: () {
                //           // print('print 10:55: 点击了名片}');
                //           _myCardController.jumpCardDetails();
                //         },
                //         onDataAnalysis: (index) {
                //           // print('print 10:59: 点击了数据分析}');
                //           _myCardController.jumpDataAnalysis();
                //         },
                //         onOperatingPoint: () {
                //           // print('print 10:59: 点击了经营点}');
                //           _myCardController.jumpOperatingPoint();
                //         },
                //       ),
                //     );
                //   },
                // ),
                DSList<GetMyCardResponseData>.list(
                  frameRendering: false,
                  cacheable: false,
                  requestNetworkData: _myCardController.getMyCards,
                  itemBuilder: _itemBuilder,
                ),
                Obx(
                  () {
                    return _myCardController.isShow
                        ? getMask()
                        : const SizedBox(
                            width: 0,
                            height: 0,
                          );
                  },
                ),
                Obx(
                  () {
                    return _myCardController.isShow
                        ? getFilter()
                        : const SizedBox(
                            width: 0,
                            height: 0,
                          );
                  },
                ),
              ],
            ),
          )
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
