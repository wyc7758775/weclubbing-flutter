import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/controllers/company_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 签到
class MerchantSignInLive extends StatefulWidget {
  ///
  const MerchantSignInLive({
    Key? key,
    required this.merchantInfo,
  }) : super(key: key);

  /// 企业实体
  final CompanyInfo merchantInfo;

  @override
  _MerchantSignInLiveState createState() => _MerchantSignInLiveState();
}

class _MerchantSignInLiveState extends State<MerchantSignInLive> {
  final controller = Get.find<CompanyController>();

  late String merchantCode;

  final showSign = false.obs;

  final isSign = false.obs;

  @override
  void initState() {
    super.initState();

    merchantCode = widget.merchantInfo.merchant?.code ?? "";

    /// 是否显示签到
    controller
        .getMerchantServiceIsVip(merchantCode: merchantCode)
        .then((bool value) {
      showSign(value);
    });

    /// 是否已签到
    controller.checkSignInStatus(merchantCode: merchantCode).then((value) {
      isSign(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      Widget result = Container();

      if (showSign.value && widget.merchantInfo.merchant?.isLive == 1) {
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
      } else if (showSign.value && widget.merchantInfo.merchant?.isLive != 1) {
        result = getSign();
      } else if (!showSign.value && widget.merchantInfo.merchant?.isLive == 1) {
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
    });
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
      child: !isSign.value
          ? Row(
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
            )
          : Row(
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
                              merchantCode:
                                  widget.merchantInfo.merchant?.code ?? "")
                          .then((value) {
                        if (value) {
                          isSign(false);
                          setState(() {});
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
            ),
    );
  }

  ///
  Widget getLive() {
    return DSTouchable(
      onPress: () {
        Get.toNamed<void>(LivePageKeys.livePlay, parameters: {
          // "id": widget.merchantInfo.companyStatus.live ?? "",
          "userId": widget.merchantInfo.merchant?.userId ?? "",
          "code": widget.merchantInfo.merchant?.code ?? ""
        });
      },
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
