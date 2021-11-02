import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 签到
class MerchantSignIn extends StatelessWidget {
  ///
  MerchantSignIn({Key? key, required this.merchantInfo, required bool isSign})
      : super(key: key) {
    signIn(isSign);
  }

  /// 企业实体
  final CompanyInfo merchantInfo;

  /// 企业数据控制器
  final controller = Get.find<CompanyController>();

  /// 是否已签到
  final signIn = false.obs;

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 60,
        margin: const EdgeInsets.only(left: 12, right: 12, top: 10),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            color: DSColors.white),
        child: Obx(() {
          if (!signIn.value) {
            return Row(
              children: [
                Image.asset(
                  "assets/images/merchant/icon_Signin_calendar.png",
                  width: 28,
                  height: 28,
                ),
                const SizedBox(
                  width: 8,
                ),
                Expanded(
                    child: Text(
                  "签到今日已签到，请明日再来",
                  style: TextStyle(fontSize: 12, color: DSColors.black9),
                )),
                Container(
                  width: 65,
                  height: 30,
                  decoration: BoxDecoration(
                      borderRadius:
                          const BorderRadius.all(Radius.circular(17.5)),
                      color: DSColors.black9),
                  child: Center(
                    child: Text(
                      "已签到",
                      style: TextStyle(fontSize: 12, color: DSColors.white),
                    ),
                  ),
                )
              ],
            );
          } else {
            return Row(
              children: [
                Image.asset(
                  "assets/images/merchant/icon_Signin_calendar.png",
                  width: 28,
                  height: 28,
                ),
                const SizedBox(
                  width: 8,
                ),
                Expanded(
                    child: Text(
                  "签到领积分",
                  style: TextStyle(fontSize: 15, color: DSColors.primaryColor),
                )),
                DSTouchable(
                    onPress: () {
                      controller
                          .merchantSignIn(
                              merchantCode: merchantInfo.merchant?.code ?? "")
                          .then((value) {
                        if (value) {
                          signIn(false);
                        }
                      });
                    },
                    child: Container(
                      width: 50,
                      height: 28,
                      decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(17.5)),
                          color: DSColors.primaryColor),
                      child: Center(
                        child: DSText(
                          data: "签到",
                          style: TextStyle(fontSize: 12, color: DSColors.white),
                        ),
                      ),
                    ))
              ],
            );
          }
        }));
  }
}
