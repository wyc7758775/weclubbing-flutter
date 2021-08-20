import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/un_examine_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 未审核/未到账金额
@GetXRouteGetPage(name: UserPageKeys.unExamineUnArrival, binding: ProfitBinding)
// ignore: must_be_immutable
class UnExamineUnArrival extends GetView<ProfitController> {
  ///
  UnExamineUnArrival({Key? key}) : super(key: key);

  /// 0，未审核，1未到账
  final type = Get.arguments as int;

  /// 页码
  int pageIndex = 1;

  /// 未审核数据
  final _unExamineData = UnExamineInfo().obs;

  /// 未审核数据
  UnExamineInfo get unExamineData => _unExamineData.value;

  /// 未审核数据
  set unExamineData(UnExamineInfo val) {
    _unExamineData(val);
  }

  /// 未到账数据
  final unArrivalData = <String>[].obs;

  /// 刷新
  Future<bool> refresh() async {
    await getData();
    return true;
  }

  /// 读数据
  Future<void> getData({bool isRefresh = false}) async {
    if (isRefresh) {
      pageIndex = 1;
    } else {
      pageIndex++;
    }
    if (type == 0) {
      _unExamineData(await controller.getUnExamineData(pageIndex));
    } else {
      controller.getUnArrivalData(pageIndex);
    }
  }

  @override
  Widget build(BuildContext context) {
    getData();
    return PageWidget(
        titleStyle: TextStyle(color: DSColors.black),
        leadingColor: DSColors.black,
        appBarColor: DSColors.white,
        titleLabel: type == 0 ? "未审核金额" : "未到账金额",
        body: SafeArea(
          child: EasyRefresh(
              onRefresh: refresh,
              onLoad: getData,
              child: Obx(() {
                // if (_unExamineData.value.count != null) {
                //   return ListView.builder(
                //     itemCount: 5,
                //     itemBuilder: (BuildContext context, int index) {
                //       return Container(
                //         height: 80,
                //         padding: const EdgeInsets.symmetric(horizontal: 12),
                //         decoration: BoxDecoration(
                //           color: DSColors.white,
                //           border: Border(
                //             bottom: BorderSide(color: DSColors.color_EE),
                //           ),
                //         ),
                //         child: IntrinsicHeight(
                //           child: Row(
                //             children: [
                //               ClipRRect(
                //                 borderRadius:
                //                     const BorderRadius.all(Radius.circular(20)),
                //                 child: Image.network(
                //                   CardCommon.squareImage,
                //                   width: 40,
                //                   height: 40,
                //                   fit: BoxFit.cover,
                //                 ),
                //               ),
                //               const SizedBox(
                //                 width: 12,
                //               ),
                //               Expanded(
                //                 child: Column(
                //                   mainAxisSize: MainAxisSize.min,
                //                   children: [
                //                     Row(
                //                       mainAxisAlignment:
                //                           MainAxisAlignment.spaceBetween,
                //                       children: [
                //                         DSText(
                //                           data: "asdadada",
                //                           style: TextStyle(
                //                               color: DSColors.black3,
                //                               fontSize: 14),
                //                         ),
                //                         DSText(
                //                           data: "￥666.00",
                //                           style: TextStyle(
                //                               color: DSColors.black,
                //                               fontSize: 18),
                //                         ),
                //                       ],
                //                     ),
                //                     Row(
                //                       mainAxisAlignment:
                //                           MainAxisAlignment.spaceBetween,
                //                       children: [
                //                         DSText(
                //                           data: "2020年07月26日",
                //                           style: TextStyle(
                //                               color: DSColors.black9,
                //                               fontSize: 10),
                //                         ),
                //                         DSText(
                //                           data: "商家未结算订单",
                //                           style: TextStyle(
                //                               color: DSColors.blue,
                //                               fontSize: 12),
                //                         ),
                //                       ],
                //                     ),
                //                   ],
                //                 ),
                //               )
                //             ],
                //           ),
                //         ),
                //       );
                //     },
                //   );
                // }
                return DSText(
                  data: _unExamineData.value.count.toString(),
                );
              })),
        ));
  }
}
