import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// 提现结果
@GetXRouteGetPage(name: UserPageKeys.withdrawalResult)
class WithdrawalResult extends StatelessWidget {
  ///
  const WithdrawalResult({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "提现结果",
        backgroundColor: DSColors.white,
        onWillPop: () {
          Get.back<dynamic>(result: "refresh");
          Get.back<dynamic>(result: "refresh");
          Get.back<dynamic>(result: "refresh");
        },
        body: Container(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 6),
                child: Column(
                  children: [
                    Column(
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: DSColors.primaryColor,
                              size: 30,
                            ),
                            const SizedBox(
                              width: 12,
                            ),
                            DSText(
                              data: "提现申请已提交，等待处理",
                              style: TextStyle(
                                  color: DSColors.primaryColor, fontSize: 16),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 2,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 1,
                              height: 25,
                              color: DSColors.primaryColor,
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 14),
                            ),
                            const SizedBox(
                              width: 12,
                            ),
                            DSText(
                              data: DateTime.now()
                                  .format(format: "yyyy年MM月dd日 HH:mm:ss"),
                              style: TextStyle(color: DSColors.black9),
                            )
                          ],
                        )
                      ],
                    ),
                    Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 1,
                              height: 25,
                              color: DSColors.color_E5,
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 14),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.monetization_on,
                              color: DSColors.color_E5,
                              size: 30,
                            ),
                            const SizedBox(
                              width: 12,
                            ),
                            DSText(
                              data: "预计到账(24小时内)",
                              style: TextStyle(
                                  color: DSColors.primaryColor, fontSize: 16),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 2,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 1,
                              height: 25,
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 14),
                            ),
                            const SizedBox(
                              width: 12,
                            ),
                            DSText(
                              data: "2021年08月23日 10:36前",
                              style: TextStyle(color: DSColors.black9),
                            )
                          ],
                        )
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(
                height: 50,
              ),
              Row(
                children: [
                  Expanded(
                    child: Wrap(
                      runSpacing: 14,
                      children: [
                        getRow("到账金额", "￥49471.65"),
                        getRow("到账银行卡", "中国银行(1212)"),
                        getRow("手续费", "-￥501.73"),
                      ],
                    ),
                  )
                ],
              ),
              const SizedBox(
                height: 50,
              ),
              DSTouchable(
                onPress: () {
                  Get.back<dynamic>(result: "refresh");
                  Get.back<dynamic>(result: "refresh");
                  Get.back<dynamic>(result: "refresh");
                },
                child: Container(
                  width: 95,
                  height: 30,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: DSColors.primaryColor)),
                  child: Center(
                    child: DSText(
                      data: "返回",
                      style:
                          TextStyle(fontSize: 12, color: DSColors.primaryColor),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  ///
  Widget getRow(String key, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        DSText(
          data: key,
          style: TextStyle(color: DSColors.black9, fontSize: 12),
        ),
        DSText(
          data: value,
          style: TextStyle(color: DSColors.black9, fontSize: 12),
        ),
      ],
    );
  }
}
