import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/bonus_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/bonus_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/get_income_page_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' as getx;
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/bonus_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// create by 韦斌 on 2021/8/20 16:51
/// 说明: 奖励金
@GetXRouteGetPage(
  name: UserPageKeys.bonusPage,
  binding: BonusBinding,
)
class BonusPage extends StatefulWidget {
  /// 构造函数
  const BonusPage({Key? key}) : super(key: key);

  @override
  _BonusPageState createState() => _BonusPageState();
}

class _BonusPageState extends State<BonusPage> {
  /// 控制器
  final _bonusController = Get.find<BonusController>();

  Future<void> Function()? cancels;

  /// 筛选菜单栏
  List<Widget> filterMenuBarView() {
    final List<Widget> listView = _bonusController.filterList.asMap().keys.map(
      (index) {
        return DSDropdownMenuTheme.merge(
          data: DSDropdownMenuThemeData(
            dropdownMenuBackgroundColor: Colors.transparent,
          ),
          child: DSDropdownMenuButton(
            // allowClick: true,
            // clickClose: true,
            dropdownMenuBuilder: (_, cancel) {
              cancels = cancel;
              return getFilter();
            },
            builder: (_, show) {
              return Container(
                width: (MediaQuery.of(context).size.width - 32) / 3,
                height: 42,
                // color: Colors.orange,
                child: GestureDetector(
                  onTap: () {
                    show();
                    _bonusController.currentIndex = index;
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: Text(
                          _bonusController.filterList[index]["dataList"]
                                  [_bonusController.filterList[index]["index"]]
                                  ["value"]
                              .toString(),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const Icon(
                        Icons.arrow_drop_down_outlined,
                      ),
                    ],
                  ),
                ),
              );
            },
            activeBuilder: (_, show) {
              return Container(
                width: (MediaQuery.of(context).size.width - 32) / 3,
                height: 42,
                // color: Colors.blue,
                child: GestureDetector(
                  onTap: () {
                    show();
                    _bonusController.currentIndex = index;
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Flexible(
                        child: Text(
                          _bonusController.filterList[index]["dataList"]
                                  [_bonusController.filterList[index]["index"]]
                                  ["value"]
                              .toString(),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const Icon(
                        Icons.arrow_drop_up,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    ).toList();

    return listView;
  }

  /// 弹出菜单列表视图
  Widget getFilter() {
    final List<Widget> viewList =
        _bonusController.filterList.asMap().keys.map((i) {
      final List<Map<String, dynamic>> dataList = _bonusController.filterList[i]
          ["dataList"] as List<Map<String, dynamic>>;

      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
            bottomRight: Radius.circular(12),
            bottomLeft: Radius.circular(12),
          ),
          color: DSColors.white,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _bonusController.filterList[i]["hint"].toString(),
              style: TextStyle(
                fontSize: 14,
                color: DSColors.black3,
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: dataList.asMap().keys.map((index) {
                return DSTagTheme(
                  data: DSTagThemeData(
                      minWidth: 80,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      color: _bonusController.filterList[i]["index"] as int ==
                              index
                          ? context.color_primary.withOpacity(0.2)
                          : DSColors.color_EE,
                      titleStyle: TextStyle(
                        fontSize: 12,
                        color: _bonusController.filterList[i]["index"] as int ==
                                index
                            ? context.color_primary
                            : DSColors.black9,
                      )),
                  child: DSTag(
                    title: dataList[index]["value"].toString(),
                    click: () {
                      _bonusController.changeFilterTitle(
                        _bonusController.currentIndex,
                        index,
                      );

                      if (cancels != null) {
                        cancels!();
                      }
                    },
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      );
    }).toList();

    return Obx(() {
      return viewList[_bonusController.currentIndex];
    });
  }

  /// 时间筛选
  Widget getDateTime() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: context.wbSize.s12,
        vertical: context.wbSize.s12,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: context.color_f1f2f5,
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            constraints: const BoxConstraints(
                // minWidth: 65,
                ),
            child: Obx(() {
              return Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DSTouchable(
                    onPress: () {
                      final DateTime? maxDate =
                          _bonusController.endTime.value.isEmpty
                              ? null
                              : DateTime.parse(_bonusController.endTime.value);

                      final DateTime? startDate = _bonusController
                              .startTime.isEmpty
                          ? null
                          : DateTime.parse(_bonusController.startTime.value);
                      DSDatetimePicker.show(
                        type: DSDatetimePickerType.date,
                        maxDate: maxDate?.add(const Duration(
                          hours: 23,
                          minutes: 59,
                          seconds: 59,
                        )),
                        // defaultDate: startDate,
                        onConfirm: (value) {
                          _bonusController
                              .startTime(value.format(format: "yyyy-MM-dd"));
                          _bonusController.getIncomeCounts();
                        },
                      );
                    },
                    child: Text(
                      _bonusController.startTime.value.isEmpty
                          ? "起始日期"
                          : _bonusController.startTime.value,
                      style: context.t12.color_27292b(context),
                    ),
                  ),
                  SizedBox(
                    height: context.wbSize.s4,
                  ),
                  DSTouchable(
                    onPress: () {
                      final DateTime? minDate = _bonusController
                              .startTime.value.isEmpty
                          ? null
                          : DateTime.parse(_bonusController.startTime.value);
                      DSDatetimePicker.show(
                        type: DSDatetimePickerType.date,
                        minDate: minDate,
                        onConfirm: (value) {
                          _bonusController
                              .endTime(value.format(format: "yyyy-MM-dd"));
                          _bonusController.getIncomeCounts();
                        },
                      );
                    },
                    child: Text(
                      _bonusController.endTime.value.isEmpty
                          ? "结束日期"
                          : _bonusController.endTime.value,
                      style: context.t12.color_27292b(context),
                    ),
                  ),
                ],
              );
            }),
          ),
          Icon(
            Icons.keyboard_arrow_down,
            size: 20,
            color: DSColors.black9,
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Flexible(
                  child: Obx(() {
                    return Text(
                      "限时奖励金￥${Util.getPriceInFen2yuan((_bonusController.incomeCount.incomeWait ?? 0.0).toString())}",
                      overflow: TextOverflow.ellipsis,
                      style: context.t13.color_858c96(context),
                      textAlign: TextAlign.end,
                    );
                  }),
                ),
                SizedBox(
                  width: context.wbSize.s10,
                ),
                Flexible(
                  child: Obx(() {
                    return Text(
                      "已获得￥${Util.getPriceInFen2yuan((_bonusController.incomeCount.income ?? 0.0).toString())}",
                      overflow: TextOverflow.ellipsis,
                      style: context.t13.color_858c96(context),
                      textAlign: TextAlign.end,
                    );
                  }),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  /// 数据列表
  Widget getRecords() {
    return Expanded(
      child: DSList<GetIncomePageResponseData>.list(
        listController: _bonusController.listController,
        requestNetworkData: _bonusController.getDatas,
        itemBuilder: (GetIncomePageResponseData item, int index) {
          return DSTouchable(
            onPress: () {},
            child: Container(
              margin: EdgeInsets.symmetric(
                horizontal: context.wbSize.s12,
              ),
              padding: EdgeInsets.symmetric(
                vertical: context.wbSize.s12,
              ),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    width: 0.5,
                    color: context.color_f1f2f5,
                  ),
                ),
              ),
              // height: 85,
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                item.name ?? "",
                                style: TextStyle(
                                  color: DSColors.black3,
                                  fontSize: 14,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Text(
                              "￥${Util.getPriceInFen2yuan((item.income ?? 0).toString())}",
                              style: context.t17.color_ff3b30(context),
                            )
                          ],
                        ),
                        SizedBox(
                          height: context.wbSize.s2,
                        ),
                        Text(
                          DateTime.fromMillisecondsSinceEpoch(item.timeST ?? 0)
                              .format(format: "yyyy年MM月dd日 HH:mm:ss"),
                          style:
                              TextStyle(color: DSColors.black9, fontSize: 12),
                        ),
                        SizedBox(
                          height: context.wbSize.s2,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                item.statusName ?? "",
                                style: TextStyle(
                                  color: context.color_primary,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
    // return Expanded(
    //   child: DSRefresher(
    //     onLoad: _bonusController.getData,
    //     onRefresh: _bonusController.refreshs,
    //     controller: _bonusController.refresherController,
    //     child: ListView.builder(
    //       itemCount: _bonusController.incomePage.length,
    //       itemBuilder: (BuildContext context, int index) {
    //         final item = _bonusController.incomePage[index];
    //         return DSTouchable(
    //           onPress: () {},
    //           child: Container(
    //             margin: const EdgeInsets.symmetric(horizontal: 12),
    //             decoration: BoxDecoration(
    //               border: Border(bottom: BorderSide(color: DSColors.color_EE)),
    //             ),
    //             height: 85,
    //             child: Row(
    //               children: [
    //                 Expanded(
    //                   child: Column(
    //                     crossAxisAlignment: CrossAxisAlignment.start,
    //                     mainAxisAlignment: MainAxisAlignment.center,
    //                     children: [
    //                       Row(
    //                         children: [
    //                           Expanded(
    //                             child: Text(
    //                               item.name ?? "",
    //                               style: TextStyle(
    //                                 color: DSColors.black3,
    //                                 fontSize: 14,
    //                               ),
    //                               maxLines: 1,
    //                               overflow: TextOverflow.ellipsis,
    //                             ),
    //                           ),
    //                           Text(
    //                             "￥${Util.getPriceInFen2yuan((item.income ?? 0).toString())}",
    //                             style: TextStyle(
    //                                 fontSize: 16, color: DSColors.color_d60048),
    //                           )
    //                         ],
    //                       ),
    //                       Text(
    //                         DateTime.fromMillisecondsSinceEpoch(
    //                                 item.timeST ?? 0)
    //                             .format(format: "yyyy年MM月dd日 HH:mm:ss"),
    //                         style:
    //                             TextStyle(color: DSColors.black9, fontSize: 12),
    //                       ),
    //                       Row(
    //                         children: [
    //                           Expanded(
    //                             child: Text(
    //                               item.statusName ?? "",
    //                               style: TextStyle(
    //                                 color: context.color_primary,
    //                                 fontSize: 12,
    //                               ),
    //                             ),
    //                           ),
    //                         ],
    //                       ),
    //                     ],
    //                   ),
    //                 ),
    //               ],
    //             ),
    //           ),
    //         );
    //       },
    //     ),
    //   ),
    // );
  }

  // /// 数据列表
  // void getRecord() {
  //   DSList<GetIncomePageResponseData>.list(
  //     requestNetworkData: _getData,
  //     itemBuilder: _itemBuilder,
  //     header: _header,
  //     footer: _footer,
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "奖励金",
      backgroundColor: context.color_ffffff,
      body: Container(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        child: Column(
          children: [
            Row(
              children: filterMenuBarView(),
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              height: 1,
              color: DSColors.borderColor,
            ),
            getDateTime(),
            // Obx(() {
            //   return getRecords();
            // }),
            getRecords(),
          ],
        ),
      ),
    );
  }
}
