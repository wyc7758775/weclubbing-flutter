import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 签到
class MerchantSignInLive extends StatelessWidget {
  ///
  MerchantSignInLive({
    Key? key,
    required this.merchantInfo,
    required bool isSign,
    required this.showSign,
  }) : super(key: key) {
    signIn(isSign);
  }

  /// 企业实体
  final CompanyInfo merchantInfo;

  /// 企业数据控制器
  final controller = Get.find<CompanyController>();

  /// 是否已签到
  final signIn = false.obs;

  /// 是否显示签到
  final bool showSign;

  @override
  Widget build(BuildContext context) {
    Widget result = Container();

    if (showSign && merchantInfo.merchant?.isLive == 1) {
      result = Column(
        children: [
          getSign(),
          Container(
            height: 0.5,
            color: DSColors.borderColor,
            margin: const EdgeInsets.symmetric(horizontal: 12),
          ),
          getLive(),
        ],
      );
    } else if (showSign && merchantInfo.merchant?.isLive != 1) {
      result = getSign();
    } else if (!showSign && merchantInfo.merchant?.isLive == 1) {
      result = getLive();
    }

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: DSColors.white,
      ),
      margin: const EdgeInsets.only(left: 12, right: 12, top: 12),
      child: result,
    );
  }

  ///
  Widget getSign() {
    return Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: DSColors.white,
        ),
        child: Obx(() {
          if (!signIn.value) {
            return Row(
              children: [
                Image.asset(
                  "assets/images/merchant/icon_merchant_sign.png",
                  width: 28,
                  height: 28,
                ),
                const SizedBox(width: 8),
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
                  "assets/images/merchant/icon_merchant_sign.png",
                  width: 28,
                  height: 28,
                ),
                const SizedBox(
                  width: 8,
                ),
                Expanded(
                    child: Text(
                  "签到领积分",
                  style: TextStyle(fontSize: 12, color: DSColors.primaryColor),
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
                        child: Text(
                          "签到",
                          style: TextStyle(fontSize: 12, color: DSColors.white),
                        ),
                      ),
                    ))
              ],
            );
          }
        }));
  }

  ///
  Widget getLive() {
    return DSTouchable(
      onPress: () {},
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: DSColors.white,
        ),
        child: Row(
          children: [
            Image.asset(
              "assets/images/merchant/icon_merchant_live.png",
              width: 24,
              height: 24,
            ),
            const SizedBox(width: 8),
            Expanded(
                child: Text(
              "我正在直播中，快来看看吧",
              style: TextStyle(color: DSColors.primaryColor, fontSize: 12),
            )),
            Icon(
              Icons.keyboard_arrow_right,
              color: DSColors.primaryColor,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
