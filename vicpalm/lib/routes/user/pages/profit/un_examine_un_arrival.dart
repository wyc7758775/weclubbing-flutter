import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/constants/env.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/profit_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/un_arrival_info.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/profit/un_examine_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/profit_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// 未审核/未到账金额
@GetXRouteGetPage(name: UserPageKeys.unExamineUnArrival, binding: ProfitBinding)
// ignore: must_be_immutable
class UnExamineUnArrival extends GetView<ProfitController> {
  ///
  UnExamineUnArrival({Key? key}) : super(key: key);

  ///
  final easyRefreshController = EasyRefreshController();

  /// 0，未审核，1未到账，2推广未审核金额，
  final type = Get.arguments as int;

  /// 页码
  // int pageIndex = 1;

  /// 未审核数据
  final unExamineInfoList = <UnExamineInfoList>[].obs;

  /// 未到账数据
  final unArrivalInfo = <UnArrivalInfo>[].obs;

  /*

  /// 刷新
  Future<bool> refresh() async {
    await getData(isRefresh: true);
    return true;
  }

  /// 读数据
  Future<void> getData({bool isRefresh = false}) async {
    if (isRefresh) {
      pageIndex = 1;
      unExamineInfoList.clear();
      unArrivalInfo.clear();
      easyRefreshController.finishLoad(noMore: false);
    } else {
      pageIndex++;
    }
    if (type == 0 || type == 2) {
      controller.getUnExamineData(pageIndex, type).then((value) {
        unExamineInfoList.addAll(value.xList);
        if (value.count == unExamineInfoList.length) {
          easyRefreshController.finishLoad(noMore: true);
        }
      });
    } else {
      controller.getUnArrivalData(pageIndex).then((value) {
        unArrivalInfo.addAll(value);
        if (value.isEmpty) {
          easyRefreshController.finishLoad(noMore: true);
        }
      });
    }
  }

   */

  @override
  Widget build(BuildContext context) {
    /*
    Future.delayed(Duration.zero, () {
      getData(isRefresh: true);
    });

     */
    return PageWidget(
      titleLabel: type == 1 ? "未到账金额" : "未审核金额",
      body: _getBody(context),
    );
  }

  Widget _getBody(BuildContext context) {
    return SafeArea(
      child: (type == 0 || type == 2)
          ? DSList<UnExamineInfoList>.list(
              requestNetworkData: (int pageIndex) async {
                if (pageIndex == 1) {
                  unExamineInfoList.clear();
                }
                final result =
                    await controller.getUnExamineData(pageIndex, type);

                unExamineInfoList.addAll(result.xList ?? []);

                return DSListRequestNetworkResult<UnExamineInfoList>(
                  noMore: unExamineInfoList.length >= (result.count ?? 0),
                  data: unExamineInfoList,
                );
              },
              itemBuilder: (UnExamineInfoList item, int index) {
                String image = "";
                String title = "";
                String money = "";
                String time = "";
                String statusString = "";

                if ((item.picture ?? "").startsWith("http")) {
                  image = item.picture.toString();
                } else if (item.picture.toString().contains("illustration")) {
                  final images = Commons.getGoodsImg(item.picture);
                  if (images.isNotEmpty) {
                    image = images[0].toString();
                  }
                } else if ((item.picture ?? "").startsWith("/")) {
                  final count = Env().data.apiBaseUrl.lastIndexOf("/");
                  final url = Env().data.apiBaseUrl.substring(0, count);

                  image = url + item.picture.toString();
                }
                title = item.summary ?? "";
                money = item.amountYuan ?? "";
                time =
                    DateTime.fromMillisecondsSinceEpoch(item.createdTime ?? 0)
                        .format(format: "yyyy年MM月dd日");
                statusString = item.statusName ?? "";

                return DSTouchable(
                  onPress: () {
                    Get.toNamed<dynamic>(UserPageKeys.unExamineUnArrivalDetails,
                        parameters: {
                          "relationCode": item.relationCode ?? "",
                          "subTitle": item.statusName ?? "",
                          "money": item.amountYuan ?? "",
                          "title": "详情",
                          "goodsName": item.summary ?? "",
                          "goodsImage": item.picture ?? "",
                          "goodsPrice": item.amountYuan ?? "",
                          "createTime": DateTime.fromMillisecondsSinceEpoch(
                                  item.createdTime ?? 0)
                              .format(format: "yyyy年MM月dd日 HH:mm:ss"),
                        });
                  },
                  child: UnExamineUnArrivalItem(
                    image: image,
                    title: title,
                    money: money,
                    time: time,
                    statusString: statusString,
                  ),
                );
              },
            )
          : DSList<UnArrivalInfo>.list(
              requestNetworkData: (int pageIndex) async {
                if (pageIndex == 1) {
                  unArrivalInfo.clear();
                }
                final result = await controller.getUnArrivalData(pageIndex);
                unArrivalInfo.addAll(result);

                return DSListRequestNetworkResult<UnArrivalInfo>(
                  noMore: result.isEmpty,
                  data: unArrivalInfo,
                );
              },
              itemBuilder: (UnArrivalInfo item, int index) {
                // final item = unArrivalInfo[index];
                final image = item.productUrl;
                final title = item.summary;
                final money = Util.getPriceInFen2yuan(item.amount.toString());
                final time = DateTime.fromMillisecondsSinceEpoch(
                        (item.createdTime ?? 0).toInt())
                    .format(format: "yyyy年MM月dd日");
                final statusString = item.memo;

                return DSTouchable(
                  onPress: () {
                    Get.toNamed<dynamic>(UserPageKeys.unExamineUnArrivalDetails,
                        parameters: {
                          "relationCode": item.relationCode ?? "",
                          "subTitle": item.memo ?? "",
                          "money":
                              "￥${Util.getPriceInFen2yuan((item.amount ?? 0).toString())}",
                          "title": "未到账金额详情"
                        });
                  },
                  child: UnExamineUnArrivalItem(
                    image: image ?? "",
                    title: title ?? "",
                    money: money,
                    time: time,
                    statusString: statusString ?? "",
                  ),
                );
              },
            ),
      /*
      child: Obx(() {
        return EasyRefresh(
          controller: easyRefreshController,
          onRefresh: refresh,
          onLoad: getData,
          child: ListView.builder(
            itemCount:
                type == 1 ? unArrivalInfo.length : unExamineInfoList.length,
            itemBuilder: (BuildContext context, int index) {
              String image = "";
              String title = "";
              String money = "";
              String time = "";
              String statusString = "";
              if (type == 1) {
                final item = unArrivalInfo[index];
                image = item.productUrl;
                title = item.summary;
                money = Util.getPriceInFen2yuan(
                    unArrivalInfo[index].amount.toString());
                time = DateTime.fromMillisecondsSinceEpoch(
                        item.createdTime.toInt())
                    .format(format: "yyyy年MM月dd日");
                statusString = item.memo;
              } else {
                final item = unExamineInfoList[index];

                if (item.picture.startsWith("http")) {
                  image = item.picture.toString();
                } else if (item.picture.contains("illustration")) {
                  final images = Commons.getGoodsImg(item.picture);
                  if (images.isNotEmpty) {
                    image = images[0].toString();
                  }
                } else if (item.picture.startsWith("/")) {
                  final count = Env().data.apiBaseUrl.lastIndexOf("/");
                  final url = Env().data.apiBaseUrl.substring(0, count);

                  image = url + item.picture.toString();
                }
                title = item.summary;
                money = item.amountYuan;
                time = DateTime.fromMillisecondsSinceEpoch(item.createdTime)
                    .format(format: "yyyy年MM月dd日");
                statusString = item.statusName;
              }

              return UnExamineUnArrivalItem(
                image: image,
                title: title,
                money: money,
                time: time,
                statusString: statusString,
              );
            },
          ),
        );
      }),

       */
    );
  }
}

///
class UnExamineUnArrivalItem extends StatelessWidget {
  ///
  const UnExamineUnArrivalItem({
    Key? key,
    required this.image,
    required this.title,
    required this.money,
    required this.time,
    required this.statusString,
  }) : super(key: key);

  /// 图片
  final String image;

  /// 标题
  final String title;

  /// 钱
  final String money;

  /// 时间
  final String time;

  /// 状态字符串
  final String statusString;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 80,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: DSColors.white,
          ),
          child: IntrinsicHeight(
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(20)),
                  child: Image.network(image,
                      width: 40, height: 40, fit: BoxFit.cover),
                ),
                const SizedBox(
                  width: 12,
                ),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: DSText(
                              data: title,
                              style: TextStyle(
                                  color: DSColors.black3, fontSize: 14),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(
                            width: 6,
                          ),
                          DSText(
                            data: "￥$money",
                            style:
                                TextStyle(color: DSColors.black, fontSize: 18),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          DSText(
                            data: time,
                            style:
                                TextStyle(color: DSColors.black9, fontSize: 10),
                          ),
                          DSText(
                            data: statusString,
                            style:
                                TextStyle(color: DSColors.blue, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
        Container(
          width: MediaQuery.of(context).size.width - 24,
          height: 0.5,
          color: DSColors.black9,
        ),
      ],
    );
  }
}
