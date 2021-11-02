import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/industry_constant.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/custom_sliver_delegate.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promote_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/promote/manage/merchant_item_page.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/promote/manage/merchant_list_item.dart';
import 'package:com_weclubbing_vicpalm/widgets/protocol/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

/// create by 韦斌 on 2021/8/16 16:44
/// 说明: 推广管理
class ManagePage extends StatefulWidget {
  /// 构造函数
  const ManagePage({Key? key}) : super(key: key);

  @override
  _ManagePageState createState() => _ManagePageState();
}

class _ManagePageState extends State<ManagePage>
    with SingleTickerProviderStateMixin {
  /// 控制器
  final _promoteController = Get.find<PromoteController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// tab列表配置
  final List<String> _incomeAndEnterpriseItemList = ["收入", "企业数"];

  /// tab控制器
  late TabController _tabController;

  ///
  final GlobalKey _globalKey = GlobalKey();

  /// 筛选菜单key
  final GlobalKey _filterMenu = GlobalKey();

  /// CustomScrollView控制器
  final ScrollController _scrollController = ScrollController();

  /// 弹出筛选菜单关闭函数
  Future<void> Function()? cancels;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: _incomeAndEnterpriseItemList.length,
      vsync: this,
    );
  }

  /// 推广员
  Widget promoterView() {
    return Container(
      margin: const EdgeInsets.only(
        top: 12,
        left: 12,
        right: 12,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Container(
            height: 45,
            child: Row(
              children: [
                Container(
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(
                        _userController.userInfo.headimg ?? "",
                      ),
                      fit: BoxFit.fill,
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      left: 10,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DSText(
                          data: _userController.userInfo.nickname,
                          overflow: TextOverflow.ellipsis,
                        ),
                        DSText(
                          data:
                              "代理号: ${_userController.userInfo.promoterCode ?? ""}",
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          const SizedBox(
            height: 24,
          ),
          Row(
            children: [
              Icon(
                Icons.perm_identity,
                size: 20,
                color: Colors.grey,
              ),
              Flexible(
                child: Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: DSText(
                    data: _promoteController
                                .manageAllData.agentPartnerStatus?.status ==
                            1
                        ? "个人代理"
                        : "推广员",
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                ),
                margin: const EdgeInsets.only(left: 8),
                decoration: BoxDecoration(
                  color: DSColors.primaryColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: DSText(
                  data: "临时",
                  style: TextStyle(
                    fontSize: 10,
                    color: DSColors.white,
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 10,
            ),
            child: Row(
              children: [
                const DSText(
                  data: "0",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 10),
                    height: 12,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                DSText(
                  data:
                      "${_promoteController.manageAllData.agentPartnerStatus?.yearCount ?? 0}/${_promoteController.manageAllData.agentPartnerStatus?.minYearCount ?? 0}",
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  /// 收入和企业数item
  Widget incomeAndEnterpriseItemView({
    String? label,
    String? amount,
    String? unit = "元",
  }) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DSText(
            data: label,
            style: const TextStyle(
              fontWeight: FontWeight.normal,
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 7,
            ),
            child: Row(
              children: [
                Flexible(
                  child: DSText(
                    data: amount,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                DSText(
                  data: unit,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 收入
  Widget incomeView() {
    final int sum = _promoteController
            .manageAllData.promoterRelationUserInfo?.income?.sum ??
        0;
    final int sumYear = _promoteController
            .manageAllData.promoterRelationUserInfo?.income?.sumYear ??
        0;
    final int sumMine = _promoteController
            .manageAllData.promoterRelationUserInfo?.income?.sumMine ??
        0;
    final int sumYearMine = _promoteController
            .manageAllData.promoterRelationUserInfo?.income?.sumYearMine ??
        0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Visibility(
          visible:
              _promoteController.manageAllData.agentPartnerStatus?.status == 1,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const DSText(
                      data: "所有总收益",
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: DSCommonStyles.spacingSm),
                      child: DSText(
                        data: "包含旗下推广员带来的收益",
                        style: TextStyle(
                          fontSize: 10,
                          color: DSColors.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    incomeAndEnterpriseItemView(
                      label: '总收益',
                      amount: Util.getPriceInFen2yuan(sum.toString()),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    incomeAndEnterpriseItemView(
                      label: '总年费收益',
                      amount: Util.getPriceInFen2yuan(sumYear.toString()),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const DSText(
              data: "我的推广收益",
            ),
            Row(
              children: [
                incomeAndEnterpriseItemView(
                  label: '我推广的总收益',
                  amount: Util.getPriceInFen2yuan(sumMine.toString()),
                ),
                const SizedBox(
                  width: 10,
                ),
                incomeAndEnterpriseItemView(
                  label: '我推广的年费',
                  amount: Util.getPriceInFen2yuan(sumYearMine.toString()),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  /// 企业数
  Widget enterpriseView() {
    final int count = _promoteController
            .manageAllData.promoterRelationUserInfo?.merchant?.count ??
        0;
    final int countYear = _promoteController
            .manageAllData.promoterRelationUserInfo?.merchant?.countYear ??
        0;
    final int countMine = _promoteController
            .manageAllData.promoterRelationUserInfo?.merchant?.countMine ??
        0;
    final int countYearMine = _promoteController
            .manageAllData.promoterRelationUserInfo?.merchant?.countYearMine ??
        0;

    return Column(
      children: [
        Visibility(
          visible:
              _promoteController.manageAllData.agentPartnerStatus?.status == 1,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const DSText(
                      data: "所有总入驻",
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: DSCommonStyles.spacingSm),
                      child: DSText(
                        data: "包含旗下推广员带来的入驻",
                        style: TextStyle(
                          fontSize: 10,
                          color: DSColors.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    incomeAndEnterpriseItemView(
                      label: '总入驻',
                      amount: "$count",
                      unit: "家",
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    incomeAndEnterpriseItemView(
                      label: '总年费入驻',
                      amount: "$countYear",
                      unit: "家",
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const DSText(
              data: "我自己的入驻",
            ),
            Row(
              children: [
                incomeAndEnterpriseItemView(
                  label: '我推广的总入驻',
                  amount: "$countMine",
                  unit: "家",
                ),
                const SizedBox(
                  width: 10,
                ),
                incomeAndEnterpriseItemView(
                  label: '总年费入驻',
                  amount: "$countYearMine",
                  unit: "家",
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  /// 收入和企业数
  Widget incomeAndEnterpriseView() {
    return Container(
      margin: const EdgeInsets.only(
        left: 12,
        top: 12,
        right: 12,
      ),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Obx(() {
          //   return Row(
          //     children:
          //         List.generate(_incomeAndEnterpriseItemList.length, (index) {
          //       return DSTouchable(
          //         onPress: () {
          //           _promoteController.manageCurrentIndex = index;
          //         },
          //         child: Container(
          //           padding: EdgeInsets.only(
          //             left: index != 0 ? 20 : 0,
          //           ),
          //           child: Column(
          //             children: [
          //               DSText(
          //                 data: _incomeAndEnterpriseItemList[index],
          //               ),
          //               Container(
          //                 width: 20,
          //                 height: 5,
          //                 margin: EdgeInsets.only(top: 5),
          //                 decoration: BoxDecoration(
          //                   color:
          //                       index == _promoteController.manageCurrentIndex
          //                           ? Colors.blue
          //                           : Colors.transparent,
          //                   borderRadius: BorderRadius.circular(10),
          //                 ),
          //               ),
          //             ],
          //           ),
          //         ),
          //       );
          //     }),
          //   );
          // }),
          // Obx(() {
          //   return Padding(
          //     padding: const EdgeInsets.only(top: 10),
          //     child: IndexedStack(
          //       index: _promoteController.manageCurrentIndex,
          //       children: <Widget>[
          //         incomeView(),
          //         enterpriseView(),
          //       ],
          //     ),
          //   );
          // }),
          TabBar(
            tabs: _incomeAndEnterpriseItemList.map((f) {
              return Text(f);
            }).toList(),
            isScrollable: true,
            controller: _tabController,
            indicatorSize: TabBarIndicatorSize.label,
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.black,
          ),
          Obx(() {
            return Container(
              height:
                  _promoteController.manageAllData.agentPartnerStatus?.status ==
                          1
                      ? 160
                      : 80,
              padding: const EdgeInsets.only(top: 10),
              child: TabBarView(
                controller: _tabController,
                children: [
                  incomeView(),
                  enterpriseView(),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  /// 过期企业管理
  Widget expiredBusinessView() {
    final viewDataList = <Map<String, Object>>[
      {
        "title": "过期企业管理",
        "hint": "",
        "onTap": () {
          Get.toNamed<dynamic>(UserPageKeys.promoterOverduePage);
        },
      },
    ];

    /// 是否显示代理团队
    if (_promoteController.manageAllData.agentPartnerStatus != null &&
        _promoteController.manageAllData.agentPartnerStatus?.relationAble !=
            null &&
        _promoteController.manageAllData.agentPartnerStatus!.relationAble!) {
      viewDataList.insert(
        0,
        {
          "title": "代理团队",
          "hint": "新功能",
          "onTap": () {
            Get.toNamed<dynamic>(UserPageKeys.promoterTeamPage);
          },
        },
      );
    }

    final List<Widget> viewList = [];

    List.generate(viewDataList.length, (index) {
      viewList.add(
        Container(
          height: 48,
          decoration: BoxDecoration(
            // color: Colors.greenAccent,
            border: Border(
              bottom: BorderSide(
                color: index == viewDataList.length - 1
                    ? Colors.transparent
                    : DSColors.color_E5,
              ),
            ),
          ),
          child: InkWell(
            onTap: viewDataList[index]['onTap'] as Function(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Flexible(
                        child: DSText(
                          data: viewDataList[index]['title'] as String,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                      Visibility(
                        visible: (viewDataList[index]['hint'] as String) != "",
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          margin:
                              EdgeInsets.only(left: DSCommonStyles.spacingXs),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(2),
                          ),
                          child: DSText(
                            data: viewDataList[index]['hint'] as String,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 15,
                  color: Colors.grey.withAlpha(100),
                ),
              ],
            ),
          ),
        ),
      );
    });

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: DSCommonStyles.spacingSm,
      ),
      margin: EdgeInsets.symmetric(
        horizontal: DSCommonStyles.spacingSm,
        vertical: DSCommonStyles.spacingMd,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(
          DSCommonStyles.borderSm,
        ),
      ),
      child: Column(
        children: viewList,
      ),
    );
  }

  /// 时间筛选
  Widget getDateTime() {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DSText(
              data: "时间",
              style: TextStyle(color: DSColors.black9),
            ),
            Padding(
              padding: EdgeInsets.only(top: DSCommonStyles.spacingSm),
              child: Obx(() {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    DSTouchable(
                      onPress: () {
                        final DateTime? maxDate =
                            _promoteController.endDT.isEmpty
                                ? null
                                : DateTime.parse(_promoteController.endDT);
                        DSDatetimePicker.show(
                            type: DSDatetimePickerType.date,
                            maxDate: maxDate,
                            onConfirm: (value) {
                              _promoteController.startDT =
                                  value.format(format: "yyyy-MM-dd");
                            });
                      },
                      child: DSText(
                        data: _promoteController.startDT.isEmpty
                            ? "起始日期"
                            : _promoteController.startDT,
                        style: TextStyle(color: DSColors.black3, fontSize: 14),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: DSText(
                        data: "至",
                        style: TextStyle(color: DSColors.black3, fontSize: 14),
                      ),
                    ),
                    DSTouchable(
                      onPress: () {
                        final DateTime? minDate =
                            _promoteController.startDT.isEmpty
                                ? null
                                : DateTime.parse(_promoteController.startDT);
                        DSDatetimePicker.show(
                            type: DSDatetimePickerType.date,
                            minDate: minDate,
                            onConfirm: (value) {
                              _promoteController.endDT =
                                  value.format(format: "yyyy-MM-dd");
                            });
                      },
                      child: DSText(
                        data: _promoteController.endDT.isEmpty
                            ? "结束日期"
                            : _promoteController.endDT,
                        style: TextStyle(color: DSColors.black3, fontSize: 14),
                      ),
                    ),
                  ],
                );
              }),
            ),
          ],
        ),
      ],
    );
  }

  Widget getFilter() {
    final List<Widget> viewList = [];
    for (int i = 0; i < _promoteController.filterList.length; i++) {
      final List<Map<String, dynamic>> dataList = _promoteController
          .filterList[i]["dataList"] as List<Map<String, dynamic>>;

      viewList.add(
        Padding(
          padding: EdgeInsets.only(top: DSCommonStyles.spacingSm),
          child: Obx(() {
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      _promoteController.filterList[i]["title"].toString(),
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                dataList.isEmpty
                    ? Text(
                        _promoteController.filterList[i]["noTitle"].toString(),
                        style: TextStyle(
                          color: DSColors.black6,
                        ),
                      )
                    : Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: dataList.asMap().keys.map((index) {
                          return DSTagTheme(
                            data: DSTagThemeData(
                              color: index ==
                                      _promoteController.filterList[i]["index"]
                                  ? DSColors.primaryColor.withOpacity(0.2)
                                  : DSColors.color_F8,
                              titleStyle: TextStyle(
                                fontSize: 12,
                                color: index ==
                                        _promoteController.filterList[i]
                                            ["index"]
                                    ? DSColors.primaryColor
                                    : DSColors.black9,
                              ),
                            ),
                            child: DSTag(
                              title: dataList[index]["value"].toString(),
                              click: () {
                                if (index ==
                                    _promoteController.filterList[i]["index"]) {
                                  _promoteController.changeFilterTitle(i, -1);
                                } else {
                                  _promoteController.changeFilterTitle(
                                      i, index);
                                }
                              },
                            ),
                          );
                        }).toList(),
                      ),
              ],
            );
          }),
        ),
      );
    }
    return Column(
      children: viewList,
    );
  }

  /// 筛选菜单栏
  Widget filterMenuBarView() {
    return DSDropdownMenuTheme.merge(
      data: DSDropdownMenuThemeData(
        dropdownMenuBackgroundColor: Colors.transparent,
      ),
      child: DSDropdownMenuButton(
        dropdownMenuBuilder: (_, cancel) {
          cancels = cancel;
          return Container(
            width: MediaQuery.of(context).size.width,
            height: 300,
            color: Colors.white,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: DSCommonStyles.spacingSm,
                      ),
                      child: Obx(() {
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            getDateTime(),
                            getFilter(),
                          ],
                        );
                      }),
                    ),
                  ),
                ),
                SizedBox(
                  height: 48,
                  child: Row(
                    children: [
                      Expanded(
                        child: DSTouchable(
                          onPress: () {
                            _promoteController.handleReset();
                          },
                          child: Container(
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              border: Border(
                                top: BorderSide(color: DSColors.color_E5),
                              ),
                            ),
                            child: const DSText(
                              data: "重置",
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: DSTouchable(
                          onPress: () {
                            if (cancels != null) {
                              cancels!();
                            }
                            _promoteController.getData();
                          },
                          child: Container(
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                              color: Colors.blue,
                              border: Border(
                                top: BorderSide(color: Colors.blue),
                              ),
                            ),
                            child: const DSText(
                              data: "完成",
                              style: TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
          // return getFilter();
        },
        builder: (_, show) {
          return GestureDetector(
            onTap: () async {
              // print(
              //     'print 16:15: ${MediaQuery.of(context).padding.top + kToolbarHeight}');
              // final double appBarHeight =
              //     MediaQuery.of(context).padding.top + kToolbarHeight;
              // final renderBox =
              //     _filterMenu.currentContext!.findRenderObject() as RenderBox;
              // print('print 16:18: ${renderBox.localToGlobal(Offset.zero).dy}');
              // print('print 16:23: ${renderBox.globalToLocal(Offset.zero)}');

              if (_globalKey.currentContext!.size!.height != 0) {
                await _scrollController.animateTo(
                  _globalKey.currentContext!.size!.height,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeIn,
                );

                Future.delayed(const Duration(milliseconds: 100), () {
                  show();
                });
              }
            },
            child: Container(
              color: Colors.white,
              height: 50,
              width: MediaQuery.of(context).size.width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          color: DSColors.black,
                          borderRadius: BorderRadius.circular(
                            DSCommonStyles.borderMd,
                          ),
                        ),
                        child: Row(
                          children: [
                            DSText(
                              data: "总览",
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: DSColors.white,
                                fontSize: 12,
                              ),
                            ),
                            Icon(
                              Icons.arrow_drop_down_outlined,
                              color: DSColors.white,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 12,
                      ),
                      Row(
                        children: [
                          Obx(() {
                            return DSText(
                              data: _promoteController.startDT.isEmpty
                                  ? "起始日期"
                                  : _promoteController.startDT,
                              style: TextStyle(
                                color: DSColors.black9,
                                fontSize: 12,
                              ),
                            );
                          }),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            child: DSText(
                              data: "至",
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: DSColors.black9,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          Obx(() {
                            return DSText(
                              data: _promoteController.endDT.isEmpty
                                  ? "结束日期"
                                  : _promoteController.endDT,
                              style: TextStyle(
                                color: DSColors.black9,
                                fontSize: 12,
                              ),
                            );
                          }),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.filter_alt_outlined,
                        size: 15,
                        color: DSColors.black9,
                      ),
                      DSText(
                        data: "筛选",
                        style: TextStyle(
                          color: DSColors.black9,
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          );
        },
        activeBuilder: (_, show) {
          return GestureDetector(
            onTap: () {
              // if (_globalKey.currentContext!.size!.height != 0) {
              //   _scrollController.animateTo(
              //     _globalKey.currentContext!.size!.height,
              //     duration: const Duration(milliseconds: 300),
              //     curve: Curves.easeIn,
              //   );
              // }
              show();
            },
            child: SizedBox(
              height: 50,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          color: DSColors.black,
                          borderRadius: BorderRadius.circular(
                            DSCommonStyles.borderMd,
                          ),
                        ),
                        child: Row(
                          children: [
                            DSText(
                              data: "总览",
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: DSColors.white,
                                fontSize: 12,
                              ),
                            ),
                            Icon(
                              Icons.arrow_drop_down_outlined,
                              color: DSColors.white,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 12,
                      ),
                      Row(
                        children: [
                          Obx(() {
                            return DSText(
                              data: _promoteController.startDT.isEmpty
                                  ? "起始日期"
                                  : _promoteController.startDT,
                              style: TextStyle(
                                color: DSColors.black9,
                                fontSize: 12,
                              ),
                            );
                          }),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            child: DSText(
                              data: "至",
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: DSColors.black9,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          Obx(() {
                            return DSText(
                              data: _promoteController.endDT.isEmpty
                                  ? "结束日期"
                                  : _promoteController.endDT,
                              style: TextStyle(
                                color: DSColors.black9,
                                fontSize: 12,
                              ),
                            );
                          }),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.filter_alt_outlined,
                        size: 15,
                        color: DSColors.black9,
                      ),
                      DSText(
                        data: "筛选",
                        style: TextStyle(
                          color: DSColors.black9,
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(
          color: Colors.black, //修改颜色
        ),
        title: DSText(
          data: "推广管理",
          style: TextStyle(
            color: DSColors.black,
            fontSize: 16,
            fontWeight: FontWeight.normal,
          ),
        ),
        centerTitle: true,
        actions: [
          DSTouchable(
            onPress: () {
              Get.toNamed<dynamic>(
                ProtocolPageKeys.protocolPage,
                arguments: {
                  "title": "推广说明",
                  "url": IndustryConstant.link_promoterIntroduce
                },
              );
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Row(
                children: const [
                  Icon(
                    Icons.help_outline,
                    color: Colors.blue,
                    size: 20,
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  DSText(
                    data: "推广说明",
                    style: TextStyle(
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
      body: DSRefresher(
        onRefresh: _promoteController.refreshs,
        onLoad: _promoteController.getData,
        controller: _promoteController.manageRefresher,
        child: CustomScrollView(
          controller: _scrollController,
          slivers: <Widget>[
            SliverToBoxAdapter(
              child: Column(
                key: _globalKey,
                children: [
                  promoterView(),
                  incomeAndEnterpriseView(),
                  expiredBusinessView(),
                ],
              ),
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: CustomSliverDelegate(
                child: Container(
                  key: _filterMenu,
                  width: MediaQuery.of(context).size.width,
                  height: 50,
                  color: Colors.white,
                  padding: EdgeInsets.symmetric(
                    horizontal: DSCommonStyles.spacingSm,
                  ),
                  child: filterMenuBarView(),
                ),
                minHeight: 50,
                maxHeight: 50,
              ),
            ),
            SliverToBoxAdapter(
              child: Obx(() {
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: _promoteController.merchantList.length,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    final item = _promoteController.merchantList[index];
                    return MerchantItemPage(
                      name: item.name,
                      tagName: item.tagName,
                      free: item.free,
                      checkInST: item.checkInST,
                      checkInET: item.checkInET,
                      onPress: () {
                        print('print 09:30: ${item}');
                      },
                    );
                  },
                );
              }),
            ),
            SliverToBoxAdapter(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: (MediaQuery.of(context).size.height -
                        MediaQuery.of(context).padding.top -
                        kToolbarHeight) ~/
                    130,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (BuildContext context, int index) {
                  return const SizedBox(
                    height: 100,
                    width: 100,
                    // color: index.isEven ? Colors.blue : Colors.red,
                  );
                },
              ),
            ),
          ],
        ),
      ),
      // body: EasyRefresh(
      //   onLoad: () async {},
      //   onRefresh: () async {},
      //   child: Column(
      //     children: [
      //       Column(
      //         key: _globalKey,
      //         children: [
      //           promoterView(),
      //           incomeAndEnterpriseView(),
      //           expiredBusinessView(),
      //           Container(
      //             margin: const EdgeInsets.only(
      //               left: 12,
      //               top: 12,
      //               right: 12,
      //             ),
      //             width: MediaQuery.of(context).size.width,
      //             height: 48,
      //             color: Colors.blue,
      //           ),
      //         ],
      //       ),
      //       ListView.builder(
      //         shrinkWrap: true,
      //         physics: const NeverScrollableScrollPhysics(),
      //         itemCount: 10,
      //         itemBuilder: (BuildContext context, int index) {
      //           return Container(
      //             width: 100,
      //             height: 100,
      //             margin: const EdgeInsets.only(
      //               top: 10,
      //               left: 12,
      //               right: 12,
      //             ),
      //             color: Colors.red,
      //           );
      //         },
      //       ),
      //       SizedBox(
      //         width: MediaQuery.of(context).size.width,
      //         height: MediaQuery.of(context).size.height,
      //       ),
      //     ],
      //   ),
      // ),
      // body: Stack(
      //   children: [
      //     NotificationListener(
      //       onNotification: (notification) {
      //         if (notification is ScrollUpdateNotification &&
      //             notification.depth == 0) {
      //           double barHeight = 0.0;
      //           if (notification.metrics.pixels > 0) {
      //             barHeight = _globalKey.currentContext!.size!.height;
      //           }
      //
      //           if (notification.metrics.pixels > barHeight) {
      //             _promoteController.isShowFilterBar = true;
      //           } else {
      //             _promoteController.isShowFilterBar = false;
      //           }
      //         }
      //         return true;
      //       },
      //       child: EasyRefresh(
      //         onLoad: () async {},
      //         onRefresh: () async {},
      //         child: Column(
      //           children: [
      //             Column(
      //               key: _globalKey,
      //               children: [
      //                 promoterView(),
      //                 incomeAndEnterpriseView(),
      //                 expiredBusinessView(),
      //               ],
      //             ),
      //             ListView.builder(
      //               shrinkWrap: true,
      //               physics: const NeverScrollableScrollPhysics(),
      //               itemCount: 10,
      //               itemBuilder: (BuildContext context, int index) {
      //                 return Container(
      //                   width: 100,
      //                   height: 100,
      //                   margin: const EdgeInsets.only(top: 10),
      //                   color: Colors.red,
      //                 );
      //               },
      //             )
      //           ],
      //         ),
      //       ),
      //     ),
      //     Obx(() {
      //       return Visibility(
      //         visible: _promoteController.isShowFilterBar,
      //         child: Container(
      //           width: MediaQuery.of(context).size.width,
      //           height: 48,
      //           color: Colors.blue,
      //           // child: Text((_globalKey.currentContext!.size!.height).toString()),
      //         ),
      //       );
      //     }),
      //   ],
      // ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
