import 'dart:developer';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/address_book_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/my_card_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/card_common_type_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/address_book/address_book_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/my_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/address_book/side_navigation_item_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/address_book/side_navigation_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';

import 'package:get/get.dart' as getx;
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/my_card_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// 名片-通讯录
@GetXRouteGetPage(
  name: CardPageKeys.addressBook,
  binding: MyCardBinding,
)
class AddressBookPage extends StatefulWidget {
  /// 构造函数
  const AddressBookPage({Key? key}) : super(key: key);

  @override
  State<AddressBookPage> createState() => _AddressBookPageState();
}

class _AddressBookPageState extends State<AddressBookPage> {
  /// 名片-通讯录控制器
  // final _addressBookController = Get.find<AddressBookController>();
  final _addressBookController = Get.put(AddressBookController());

  /// 我的名片控制器
  final _myCardController = Get.put(MyCardController());

  /// 类型
  final type = "".obs;

  bool get isShowAppBar => type.value == "cardDetails";

  /// 快捷操作列表
  final quickOperationList = <Map<String, Object>>[
    {
      "icon": Icons.credit_card,
      "title": "交换名片申请",
      "onTap": () {
        Get.toNamed<dynamic>(CardPageKeys.exchangeBusinessCards);
      },
    },
    {
      "icon": Icons.credit_card,
      "title": "临时名片",
      "onTap": () {
        Get.toNamed<dynamic>(CardPageKeys.temporaryCard);
      },
    },
  ];

  int tabIndex = 0;

  @override
  void initState() {
    super.initState();
    if (Get.arguments != null && Get.arguments["type"] != null) {
      type(Get.arguments["type"]!.toString());
    }

    Future.delayed(Duration.zero, () {
      _addressBookController.getTagCodeLists();
      _loadData(isRefresh: true);
    });
  }

  Future<bool> _refresh() async {
    await _loadData(isRefresh: true);
    return true;
  }

  Future<void> _loadData({
    bool isRefresh = false,
  }) async {
    if (isRefresh) {
      _addressBookController.pageIndex = 1;
    } else {
      _addressBookController.pageIndex++;
    }
    await _addressBookController.getClerkBookLists();
  }

  /// 交换名片
  Widget quickOperationView() {
    return Row(
      children: quickOperationList.asMap().keys.map((index) {
        return Expanded(
          child: DSTouchable(
            onPress: quickOperationList[index]['onTap'] as Function(),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              color: DSColors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        quickOperationList[index]["icon"] as IconData,
                        size: 32,
                        color: Colors.blue,
                      ),
                      SizedBox(
                        width: DSCommonStyles.spacingSm,
                      ),
                      DSText(
                        data: quickOperationList[index]["title"].toString(),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  /// 排序视图
  Container conditionScreeningView(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 36,
      color: DSColors.white,
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: filterMenu(),
          )
        ],
      ),
    );
  }

  /// 筛选菜单
  List<Widget> filterMenu({String? text}) {
    final List<Widget> viewList =
        _addressBookController.filterList.asMap().keys.map(
      (index) {
        return Expanded(
          child: DSTouchable(
            onPress: () async {
              if (_addressBookController.currentFilterIndex == index) {
                if (_addressBookController.filterList[index]["index"] == 0) {
                  _addressBookController.handleFilterListIndex(index, 1);
                } else {
                  _addressBookController.handleFilterListIndex(index, 0);
                }
              }

              _addressBookController.currentFilterIndex = index;
              await _loadData(isRefresh: true);
            },
            child: Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DSText(
                    data: _addressBookController.filterList[index]["dataList"]
                            [0]["value"]
                        .toString(),
                    style: TextStyle(
                      color: index == _addressBookController.currentFilterIndex
                          ? DSColors.black
                          : DSColors.color_858C96,
                    ),
                  ),
                  Icon(
                    index == _addressBookController.currentFilterIndex
                        ? _addressBookController.filterList[index]["index"] == 0
                            ? Icons.arrow_drop_up
                            : Icons.arrow_drop_down
                        : Icons.unfold_more_outlined,
                    size: index == _addressBookController.currentFilterIndex
                        ? 22
                        : 14,
                    color: index == _addressBookController.currentFilterIndex
                        ? DSColors.black
                        : DSColors.color_858C96,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ).toList();

    return viewList;
  }

  /// 右边视图
  Widget rightView() {
    return Obx(() {
      return EasyRefresh(
        /// 下拉刷新
        onRefresh: _refresh,

        /// 上拉加载
        onLoad: _loadData,
        controller: _addressBookController.easyRefreshController,
        child: ListView.builder(
          itemCount: _addressBookController.collectionList.length,
          // itemCount: 20,
          itemBuilder: (BuildContext context, int index) {
            final item = _addressBookController.collectionList[index];
            return Padding(
              padding: const EdgeInsets.only(
                left: 8,
                top: 12,
                right: 8,
              ),
              child: SideNavigationItemPage(
                item: item,
                onTap: (value) {
                  if (value?.clerkId != null) {
                    final cardInfoResponseData = CardInfoResponseData();
                    cardInfoResponseData.id = value?.clerkId;
                    cardInfoResponseData.styleType = value?.styleType;
                    _myCardController.jumpCardDetails(
                      item: cardInfoResponseData,
                      type: CardJumpType.addressBook,
                    );
                  }
                },
              ),
            );
          },
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DSColors.color_F8,
      appBar: isShowAppBar
          ? AppBar(
              backgroundColor: DSColors.white,
              iconTheme: const IconThemeData(color: Colors.black),
              elevation: 0,
              centerTitle: true,
              title: const DSText(
                data: "通讯录",
              ),
              actions: [
                const Icon(
                  Icons.search,
                  color: Colors.black,
                ),
                SizedBox(
                  width: DSCommonStyles.spacingMd,
                ),
                const Icon(
                  Icons.qr_code_scanner,
                  color: Colors.black,
                ),
                SizedBox(
                  width: DSCommonStyles.spacingMd,
                ),
              ],
            )
          : null,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(
              height: 3,
            ),
            quickOperationView(),
            Padding(
              padding: const EdgeInsets.only(
                top: 1,
              ),
              child: conditionScreeningView(context),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(
                  top: 12,
                  // left: 12,
                  // right: 12,
                ),
                // child: SideNavigationPage(),
                child: Container(
                  color: DSColors.color_E5,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // SingleChildScrollView(
                      //   child: Container(
                      //     width: 100,
                      //     color: Colors.white,
                      //     alignment: Alignment.topCenter,
                      //     child: ListView.builder(
                      //       itemExtent: 40,
                      //       itemCount: 10,
                      //       reverse: true,
                      //       shrinkWrap: true,
                      //       itemBuilder: (BuildContext context, int index) {
                      //         return DSTouchable(
                      //           onPress: () {},
                      //           child: Container(
                      //             // padding: const EdgeInsets.only(left: 10),
                      //             color: DSColors.color_E5,
                      //             child: Row(
                      //               mainAxisAlignment: MainAxisAlignment.center,
                      //               children: [
                      //                 Container(
                      //                   width: 2,
                      //                   height: 30,
                      //                   color: index == 2
                      //                       ? Colors.orange
                      //                       : Colors.white,
                      //                 ),
                      //                 Expanded(
                      //                   child: Container(
                      //                     padding: const EdgeInsets.symmetric(
                      //                       vertical: 10,
                      //                       horizontal: 5,
                      //                     ),
                      //                     color: index == 2
                      //                         ? DSColors.color_E5
                      //                         : Colors.white,
                      //                     alignment: Alignment.center,
                      //                     child: DSText(
                      //                       data: "第$index项啦",
                      //                       overflow: TextOverflow.ellipsis,
                      //                     ),
                      //                   ),
                      //                 ),
                      //               ],
                      //             ),
                      //           ),
                      //         );
                      //       },
                      //     ),
                      //     // Column(
                      //     //     // children: List.generate(20, (index) {
                      //     //     //   return DSTouchable(
                      //     //     //     onPress: () {},
                      //     //     //     child: Container(
                      //     //     //       // padding: const EdgeInsets.only(left: 10),
                      //     //     //       color: DSColors.color_E5,
                      //     //     //       child: Row(
                      //     //     //         mainAxisAlignment: MainAxisAlignment.center,
                      //     //     //         children: [
                      //     //     //           Container(
                      //     //     //             width: 2,
                      //     //     //             height: 30,
                      //     //     //             color: index == 2
                      //     //     //                 ? Colors.orange
                      //     //     //                 : Colors.white,
                      //     //     //           ),
                      //     //     //           Expanded(
                      //     //     //             child: Container(
                      //     //     //               padding: const EdgeInsets.symmetric(
                      //     //     //                 vertical: 10,
                      //     //     //                 horizontal: 5,
                      //     //     //               ),
                      //     //     //               color: index == 2
                      //     //     //                   ? DSColors.color_E5
                      //     //     //                   : Colors.white,
                      //     //     //               alignment: Alignment.center,
                      //     //     //               child: DSText(
                      //     //     //                 data: "第$index项啦",
                      //     //     //                 overflow: TextOverflow.ellipsis,
                      //     //     //               ),
                      //     //     //             ),
                      //     //     //           ),
                      //     //     //         ],
                      //     //     //       ),
                      //     //     //     ),
                      //     //     //   );
                      //     //     // }),
                      //     //     ),
                      //   ),
                      // ),
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: SizedBox(
                          width: 100,
                          child: Obx(() {
                            return ListView.builder(
                              itemExtent: 40,
                              itemCount:
                                  _addressBookController.tagCodeList.length,
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context, int index) {
                                return DSTouchable(
                                  onPress: () {
                                    _addressBookController.tabIndex = index;
                                    _loadData(isRefresh: true);
                                  },
                                  child: Obx(() {
                                    return Container(
                                      padding: const EdgeInsets.only(left: 5),
                                      color: index ==
                                              _addressBookController.tabIndex
                                          ? DSColors.color_E5
                                          : Colors.white,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Container(
                                            width: 2,
                                            height: 30,
                                            color: index ==
                                                    _addressBookController
                                                        .tabIndex
                                                ? DSColors.primaryColor
                                                : Colors.white,
                                          ),
                                          Expanded(
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 5,
                                              ),
                                              color: index ==
                                                      _addressBookController
                                                          .tabIndex
                                                  ? DSColors.color_E5
                                                  : Colors.white,
                                              alignment: Alignment.center,
                                              child: DSText(
                                                data: _addressBookController
                                                        .tagCodeList[index]
                                                        .name ??
                                                    "",
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }),
                                );
                              },
                            );
                          }),
                        ),
                      ),

                      Expanded(
                        child: rightView(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
