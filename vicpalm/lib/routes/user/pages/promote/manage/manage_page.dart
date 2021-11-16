import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/industry_constant.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/custom_sliver_delegate.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promote_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/promote/manage/manage_income_and_business_page.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/promote/manage/merchant_item_page.dart';
import 'package:com_weclubbing_vicpalm/widgets/protocol/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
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
  }

  /// 进度条
  Widget progressItemView({
    double progress = 0,
  }) {
    // double width = MediaQuery.of(context).size.width;
    double width = 273;

    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 10),
          width: width,
          height: 8,
          decoration: BoxDecoration(
            color: DSColors.color_DADEE2,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 10),
          width: progress / 100 * width,
          height: 8,
          decoration: BoxDecoration(
            color: DSColors.primaryColor,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ],
    );
  }

  /// 用户信息
  Widget userInfoView({
    required String codeName,
    required String promoterCode,
  }) {
    return Container(
      height: 49,
      color: Colors.transparent,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: DSImage.network(
              _userController.userInfo.headimg ?? "",
              width: 49,
              height: 49,
            ),
          ),
          const SizedBox(
            width: 8,
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _userController.userInfo.nickname ?? "用户名",
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  "$codeName : $promoterCode",
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    color: DSColors.color_767676,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  /// 个人代理
  Widget personalAgentView({
    String title = "",
    bool isHint = false,
    bool agentSettleAble = false,
  }) {
    return Row(
      children: [
        const Icon(
          Icons.perm_identity,
          size: 20,
          color: Colors.grey,
        ),
        Flexible(
          child: Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Text(
              title,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(),
            ),
          ),
        ),
        if (isHint)
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 1,
            ),
            margin: const EdgeInsets.only(left: 8),
            decoration: BoxDecoration(
              // color: DSColors.primaryColor,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: DSColors.primaryColor),
            ),
            child: Text(
              agentSettleAble ? "正式" : "临时",
              style: TextStyle(
                fontSize: 10,
                color: DSColors.primaryColor,
              ),
            ),
          ),
      ],
    );
  }

  /// 进度条
  Widget progressView({
    double percent = 0.0,
    int yearCount = 0,
    int minYearCount = 0,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "0",
          style: TextStyle(
            color: DSColors.black6,
          ),
        ),
        progressItemView(progress: percent),
        Text(
          "$yearCount/$minYearCount",
          style: TextStyle(
            color: DSColors.black6,
          ),
        ),
      ],
    );
  }

  /// 推广员
  Widget promoterView() {
    final agentPartnerStatus = _promoteController.agentPartnerStatus;

    /// 代理号
    final promoterCode = _userController.userInfo.promoterCode ?? "暂无";
    final promoterStart = agentPartnerStatus.star ?? 0;

    var codeName = "推广号";

    final status = agentPartnerStatus.status ?? -1;

    var agentSettleAble = false;

    var yearCount = agentPartnerStatus.yearCount ?? 0;

    var minYearCount = agentPartnerStatus.minYearCount ?? 0;

    /// 进度
    var percent = 0.0;

    if (status >= 0) {
      codeName = "代理号";
      yearCount = agentPartnerStatus.countPromoter ?? 0;
      minYearCount = agentPartnerStatus.minCountStarPartner ?? 0;
      agentSettleAble = agentPartnerStatus.agentSettleAble ?? false;

      if (promoterStart == 1) {
        codeName = IndustryConstant.APP_SHORT_NAME + "之星";
      }
    }

    if (minYearCount != 0) {
      percent = yearCount / minYearCount;
    }

    final isShow1 = minYearCount > 0 && status < 0 && promoterStart != 1;
    final isShow2 = minYearCount > 0 && status >= 0 && promoterStart != 1;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 12,
      ),
      color: Colors.white,
      child: Column(
        children: [
          userInfoView(
            codeName: codeName,
            promoterCode: promoterCode,
          ),
          if (isShow1 || isShow2)
            Column(
              children: [
                const SizedBox(
                  height: 30,
                ),
                personalAgentView(
                  title: isShow1
                      ? "推广员"
                      : isShow2
                          ? "代理人"
                          : "代理人",
                  isHint: isShow2,
                  agentSettleAble: agentSettleAble,
                ),
                const SizedBox(
                  height: 12,
                ),
                progressView(
                  percent: percent,
                  yearCount: yearCount,
                  minYearCount: minYearCount,
                ),
              ],
            ),
        ],
      ),
    );
  }

  /// 条目Item
  Widget entryItem({
    Function()? onTap,
    String? title,
    String hint = "",
  }) {
    return Container(
      height: 48,
      padding: EdgeInsets.symmetric(
        horizontal: DSCommonStyles.spacingSm,
      ),
      child: InkWell(
        onTap: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      title ?? "",
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ),
                  Visibility(
                    visible: hint.isNotEmpty,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      margin: EdgeInsets.only(left: DSCommonStyles.spacingXs),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: Text(
                        hint,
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
    );
  }

  /// 过期企业管理
  Widget expiredBusinessView() {
    bool isTeam = (_promoteController.agentPartnerStatus.relationAble != null &&
        _promoteController.agentPartnerStatus.relationAble!);

    return Container(
      margin: EdgeInsets.symmetric(
        vertical: DSCommonStyles.spacingSm,
      ),
      color: DSColors.white,
      child: Column(
        children: [
          if (isTeam)
            entryItem(
              title: "代理团队",
              hint: "新功能",
              onTap: () {
                Get.toNamed<dynamic>(UserPageKeys.promoterTeamPage);
              },
            ),
          if (isTeam)
            Container(
              margin: EdgeInsets.only(
                left: DSCommonStyles.spacingSm,
              ),
              width: MediaQuery.of(context).size.width,
              height: 1,
              color: DSColors.borderColor,
            ),
          entryItem(
            title: "过期企业管理",
            onTap: () {
              Get.toNamed<dynamic>(UserPageKeys.promoterOverduePage);
            },
          ),
        ],
      ),
    );
  }

  /// 时间筛选
  Widget getDateTime() {
    return SizedBox(
      height: 48,
      child: Obx(() {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DSTouchable(
              onPress: () {
                _promoteController.timeCurrentIndex = 0;
                final DateTime? maxDate = _promoteController.endDT.isEmpty
                    ? null
                    : DateTime.parse(_promoteController.endDT);
                DSDatetimePicker.show(
                    type: DSDatetimePickerType.date,
                    maxDate: maxDate?.add(const Duration(
                      hours: 23,
                      minutes: 59,
                      seconds: 59,
                    )),
                    onConfirm: (value) {
                      _promoteController.startDT =
                          value.format(format: "yyyy-MM-dd");
                    });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: _promoteController.timeCurrentIndex == 0
                          ? DSColors.primaryColor
                          : DSColors.borderColor,
                    ),
                  ),
                ),
                child: Text(
                  _promoteController.startDT.isEmpty
                      ? "起始日期"
                      : _promoteController.startDT,
                  style: TextStyle(
                    color: _promoteController.timeCurrentIndex == 0
                        ? DSColors.primaryColor
                        : DSColors.black3,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                "至",
                style: TextStyle(
                  color: DSColors.black3,
                  fontSize: 15,
                ),
              ),
            ),
            DSTouchable(
              onPress: () {
                _promoteController.timeCurrentIndex = 1;
                final DateTime? minDate = _promoteController.startDT.isEmpty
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
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: _promoteController.timeCurrentIndex == 1
                          ? DSColors.primaryColor
                          : DSColors.borderColor,
                    ),
                  ),
                ),
                child: Text(
                  _promoteController.endDT.isEmpty
                      ? "结束日期"
                      : _promoteController.endDT,
                  style: TextStyle(
                    color: _promoteController.timeCurrentIndex == 1
                        ? DSColors.primaryColor
                        : DSColors.black3,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ],
        );
      }),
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
    return GestureDetector(
      // onTap: () async {
      //   // print(
      //   //     'print 16:15: ${MediaQuery.of(context).padding.top + kToolbarHeight}');
      //   // final double appBarHeight =
      //   //     MediaQuery.of(context).padding.top + kToolbarHeight;
      //   // final renderBox =
      //   //     _filterMenu.currentContext!.findRenderObject() as RenderBox;
      //   // print('print 16:18: ${renderBox.localToGlobal(Offset.zero).dy}');
      //   // print('print 16:23: ${renderBox.globalToLocal(Offset.zero)}');
      //
      //   if (_globalKey.currentContext!.size!.height != 0) {
      //     await _scrollController.animateTo(
      //       _globalKey.currentContext!.size!.height,
      //       duration: const Duration(milliseconds: 300),
      //       curve: Curves.easeIn,
      //     );
      //
      //     Future.delayed(const Duration(milliseconds: 100), () {
      //       // show();
      //     });
      //   }
      // },
      onTap: filterPopup,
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
                    color: DSColors.primaryColor,
                    borderRadius: BorderRadius.circular(
                      DSCommonStyles.borderMd,
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        "总览",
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
                      return Text(
                        _promoteController.startDT.isEmpty
                            ? "起始日期"
                            : _promoteController.startDT,
                        style: TextStyle(
                          color: DSColors.black9,
                          fontSize: 15,
                        ),
                      );
                    }),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: Text(
                        "至",
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: DSColors.black9,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    Obx(() {
                      return Text(
                        _promoteController.endDT.isEmpty
                            ? "结束日期"
                            : _promoteController.endDT,
                        style: TextStyle(
                          color: DSColors.black9,
                          fontSize: 15,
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
                Text(
                  "筛选",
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

    // return DSDropdownMenuTheme.merge(
    //   data: DSDropdownMenuThemeData(
    //     dropdownMenuBackgroundColor: Colors.transparent,
    //   ),
    //   child: DSDropdownMenuButton(
    //     dropdownMenuBuilder: (_, cancel) {
    //       cancels = cancel;
    //       return Container(
    //         width: MediaQuery.of(context).size.width,
    //         height: 300,
    //         color: Colors.white,
    //         child: Column(
    //           children: [
    //             Expanded(
    //               child: SingleChildScrollView(
    //                 child: Padding(
    //                   padding: EdgeInsets.symmetric(
    //                     horizontal: DSCommonStyles.spacingSm,
    //                   ),
    //                   child: Obx(() {
    //                     return Column(
    //                       mainAxisAlignment: MainAxisAlignment.start,
    //                       crossAxisAlignment: CrossAxisAlignment.start,
    //                       children: [
    //                         getDateTime(),
    //                         getFilter(),
    //                       ],
    //                     );
    //                   }),
    //                 ),
    //               ),
    //             ),
    //             SizedBox(
    //               height: 48,
    //               child: Row(
    //                 children: [
    //                   Expanded(
    //                     child: DSTouchable(
    //                       onPress: () {
    //                         _promoteController.handleReset();
    //                       },
    //                       child: Container(
    //                         alignment: Alignment.center,
    //                         decoration: BoxDecoration(
    //                           border: Border(
    //                             top: BorderSide(color: DSColors.color_E5),
    //                           ),
    //                         ),
    //                         child: const Text(
    //                           "重置",
    //                         ),
    //                       ),
    //                     ),
    //                   ),
    //                   Expanded(
    //                     child: DSTouchable(
    //                       onPress: () {
    //                         if (cancels != null) {
    //                           cancels!();
    //                         }
    //                         _promoteController.getData();
    //                       },
    //                       child: Container(
    //                         alignment: Alignment.center,
    //                         decoration: const BoxDecoration(
    //                           color: Colors.blue,
    //                           border: Border(
    //                             top: BorderSide(color: Colors.blue),
    //                           ),
    //                         ),
    //                         child: const Text(
    //                           "完成",
    //                           style: TextStyle(
    //                             color: Colors.white,
    //                           ),
    //                         ),
    //                       ),
    //                     ),
    //                   ),
    //                 ],
    //               ),
    //             ),
    //           ],
    //         ),
    //       );
    //       // return getFilter();
    //     },
    //     builder: (_, show) {
    //       return GestureDetector(
    //         onTap: () async {
    //           // print(
    //           //     'print 16:15: ${MediaQuery.of(context).padding.top + kToolbarHeight}');
    //           // final double appBarHeight =
    //           //     MediaQuery.of(context).padding.top + kToolbarHeight;
    //           // final renderBox =
    //           //     _filterMenu.currentContext!.findRenderObject() as RenderBox;
    //           // print('print 16:18: ${renderBox.localToGlobal(Offset.zero).dy}');
    //           // print('print 16:23: ${renderBox.globalToLocal(Offset.zero)}');
    //
    //           if (_globalKey.currentContext!.size!.height != 0) {
    //             await _scrollController.animateTo(
    //               _globalKey.currentContext!.size!.height,
    //               duration: const Duration(milliseconds: 300),
    //               curve: Curves.easeIn,
    //             );
    //
    //             Future.delayed(const Duration(milliseconds: 100), () {
    //               show();
    //             });
    //           }
    //         },
    //         child: Container(
    //           color: Colors.white,
    //           height: 50,
    //           width: MediaQuery.of(context).size.width,
    //           child: Row(
    //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //             children: [
    //               Row(
    //                 children: [
    //                   Container(
    //                     padding: const EdgeInsets.symmetric(horizontal: 5),
    //                     decoration: BoxDecoration(
    //                       color: DSColors.primaryColor,
    //                       borderRadius: BorderRadius.circular(
    //                         DSCommonStyles.borderMd,
    //                       ),
    //                     ),
    //                     child: Row(
    //                       children: [
    //                         Text(
    //                           "总览",
    //                           overflow: TextOverflow.ellipsis,
    //                           style: TextStyle(
    //                             color: DSColors.white,
    //                             fontSize: 12,
    //                           ),
    //                         ),
    //                         Icon(
    //                           Icons.arrow_drop_down_outlined,
    //                           color: DSColors.white,
    //                         ),
    //                       ],
    //                     ),
    //                   ),
    //                   const SizedBox(
    //                     width: 12,
    //                   ),
    //                   Row(
    //                     children: [
    //                       Obx(() {
    //                         return Text(
    //                           _promoteController.startDT.isEmpty
    //                               ? "起始日期"
    //                               : _promoteController.startDT,
    //                           style: TextStyle(
    //                             color: DSColors.black9,
    //                             fontSize: 15,
    //                           ),
    //                         );
    //                       }),
    //                       Padding(
    //                         padding: const EdgeInsets.symmetric(horizontal: 5),
    //                         child: Text(
    //                           "至",
    //                           overflow: TextOverflow.ellipsis,
    //                           style: TextStyle(
    //                             color: DSColors.black9,
    //                             fontSize: 15,
    //                           ),
    //                         ),
    //                       ),
    //                       Obx(() {
    //                         return Text(
    //                           _promoteController.endDT.isEmpty
    //                               ? "结束日期"
    //                               : _promoteController.endDT,
    //                           style: TextStyle(
    //                             color: DSColors.black9,
    //                             fontSize: 15,
    //                           ),
    //                         );
    //                       }),
    //                     ],
    //                   ),
    //                 ],
    //               ),
    //               Row(
    //                 children: [
    //                   Icon(
    //                     Icons.filter_alt_outlined,
    //                     size: 15,
    //                     color: DSColors.black9,
    //                   ),
    //                   Text(
    //                     "筛选",
    //                     style: TextStyle(
    //                       color: DSColors.black9,
    //                     ),
    //                   )
    //                 ],
    //               ),
    //             ],
    //           ),
    //         ),
    //       );
    //     },
    //     activeBuilder: (_, show) {
    //       return GestureDetector(
    //         onTap: () {
    //           // if (_globalKey.currentContext!.size!.height != 0) {
    //           //   _scrollController.animateTo(
    //           //     _globalKey.currentContext!.size!.height,
    //           //     duration: const Duration(milliseconds: 300),
    //           //     curve: Curves.easeIn,
    //           //   );
    //           // }
    //           show();
    //         },
    //         child: SizedBox(
    //           height: 50,
    //           child: Row(
    //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //             children: [
    //               Row(
    //                 children: [
    //                   Container(
    //                     padding: const EdgeInsets.symmetric(horizontal: 5),
    //                     decoration: BoxDecoration(
    //                       color: DSColors.primaryColor,
    //                       borderRadius: BorderRadius.circular(
    //                         DSCommonStyles.borderMd,
    //                       ),
    //                     ),
    //                     child: Row(
    //                       children: [
    //                         Text(
    //                           "总览",
    //                           overflow: TextOverflow.ellipsis,
    //                           style: TextStyle(
    //                             color: DSColors.white,
    //                             fontSize: 12,
    //                           ),
    //                         ),
    //                         Icon(
    //                           Icons.arrow_drop_down_outlined,
    //                           color: DSColors.white,
    //                         ),
    //                       ],
    //                     ),
    //                   ),
    //                   const SizedBox(
    //                     width: 12,
    //                   ),
    //                   Row(
    //                     children: [
    //                       Obx(() {
    //                         return Text(
    //                           _promoteController.startDT.isEmpty
    //                               ? "起始日期"
    //                               : _promoteController.startDT,
    //                           style: TextStyle(
    //                             color: DSColors.black9,
    //                             fontSize: 15,
    //                           ),
    //                         );
    //                       }),
    //                       Padding(
    //                         padding: const EdgeInsets.symmetric(horizontal: 5),
    //                         child: Text(
    //                           "至",
    //                           overflow: TextOverflow.ellipsis,
    //                           style: TextStyle(
    //                             color: DSColors.black9,
    //                             fontSize: 15,
    //                           ),
    //                         ),
    //                       ),
    //                       Obx(() {
    //                         return Text(
    //                           _promoteController.endDT.isEmpty
    //                               ? "结束日期"
    //                               : _promoteController.endDT,
    //                           style: TextStyle(
    //                             color: DSColors.black9,
    //                             fontSize: 15,
    //                           ),
    //                         );
    //                       }),
    //                     ],
    //                   ),
    //                 ],
    //               ),
    //               Row(
    //                 children: [
    //                   Icon(
    //                     Icons.filter_alt_outlined,
    //                     size: 15,
    //                     color: DSColors.black9,
    //                   ),
    //                   Text(
    //                     "筛选",
    //                     style: TextStyle(
    //                       color: DSColors.black9,
    //                     ),
    //                   )
    //                 ],
    //               ),
    //             ],
    //           ),
    //         ),
    //       );
    //     },
    //   ),
    // );
  }

  /// 筛选弹窗
  void filterPopup() {
    showMaterialModalBottomSheet<dynamic>(
      context: context,
      enableDrag: false,
      backgroundColor: DSColors.black.withOpacity(0.3),
      builder: (BuildContext context) {
        return Container(
          width: MediaQuery.of(context).size.width,
          // height: MediaQuery.of(context).size.height / 1.5,
          height: 492,
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).padding.bottom,
          ),
          decoration: const BoxDecoration(
            // color: Colors.orange,
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          child: Column(
            children: [
              Container(
                width: MediaQuery.of(context).size.width,
                height: 48,
                // color: Colors.orange,
                alignment: Alignment.center,
                child: const Text(
                  "全部筛选",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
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
              Container(
                height: 48,
                padding: EdgeInsets.only(
                  left: DSCommonStyles.spacingSm,
                  right: DSCommonStyles.spacingSm,
                ),
                margin: EdgeInsets.only(
                  top: DSCommonStyles.spacingSm,
                ),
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
                            color: DSColors.color_F8,
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: const Text(
                            "重置选择",
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: DSCommonStyles.spacingSm,
                    ),
                    Expanded(
                      child: DSTouchable(
                        onPress: () {
                          if (cancels != null) {
                            cancels!();
                          }
                          _promoteController.getData();
                          Navigator.pop(context);
                        },
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: DSColors.primaryColor,
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: const Text(
                            "完成",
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
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "推广管理",
      action: [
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
            child: Text(
              "推广说明",
              style: TextStyle(
                color: DSColors.primaryColor,
              ),
            ),
          ),
        )
      ],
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
                  Obx(() {
                    return promoterView();
                  }),
                  Padding(
                    padding: EdgeInsets.only(top: DSCommonStyles.spacingSm),
                    child: const ManageIncomeAndBusinessPage(),
                  ),
                  Obx(() {
                    return expiredBusinessView();
                  }),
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

class NewUserProgressWidget extends StatelessWidget {
  int progress;
  double width = 200;
  double height = 20;
  double radius = 5;

  NewUserProgressWidget(this.progress);

  @override
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(radius)),
          child: Stack(
            children: <Widget>[
              Container(
                width: width,
                height: height,
                decoration: BoxDecoration(color: Colors.red),
              ),
              Positioned(
                left: 0,
                child: ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(radius)),
                  child: Container(
                    width: progress / 100 * width,
                    height: height,
                    decoration: BoxDecoration(color: Colors.amberAccent),
                  ),
                ),
              )
            ],
          )),
    );
  }
}
