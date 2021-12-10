import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/constants/urls.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_play_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/pages/third_party_pay_popups.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/popup/popup.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///  红包
class LivePlayRedBag {
  ///  控制器
  final controller = Get.find<LivePlayController>();

  ///  弹出红包
  void showRedBag() {
    DSPopup.show(
      child: Container(
        height: 300,
        width: MediaQuery.of(Get.context!).size.width,
        decoration: BoxDecoration(
          color: DSColors.white,
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12.0), topRight: Radius.circular(12.0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.all(12.0),
              child:
                  Text("红包", style: Get.context!.t17.color_black(Get.context!)),
            ),
            Container(
                padding: const EdgeInsets.only(left: 16),
                child: Obx(() {
                  return Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: controller.gift
                          .asMap()
                          .keys
                          .map((e) => DSTouchable(onPress: () {
                                controller.redBagIndex = e;
                              }, child: Obx(() {
                                return Container(
                                  height: 80,
                                  width: 80,
                                  decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(6)),
                                      border: Border.all(
                                          color: e == controller.redBagIndex
                                              ? DSColors.red
                                              : DSColors.white)),
                                  child: redBagIcon(
                                      controller.gift[e].icon ?? "",
                                      ((controller.gift[e].price ?? 0) / 100)
                                          .toString()),
                                );
                              })))
                          .toList());
                })),
            Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: const ThirdPartyPayPopups()),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                DSTouchable(
                  onPress: () {
                    controller.sendGift();
                  },
                  child: Container(
                    height: 28,
                    width: 64,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        color: DSColors.main_color_blue,
                        borderRadius: BorderRadius.circular(14.0)),
                    child: Text(
                      "赠送",
                      style: Get.context!.t14.color_white(Get.context!),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
              ],
            ),
          ],
        ),
      ),
    );
  }

  ///  红包组件
  Widget redBagIcon(String url, String money) {
    url.startsWith("http")
        ? null
        : url = "${Urls.mediaPrefix}${url.substring(url.indexOf("o") - 1)}";
    return SizedBox(
      height: 80,
      width: 80,
      child: Column(
        children: [
          DSImage.network(url, width: 56, height: 56),
          Text("¥$money", style: Get.context!.t12.color_black_50(Get.context!)),
        ],
      ),
    );
  }
}
