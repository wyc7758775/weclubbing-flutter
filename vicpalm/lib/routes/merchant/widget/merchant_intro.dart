import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/models/company_info_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:get/get.dart';

/// 企业简介     普通企业使用
class MerchantIntro extends StatelessWidget {
  ///
  MerchantIntro({Key? key, required this.merchantInfo}) : super(key: key);

  /// 企业实体
  final CompanyInfo merchantInfo;

  /// 是否完整显示简介
  final showDetails = false.obs;

  @override
  Widget build(BuildContext context) {
    if (merchantInfo.merchant == null) {
      return Container();
    }

    final String intro = merchantInfo.merchant?.intro ?? "";
    final String address = merchantInfo.merchant?.addr ?? "";

    return Container(
      margin: const EdgeInsets.only(left: 12, right: 12, top: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          color: DSColors.white),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              border: Border(
                  bottom: BorderSide(width: 0.5, color: DSColors.borderColor)),
            ),
            child: Row(
              children: [
                Image.asset(
                  "assets/images/icon_position.png",
                  width: 20,
                ),
                const SizedBox(width: 16),
                Expanded(
                    child: Text(
                  address,
                  style: TextStyle(fontSize: 15, color: DSColors.black3),
                )),
                DSTouchable(
                    onPress: () async {
                      Get.toNamed<dynamic>(CompanyPageKeys.merchantNavigation,
                          parameters: {
                            "name": merchantInfo.merchant?.name ?? "",
                            "lat": (merchantInfo.merchant?.lat ?? 0).toString(),
                            "lng": (merchantInfo.merchant?.lng ?? 0).toString(),
                            "address": merchantInfo.merchant?.addr ?? ""
                          });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(left: 16),
                      padding: const EdgeInsets.only(left: 13),
                      decoration: BoxDecoration(
                        border: Border(
                            left: BorderSide(
                                width: 0.5, color: DSColors.borderColor)),
                      ),
                      child: Column(
                        children: [
                          Image.asset(
                            "assets/images/icon_merchant_navigator.png",
                            width: 16,
                          ),
                          Text(
                            "导航",
                            style:
                                TextStyle(fontSize: 12, color: DSColors.black6),
                          )
                        ],
                      ),
                    ))
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.only(top: 14),
            child: IntrinsicHeight(
              child: Obx(() {
                return Row(
                  children: [
                    Image.asset(
                      "assets/images/icon_synopsis.png",
                      width: 20,
                    ),
                    const SizedBox(
                      width: 16,
                    ),
                    Expanded(
                      child: DSText(
                        data: intro,
                        style: TextStyle(fontSize: 15, color: DSColors.black3),
                        overflow: showDetails.value
                            ? TextOverflow.visible
                            : TextOverflow.ellipsis,
                        maxLines: showDetails.value ? null : 3,
                      ),
                    ),
                    DSTouchable(
                      onPress: () {
                        showDetails(!showDetails.value);
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            alignment: Alignment.centerRight,
                            width: 50,
                            child: Icon(
                              showDetails.value
                                  ? Icons.keyboard_arrow_up
                                  : Icons.keyboard_arrow_down,
                              color: DSColors.black9,
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                );
              }),
            ),
          )
        ],
      ),
    );
  }
}
