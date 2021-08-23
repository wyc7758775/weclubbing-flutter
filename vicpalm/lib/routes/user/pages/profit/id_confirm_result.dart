import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 实人认证结果
@GetXRouteGetPage(name: UserPageKeys.idConfirmResult)
class IdConfirmResult extends StatelessWidget {
  ///
  const IdConfirmResult({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        appBarColor: DSColors.white,
        leadingColor: DSColors.black,
        titleLabel: "实名认证",
        titleStyle: TextStyle(color: DSColors.black),
        backgroundColor: DSColors.white,
        onWillPop: () {
          Get.back<dynamic>();
          Get.back<dynamic>();
        },
        body: Column(
          children: [
            const SizedBox(
              height: 60,
            ),
            Icon(
              Icons.check_circle_outline,
              color: DSColors.primaryColor,
              size: 50,
            ),
            const SizedBox(
              height: 25,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                DSText(
                  data: "提交成功",
                  style: TextStyle(fontSize: 25, color: DSColors.primaryColor),
                )
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            DSText(
              data: "审核结果会通过系统推送通知您",
              style: TextStyle(color: DSColors.black9, fontSize: 12),
            ),
            const SizedBox(
              height: 25,
            ),
            DSTouchable(
                onPress: () {
                  Get.back<dynamic>();
                  Get.back<dynamic>();
                },
                child: Container(
                  height: 30,
                  width: 95,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: DSColors.primaryColor),
                  ),
                  child: Center(
                    child: DSText(
                      data: "返回",
                      style:
                          TextStyle(color: DSColors.primaryColor, fontSize: 12),
                    ),
                  ),
                ))
          ],
        ));
  }
}
